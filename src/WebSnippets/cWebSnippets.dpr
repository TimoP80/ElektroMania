program cWebSnippets;
{$APPTYPE CONSOLE}

uses
  SysUtils,
  WebSnippets;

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
  WebSnippets1 : TWebSnippets;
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
  Write('WebSnippets');
  Writeln;
  Writeln;
end;

procedure ShowHelp;
begin
  Writeln('Usage: cWebSnippets [filename]');
  Writeln('Example: cWebSnippets Test.txt');
end;

begin
  ShowVersion;
  if ParamCount = 0 then
  begin
    ShowHelp;
    Exit;
  end;
  WebSnippets1 := TWebSnippets.Create(nil);
  try
    DisplayObj := TDisplayObj.Create;
    try
      if NOT FileExists(ParamStr(1)) then
      begin
        Writeln('File: ' + ParamStr(1) + ' not found.');
        Exit;
      end;
      WebSnippets1.OnCustomError := DisplayObj.CustomErrorEvent;
      WebSnippets1.OnSuccess := DisplayObj.OnSuccess;
      WebSnippets1.OnFailure := DisplayObj.OnFailure;

      WebSnippets1.SourceFileName := ParamStr(1);
      WebSnippets1.Execute;
      WebSnippets1.ListStream.SaveToFile(ChangeFileExt(ParamStr(1),'.lst'));
    finally
      DisplayObj.Free;
    end;
  finally
    WebSnippets1.Free;
  end;

end.    
