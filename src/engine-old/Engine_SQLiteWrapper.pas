unit Engine_SQLiteWrapper;

interface

uses Winapi.Windows, System.Classes, GameEngineConfig, predefinedReleases,
  predefined_songs, GameStructures, System.SysUtils, SimpleSQLite3;

type
  TSQLiteWrapper = class
  private
    FDB: sqlite3_ptr;
    FRelStmt: sqlite3_stmt_ptr;
    FTracklistStmt: sqlite3_stmt_ptr;
    FCreditsStmt: sqlite3_stmt_ptr;
    FSongStmt: sqlite3_stmt_ptr;
    FNewsStmt: sqlite3_stmt_ptr;
    FQueryStmt: sqlite3_stmt_ptr;
    FGenericStmt: sqlite3_stmt_ptr;
  public
    constructor Create;
    destructor Destroy; override;

    // Database management
    procedure Initialize(const dbPath: string);
    procedure Shutdown;
    procedure BeginTransaction;
    procedure CommitTransaction;
    procedure RollbackTransaction;
    procedure ExecuteSQL(const sql: string);

    // Prepared statements
    procedure PrepareStatement(var stmt: sqlite3_stmt_ptr; const sql: string);
    procedure FinalizeStatement(var stmt: sqlite3_stmt_ptr);
    procedure ResetStatement(var stmt: sqlite3_stmt_ptr);

    // Query execution
    function ExecuteQuery(const sql: string): sqlite3_stmt_ptr;
    function StepQuery(stmt: sqlite3_stmt_ptr): integer;
    function GetColumnString(stmt: sqlite3_stmt_ptr; col: integer): string;
    function GetColumnInt(stmt: sqlite3_stmt_ptr; col: integer): integer;
    function GetColumnDouble(stmt: sqlite3_stmt_ptr; col: integer): double;

    // Utility functions
    function BoolToInt(b: boolean): integer;
    function QuotedStr(const s: string): string;

    // Properties
    property DB: sqlite3_ptr read FDB;
  end;

var
  SQLiteWrapper: TSQLiteWrapper;

implementation

procedure LogDebug(const msg: string);
begin
  Writeln('DEBUG: ' + msg);
end;

procedure Local_sqlite3_check(res: integer);
begin
  if res <> SQLITE_OK then
  begin
    Writeln('SQLite Error: ' + IntToStr(res));
  end;
end;

procedure LogCritical(const msg: string);
begin
  Writeln('CRITICAL: ' + msg);
end;

{ TSQLiteWrapper }

constructor TSQLiteWrapper.Create;
begin
  inherited Create;
  FDB := nil;
  FRelStmt := nil;
  FTracklistStmt := nil;
  FCreditsStmt := nil;
  FSongStmt := nil;
  FNewsStmt := nil;
  FQueryStmt := nil;
  FGenericStmt := nil;
end;

destructor TSQLiteWrapper.Destroy;
begin
  if Assigned(FGenericStmt) then sqlite3_finalize(FGenericStmt);
  if Assigned(FQueryStmt) then sqlite3_finalize(FQueryStmt);
  if Assigned(FNewsStmt) then sqlite3_finalize(FNewsStmt);
  if Assigned(FSongStmt) then sqlite3_finalize(FSongStmt);
  if Assigned(FCreditsStmt) then sqlite3_finalize(FCreditsStmt);
  if Assigned(FTracklistStmt) then sqlite3_finalize(FTracklistStmt);
  if Assigned(FRelStmt) then sqlite3_finalize(FRelStmt);
  
  if Assigned(FDB) then Self.Shutdown;
  inherited Destroy;
end;

procedure TSQLiteWrapper.Initialize(const dbPath: string);
begin
  LogDebug('SQLite3_Init()');
  sqlite3_initialize;
  if sqlite3_open(PAnsiChar(dbPath), FDB) <> SQLITE_OK then
    Writeln('SQLite Error: ' + sqlite3_errmsg(FDB));
  LogDebug('Last message:' + sqlite3_errmsg(FDB));
  sqlite3_busy_timeout(FDB, 1000);
end;

procedure TSQLiteWrapper.Shutdown;
var
  status_code: integer;
begin
  if Assigned(FDB) then
  begin
    status_code := sqlite3_close(FDB);
    if status_code = SQLITE_OK then
      LogDebug('sqlite3_close() successful')
    else
      LogDebug('Returned error message: ' + sqlite3_errmsg(FDB));
  end;

  LogDebug('SQLite3_ShutDown()');
  status_code := sqlite3_shutdown;
  if status_code = SQLITE_OK then
    LogDebug('Shutdown successful')
  else
    LogDebug('Returned status code: ' + IntToStr(status_code));

  FDB := nil;
end;

procedure TSQLiteWrapper.BeginTransaction;
begin
  ExecuteSQL('BEGIN TRANSACTION');
end;

procedure TSQLiteWrapper.CommitTransaction;
begin
  ExecuteSQL('COMMIT');
end;

procedure TSQLiteWrapper.RollbackTransaction;
begin
  ExecuteSQL('ROLLBACK');
end;

procedure TSQLiteWrapper.ExecuteSQL(const sql: string);
begin
  sqlite3_exec_fast(FDB, sql);
end;

procedure TSQLiteWrapper.PrepareStatement(var stmt: sqlite3_stmt_ptr; const sql: string);
var
  tail: PAnsiChar;
begin
  tail := nil;
  Local_sqlite3_check(sqlite3_prepare_v2(FDB, PAnsiChar(sql), -1, stmt, tail));
end;

procedure TSQLiteWrapper.ResetStatement(var stmt: sqlite3_stmt_ptr);
begin
  if Assigned(stmt) then
    Local_sqlite3_check(sqlite3_reset(stmt));
end;

procedure TSQLiteWrapper.FinalizeStatement(var stmt: sqlite3_stmt_ptr);
begin
  if Assigned(stmt) then
  begin
    sqlite3_finalize(stmt);
    stmt := nil;
  end;
end;



function TSQLiteWrapper.ExecuteQuery(const sql: string): sqlite3_stmt_ptr;
begin
  PrepareStatement(FQueryStmt, sql);
  Result := FQueryStmt;
end;

function TSQLiteWrapper.StepQuery(stmt: sqlite3_stmt_ptr): integer;
begin
  Result := sqlite3_step(stmt);
end;

function TSQLiteWrapper.GetColumnString(stmt: sqlite3_stmt_ptr; col: integer): string;
begin
  Result := UTF8ToString(sqlite3_column_str(stmt, col));
end;

function TSQLiteWrapper.GetColumnInt(stmt: sqlite3_stmt_ptr; col: integer): integer;
begin
  Result := sqlite3_column_int(stmt, col);
end;

function TSQLiteWrapper.GetColumnDouble(stmt: sqlite3_stmt_ptr; col: integer): double;
begin
  Result := sqlite3_column_double(stmt, col);
end;

function TSQLiteWrapper.BoolToInt(b: boolean): integer;
begin
  if b then Result := 1 else Result := 0;
end;

function TSQLiteWrapper.QuotedStr(const s: string): string;
begin
  Result := '''' + StringReplace(s, '''', '''''', [rfReplaceAll]) + '''';
end;

initialization
  SQLiteWrapper := TSQLiteWrapper.Create;

finalization
  SQLiteWrapper.Free;

end.