program cNetRadioCFG;
{$APPTYPE CONSOLE}

uses
  SysUtils,
  NetRadioCFG;

const
  ResultStr = 'Results can be found in ';

type
  TDisplayObj = class(TObject)
  private
    function CustomErrorEvent(Sender : TObject; const ErrorCode : integer;
      const Data : string) : string;
    procedure OnSuccess(Sender : TObject);
    procedure OnFailure(Sender : TObject; NumErrors : integer);
  end; // DisplayObj

var
  NetRadioCFG1 : TNetRadioCFG;
  DisplayObj : TDisplayObj;

{ TDisplayObj }

function TDisplayObj.CustomErrorEvent(Sender: TObject;
  const ErrorCode: integer; const Data : string): string;
begin
  Result := 'Error: ' + IntToStr(ErrorCode);
end;

procedure TDisplayObj.OnSuccess(Sender : TObject);
begin
  Writeln('Compile sucessful');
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
  Write('NetRadioCFG');
  Writeln('  - ' + NetRadioCFG1.Version
    + FormatDateTime(' (ddddd t)',NetRadioCFG1.BuildDate));
  Writeln('    ' + NetRadioCFG1.VersionInfo);
  Writeln;
end;

procedure ShowHelp;
begin
  Writeln('Usage: cNetRadioCFG [filename]');
  Writeln('Example: cNetRadioCFG Test.txt');
end;

begin
  ShowVersion;
  if ParamCount = 0 then
  begin
    ShowHelp;
    Exit;
  end;
  NetRadioCFG1 := TNetRadioCFG.Create(nil);
  try
    DisplayObj := TDisplayObj.Create;
    try
      if NOT FileExists(ParamStr(1)) then
      begin
        Writeln('File: ' + ParamStr(1) + ' not found.');
        Exit;
      end;
      NetRadioCFG1.OnCustomError := DisplayObj.CustomErrorEvent;
      NetRadioCFG1.OnSuccess := DisplayObj.OnSuccess;
      NetRadioCFG1.OnFailure := DisplayObj.OnFailure;

      NetRadioCFG1.SourceFileName := ParamStr(1);
      NetRadioCFG1.Execute;
      NetRadioCFG1.ListStream.SaveToFile(ChangeFileExt(ParamStr(1),'.lst'));
    finally
      DisplayObj.Free;
    end;
  finally
    NetRadioCFG1.Free;
  end;

end.    
