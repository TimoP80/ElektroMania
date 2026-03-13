program phpBBPostingTool;

uses
  Forms,
  PostingMain in 'PostingMain.pas' {PostingToolMain},
  WebSiteIndexEditor in 'Tools\WebIndexEditor\WebSiteIndexEditor.pas' {IDXEditorMain},
  phpBB_PostEditor in 'Tools\WebIndexEditor\phpBB_PostEditor.pas' {phpBBPostEditor};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TPostingToolMain, PostingToolMain);
  Application.CreateForm(TIDXEditorMain, IDXEditorMain);
  Application.CreateForm(TphpBBPostEditor, phpBBPostEditor);
  Application.Run;
end.
