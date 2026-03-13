program CFComp;
{$APPTYPE CONSOLE}

uses
  SysUtils,GameStructures,
  ConfigScript;

const
  ResultStr = 'Results can be found in ';

type
  TDisplayObj = class(TObject)
  private
    function CustomErrorEvent(Sender : TObject; const ErrorCode : integer;
      const Data : ansistring) : ansistring;
    procedure OnSuccess(Sender : TObject);
    procedure OnFailure(Sender : TObject; NumErrors : integer);
  end; // DisplayObj

var
  ConfigScript1 : TConfigScript;
  DisplayObj : TDisplayObj;

{ TDisplayObj }

function TDisplayObj.CustomErrorEvent(Sender: TObject;
  const ErrorCode: integer; const Data : ansistring): ansistring;
begin
  Result := 'Error: ' + IntToStr(ErrorCode);
end;

procedure TDisplayObj.OnSuccess(Sender : TObject);
begin
  Writeln('Compile successful.');
  Writeln(ResultStr + ChangeFileExt(ParamStr(1),'.lst'));
end;

procedure TDisplayObj.OnFailure(Sender : TObject; NumErrors : integer);
begin
  Write('Compile completed with ' + IntToStr(NumErrors) + ' error');
  if NumErrors <> 1 then
    Writeln('s')
  else
    Writeln;
  Writeln(ResultStr + ChangeFileExt(ParamStr(1),'.lst'));
end;

procedure ShowVersion;
begin
  Writeln('ConfigScript Compiler v1.0 (c) 2009 T. Pitkänen');
  Writeln('-----------------------------------------------');
  writeln('This tool is used for compiling config scripts');
  writeln('into a binary format for use in ElektroMania.');
  Writeln;
  end;

procedure ShowHelp;
begin
  Writeln('Usage: CFComp [filename]');
  Writeln('Example: CFComp example.txt');
end;

begin
  formatsettings.decimalseparator := '.';
  ShowVersion;
 logfilename := 'debug_cfcomp.log';
  if ParamCount = 0 then
  begin
    ShowHelp;
    Exit;
  end;
  ConfigScript1 := TConfigScript.Create(nil);
  try
    DisplayObj := TDisplayObj.Create;
    try
      if NOT FileExists(ParamStr(1)) then
      begin
        Writeln('File: ' + ParamStr(1) + ' not found.');
        Exit;
      end;
      ConfigScript1.OnCustomError := DisplayObj.CustomErrorEvent;
      ConfigScript1.OnSuccess := DisplayObj.OnSuccess;
      ConfigScript1.OnFailure := DisplayObj.OnFailure;

      ConfigScript1.SourceFileName := ParamStr(1);
      ConfigScript1.Execute;
      if configscript1.Successful = true then
      begin
      CreateCompiledOutput(changefileext(paramstr(1), '.cfb'));

     LoadConfigScript(changefileext(paramstr(1), '.cfb'));
      end;

      ConfigScript1.ListStream.SaveToFile(ChangeFileExt(ParamStr(1),'.lst'));
    finally
      DisplayObj.Free;
    end;
  finally
    ConfigScript1.Free;
  end;

end.    
