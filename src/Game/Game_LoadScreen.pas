unit Game_LoadScreen;

interface

uses
  SaveGameInfo, System.Math, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms,
  Gamestructures, Engine_GameLoadSave, Vcl.Dialogs, Vcl.StdCtrls, SkinCtrls,
  SkinBoxCtrls,
  Vcl.ExtCtrls;

type
  TForm29 = class(TForm)
    spSkinListBox1: TspSkinListBox;
    spSkinLabel1: TspSkinLabel;
    spSkinStdLabel1: TspSkinStdLabel;
    playername:   TspSkinLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    playerband:   TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    playercash:   TspSkinLabel;
    spSkinStdLabel4: TspSkinStdLabel;
    gamedate:     TspSkinLabel;
    spSkinButton1: TspSkinButton;
    spSkinButton2: TspSkinButton;
    spSkinStdLabel5: TspSkinStdLabel;
    vers:         TspSkinLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    datetime:     TspSkinLabel;
    warningglyph: TImage;
    warningtext: TspSkinStdLabel;
    procedure spSkinListBox1ListBoxClick(Sender: TObject);
    procedure spSkinListBox1ListBoxMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form29: TForm29;

implementation

uses MainForm, XMLDataManager;

{$R *.dfm}
procedure TForm29.spSkinListBox1ListBoxClick(Sender: TObject);
var

  capt: string;
  saveinfo: IXMLSaveGameInfoDBType;
begin
  if spskinlistbox1.ItemIndex <> -1 then
  begin
    saveinfo := GetSlotInfo(spskinlistbox1.ItemIndex,XMLManager.savegameinfoXML);
    vers.Caption := saveinfo.Version;
    playername.Caption := saveinfo.CharacterName;
    playerband.Caption := saveinfo.CharacterBand;
    datetime.Caption := saveinfo.GameSavedDate;
    playercash.Caption := format('%0.2m', [StrToFloat(IntToStr(saveinfo.cash))]);
    gamedate.Caption := saveinfo.GameDate;
  capt := warningtext.Caption;
    warningtext.Visible := (saveinfo.version <> SAVEGAME_VERSION);
   warningglyph.Visible := (saveinfo.version <> SAVEGAME_VERSION);
  capt := format(warningtext.caption,[SAVEGAME_VERSION]);
  warningtext.caption:=capt;
 saveinfo:=nil;
  end;
end;

procedure TForm29.spSkinListBox1ListBoxMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

  begin

  if spSkinListBox1.ItemAtPos(Point(x,y), true )=-1 then
  begin
      vers.Caption := '';
    playername.Caption := '';
    playerband.Caption := '';
    datetime.Caption := '';
    playercash.Caption := '';
    gamedate.Caption := '';
    warningtext.visible:=false;
    warningglyph.visible:=false;
    spskinlistbox1.itemindex:=-1;
  end;

end;

end.
