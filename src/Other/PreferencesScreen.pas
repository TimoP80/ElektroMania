unit PreferencesScreen;

interface

uses
  GameEngineConfig, Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, SkinBoxCtrls, SkinCtrls;

type
  TForm39 = class(TForm)
    spSkinButton1:      TspSkinButton;
    spSkinButton2:      TspSkinButton;
    spSkinStdLabel1:    TspSkinStdLabel;
    startyear:          TspSkinNumericEdit;
    spSkinStdLabel2:    TspSkinStdLabel;
    startcashfld: TspSkinNumericEdit;
    enablemusic:        TspSkinCheckRadioBox;
    showdebugwnd:       TspSkinCheckRadioBox;
    spSkinStdLabel3: TspSkinStdLabel;
    spSkinComboBox1: TspSkinComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form39: TForm39;

implementation

uses MainForm;

{$R *.dfm}

end.
