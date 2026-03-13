program TestCueFile;

uses
  Forms,
  CueFile in 'CueFile.PAS',
  fTestCueFile in 'fTestCueFile.pas' {fmTestCueFile}
  , CocoBase in 'C:\Program Files\CocoR for Delphi\Frames\CocoBase.pas'  ;

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfmTestCueFile, fmTestCueFile);
  Application.Run;
end.    
