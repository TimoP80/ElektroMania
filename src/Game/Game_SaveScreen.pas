unit Game_SaveScreen;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Engine_GameLoadSave, SaveGameInfo, Vcl.Dialogs, SkinCtrls,
  SkinBoxCtrls,   Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask;

type
  TForm34 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    spSkinStdLabel4: TspSkinStdLabel;
    spSkinStdLabel5: TspSkinStdLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    spSkinListBox1: TspSkinListBox;
    spSkinLabel1: TspSkinLabel;
    playername:  TspSkinLabel;
    playerband:  TspSkinLabel;
    playercash:  TspSkinLabel;
    gamedate:    TspSkinLabel;
    spSkinButton1: TspSkinButton;
    spSkinButton2: TspSkinButton;
    vers:        TspSkinLabel;
    datetime:    TspSkinLabel;
    spSkinStdLabel7: TspSkinStdLabel;
    savename: TspSkinEdit;
    procedure spSkinListBox1ListBoxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form34: TForm34;

implementation

uses mainform, XMLDataManager;

{$R *.dfm}

procedure TForm34.spSkinListBox1ListBoxClick(Sender: TObject);
var
  str: string;
  slotinfo: IXMLSaveGameInfoDBType;
begin
  str := spskinlistbox1.Items[spskinlistbox1.ItemIndex];
  if pos('FREE SLOT', str) = 0 then
  begin
    slotinfo := GetSlotInfo(spskinlistbox1.ItemIndex, XMLManager.SaveGameInfoXML);
    vers.Caption := slotinfo.Version;
    playername.Caption := slotinfo.CharacterName;
    playerband.Caption := slotinfo.CharacterBand;
    playercash.Caption := format('%0.0m', [strtofloat(IntToStr(slotinfo.cash))]);
    gamedate.Caption := slotinfo.GameDate;
    datetime.Caption := slotinfo.GameSavedDate;
    savename.Text := slotinfo.GameDescription;
  end else
  begin
    vers.Caption := '';
    playername.Caption := '';
    playerband.Caption := '';
    playercash.Caption := '';
    gamedate.Caption := '';
    datetime.Caption := '';
  end;

end;

end.
