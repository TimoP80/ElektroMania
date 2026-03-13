program cConfigScript;
{$APPTYPE CONSOLE}

uses
  SysUtils,
  ConfigScript;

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
  ConfigScript1 : TConfigScript;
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
  Write('ConfigScript');
  Writeln;
  Writeln;
end;

procedure ShowHelp;
begin
  Writeln('Usage: cConfigScript [filename]');
  Writeln('Example: cConfigScript Test.txt');
end;

begin
  ShowVersion;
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
      ConfigScript1.ListStream.SaveToFile(ChangeFileExt(ParamStr(1),'.lst'));
    finally
      DisplayObj.Free;
    end;
  finally
    ConfigScript1.Free;
  end;

end.    
