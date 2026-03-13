unit SimpleSQLite3;

{
  Simple SQLite3 API wrapper for Delphi
  Compatible with Delphi 10.3 Rio and later
  Uses the standard sqlite3.dll
}

interface

uses
  Winapi.Windows, System.SysUtils;

const
  SQLITE_OK = 0;
  SQLITE_ERROR = 1;
  SQLITE_INTERNAL = 2;
  SQLITE_PERM = 3;
  SQLITE_ABORT = 4;
  SQLITE_BUSY = 5;
  SQLITE_LOCKED = 6;
  SQLITE_NOMEM = 7;
  SQLITE_READONLY = 8;
  SQLITE_INTERRUPT = 9;
  SQLITE_IOERR = 10;
  SQLITE_CORRUPT = 11;
  SQLITE_NOTFOUND = 12;
  SQLITE_FULL = 13;
  SQLITE_CANTOPEN = 14;
  SQLITE_PROTOCOL = 15;
  SQLITE_EMPTY = 16;
  SQLITE_SCHEMA = 17;
  SQLITE_TOOBIG = 18;
  SQLITE_CONSTRAINT = 19;
  SQLITE_MISMATCH = 20;
  SQLITE_MISUSE = 21;
  SQLITE_NOLFS = 22;
  SQLITE_AUTH = 23;
  SQLITE_FORMAT = 24;
  SQLITE_RANGE = 25;
  SQLITE_NOTADB = 26;
  SQLITE_ROW = 100;
  SQLITE_DONE = 101;

  SQLITE_INTEGER = 1;
  SQLITE_FLOAT = 2;
  SQLITE_TEXT = 3;
  SQLITE_BLOB = 4;
  SQLITE_NULL = 5;

  SQLITE_UTF8 = 1;
  SQLITE_UTF16LE = 2;
  SQLITE_UTF16BE = 3;
  SQLITE_UTF16 = 4;

type
  sqlite3_ptr = Pointer;
  sqlite3_stmt_ptr = Pointer;
  PPAnsiChar = ^PAnsiChar;

  sqlite3_callback = function(pArg: Pointer; nCol: Integer; argv: PPAnsiChar; colv: PPAnsiChar): Integer; cdecl;

// Core SQLite3 functions
function sqlite3_open(filename: PAnsiChar; var db: sqlite3_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_close(db: sqlite3_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_exec(db: sqlite3_ptr; sql: PAnsiChar; callback: sqlite3_callback; pArg: Pointer; errmsg: PPAnsiChar): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_prepare_v2(db: sqlite3_ptr; zSql: PAnsiChar; nByte: Integer; var ppStmt: sqlite3_stmt_ptr; var pzTail: PAnsiChar): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_step(pStmt: sqlite3_stmt_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_finalize(pStmt: sqlite3_stmt_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_reset(pStmt: sqlite3_stmt_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_errmsg(db: sqlite3_ptr): PAnsiChar; cdecl; external 'sqlite3.dll';
function sqlite3_errcode(db: sqlite3_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_initialize: Integer; cdecl; external 'sqlite3.dll';
function sqlite3_shutdown: Integer; cdecl; external 'sqlite3.dll';
function sqlite3_busy_timeout(db: sqlite3_ptr; ms: Integer): Integer; cdecl; external 'sqlite3.dll';

// Column access functions
function sqlite3_column_count(pStmt: sqlite3_stmt_ptr): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_column_name(pStmt: sqlite3_stmt_ptr; N: Integer): PAnsiChar; cdecl; external 'sqlite3.dll';
function sqlite3_column_type(pStmt: sqlite3_stmt_ptr; iCol: Integer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_column_int(pStmt: sqlite3_stmt_ptr; iCol: Integer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_column_int64(pStmt: sqlite3_stmt_ptr; iCol: Integer): Int64; cdecl; external 'sqlite3.dll';
function sqlite3_column_double(pStmt: sqlite3_stmt_ptr; iCol: Integer): Double; cdecl; external 'sqlite3.dll';
function sqlite3_column_text(pStmt: sqlite3_stmt_ptr; iCol: Integer): PAnsiChar; cdecl; external 'sqlite3.dll';
function sqlite3_column_bytes(pStmt: sqlite3_stmt_ptr; iCol: Integer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_column_blob(pStmt: sqlite3_stmt_ptr; iCol: Integer): Pointer; cdecl; external 'sqlite3.dll';

// Bind functions
function sqlite3_bind_int(pStmt: sqlite3_stmt_ptr; idx: Integer; value: Integer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_bind_int64(pStmt: sqlite3_stmt_ptr; idx: Integer; value: Int64): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_bind_double(pStmt: sqlite3_stmt_ptr; idx: Integer; value: Double): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_bind_text(pStmt: sqlite3_stmt_ptr; idx: Integer; value: PAnsiChar; n: Integer; destructor_func: Pointer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_bind_null(pStmt: sqlite3_stmt_ptr; idx: Integer): Integer; cdecl; external 'sqlite3.dll';
function sqlite3_bind_blob(pStmt: sqlite3_stmt_ptr; idx: Integer; value: Pointer; n: Integer; destructor_func: Pointer): Integer; cdecl; external 'sqlite3.dll';

// Helper functions
function sqlite3_column_str(stmt: sqlite3_stmt_ptr; col: Integer): string;
procedure sqlite3_check(code: Integer; db: sqlite3_ptr = nil);
procedure sqlite3_exec_fast(db: sqlite3_ptr; const sql: string);

implementation

function sqlite3_column_str(stmt: sqlite3_stmt_ptr; col: Integer): string;
var
  p: PAnsiChar;
begin
  p := sqlite3_column_text(stmt, col);
  if Assigned(p) then
    Result := UTF8ToString(p)
  else
    Result := '';
end;

procedure sqlite3_check(code: Integer; db: sqlite3_ptr = nil);
var
  msg: string;
begin
  if code <> SQLITE_OK then
  begin
    if Assigned(db) then
      msg := 'SQLite error ' + IntToStr(code) + ': ' + string(sqlite3_errmsg(db))
    else
      msg := 'SQLite error ' + IntToStr(code);
    raise Exception.Create(msg);
  end;
end;

procedure sqlite3_exec_fast(db: sqlite3_ptr; const sql: string);
var
  errmsg: PAnsiChar;
  sqlAnsi: AnsiString;
  code: Integer;
begin
  sqlAnsi := UTF8Encode(sql);
  errmsg := nil;
  code := sqlite3_exec(db, PAnsiChar(sqlAnsi), nil, nil, @errmsg);
  if code <> SQLITE_OK then
  begin
    if Assigned(errmsg) then
      raise Exception.Create('SQLite error: ' + string(errmsg))
    else
      raise Exception.Create('SQLite error ' + IntToStr(code));
  end;
end;

end.

