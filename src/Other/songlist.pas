unit songlist;

interface

uses
  Windows, Messages, SysUtils, SkinData, Variants, Classes, Graphics, Controls, Forms,
 ActiveX, Dialogs, OleCtrls, SHDocVw, StdCtrls, SkinCtrls, dsawebbrowser;

type
  TForm15 = class(TForm)
    Label1:        TLabel;
    spSkinButton1: TspSkinButton;
    WebBrowser21: TdsaWebBrowser;
  private
    { Private declarations }
  public
    procedure SetSkinData(skin: TspSkinData);
    { Public declarations }
  end;

var
  Form15:   TForm15;
  basepath: string;

implementation

uses mainform;

{$R *.dfm}

procedure TForm15.SetSkinData(skin: TspSkinData);

begin

  form15.spSkinButton1.SkinData := skin;

end;
initialization
OleInitialize(nil);

finalization
OleUninitialize;

end.

