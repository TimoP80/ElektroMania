unit FormFactory;

interface

uses
  VCL.Forms, System.Classes, SYstem.SysUtils;

function GetFormInstance(AFormClass: TFormClass): TForm;

implementation

function GetFormInstance(AFormClass: TFormClass): TForm;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Screen.FormCount - 1 do
  begin
    if Screen.Forms[I].ClassType = AFormClass then
    begin
      Result := Screen.Forms[I];
      Break;
    end;
  end;

  if not Assigned(Result) then
  begin
    Application.CreateForm(AFormClass, Result);
  end;
end;

end.