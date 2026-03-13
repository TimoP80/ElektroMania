program ElektroMania_Minimal;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  System.SysUtils,
  MinimalMainForm in 'MinimalMainForm.pas' {MainForm},
  EditorForm in 'EditorForm.pas' {EditorFormInstance};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'ElektroMania - Minimal';
  Application.CreateForm(TMinimalMainForm, MainForm);
  Application.Run;
end.

