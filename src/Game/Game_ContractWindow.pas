unit Game_ContractWindow;

interface

uses
  System.DateUtils, Engine_FileSystemFunctions, RecordLabels, GameStructures,
  Winapi.Windows, Winapi.Messages, System.SysUtils,
  artistpool_predefined, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, JvGIF, Vcl.ExtCtrls, Vcl.StdCtrls;

type
  TForm38 = class(TForm)
    spSkinButton1:    TspSkinButton;
    spSkinStdLabel1:  TspSkinStdLabel;
    labelname:        TspSkinLabel;
    LabelLogo:        TImage;
    logopanel:        TspSkinPanel;
    spSkinStdLabel3:  TspSkinStdLabel;
    contractstart:    TspSkinLabel;
    spSkinStdLabel4:  TspSkinStdLabel;
    contractend:      TspSkinLabel;
    spSkinStdLabel5:  TspSkinStdLabel;
    salesartist:      TspSkinLabel;
    spSkinStdLabel6:  TspSkinStdLabel;
    saleslabel:       TspSkinLabel;
    spSkinStdLabel7:  TspSkinStdLabel;
    singlesrel:       TspSkinLabel;
    spSkinStdLabel8:  TspSkinStdLabel;
    albumsrel:        TspSkinLabel;
    spSkinStdLabel9:  TspSkinStdLabel;
    gigartist:        TspSkinLabel;
    spSkinStdLabel10: TspSkinStdLabel;
    giglabel:         TspSkinLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    spSkinStdLabel12: TspSkinStdLabel;
    signbtn:          TspSkinButton;
    artisthassigned:  TspSkinLabel;
    labelhassigned:   TspSkinLabel;
    artistname:       TspSkinLabel;
    labelmanagername: TspSkinLabel;
    spSkinStdLabel2:  TspSkinStdLabel;
    financial:        TspSkinLabel;
    rejectbutton:     TspSkinButton;
    lblcontractstatus: TspSkinStdLabel;
    contractstatus: TspSkinLabel;
    procedure signbtnClick(Sender: TObject);
    procedure rejectbuttonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form38:         TForm38;
  thecontract:    IXMLContractType;
  thelabel:       IXMLRecordLabelType;
  thissignedband: IXMLBandType;

procedure SetContractDetails(src_artist: IXMLBandType; src_cntr: IXMLContractType;
  src_label: IXMLRecordLabelType; check_allow_signing: boolean;
  check_allow_reject: boolean);

implementation

uses MainForm;

{$R *.dfm}

procedure SetContractDetails(src_artist: IXMLBandType; src_cntr: IXMLContractType;
  src_label: IXMLRecordLabelType; check_allow_signing: boolean;
  check_allow_reject: boolean);
var
  t: integer;
begin
  thecontract := src_cntr;
  thelabel := src_label;
  thissignedband := src_artist;
  form38.labelname.Caption := thelabel.Name;
  if thelabel.logoimage <> '' then
    LoadImageFromVFS('GFX\RecordLabelLogos\' + thelabel.LogoImage,
      Form38.LabelLogo.Picture)
  else
    form38.LabelLogo.Picture.Assign(nil);
  form38.labelmanagername.Caption := '';
  for t := 0 to src_label.LabelManagers.Count - 1 do
  begin
    form38.labelmanagername.Caption :=
      form38.labelmanagername.Caption + src_label.LabelManagers.Person[t];
    if t < src_label.labelmanagers.Count - 1 then
      form38.labelmanagername.Caption :=
        form38.labelmanagername.Caption + ', ';
  end;


  form38.artistname.Caption := '';
  for t := 0 to thissignedband.members.Count - 1 do
  begin
    form38.artistname.Caption :=
      form38.artistname.Caption + thissignedband.Members.Artist[t].FirstName +
      ' ' + thissignedband.Members.Artist[t].LastName;
    if t < thissignedband.members.Count - 1 then
      form38.artistname.Caption :=
        form38.artistname.Caption + ', ';
  end;

  form38.contractstart.Caption := thecontract.Signed_since;
  form38.contractend.Caption := thecontract.Contract_expire;
  form38.singlesrel.Caption := IntToStr(thecontract.Release_singles);
  form38.albumsrel.Caption := IntToStr(thecontract.Release_albums);
  form38.artisthassigned.Caption := thecontract.Sign_status_artist;
  form38.labelhassigned.Caption := thecontract.Sign_status_label;


   form38.contractstatus.Caption := inttostr(BandGetSinglesCount(playerband, gamereleases))+' / '+inttostr(thecontract.Release_singles)+' single(s), '+inttostr(BandGetAlbumCount(playerband, gamereleases))+' / '+inttostr(thecontract.Release_albums)+' album(s)';

  form38.salesartist.Caption :=
    format('%0.1f', [thecontract.Releaseroyalty_artist * 100]);
  form38.saleslabel.Caption := format('%0.1f', [thecontract.Releaseroyalty_label * 100]);
  form38.gigartist.Caption := format('%0.1f', [thecontract.Livecut_artist * 100]);
  form38.giglabel.Caption  := format('%0.1f', [thecontract.Livecut_label * 100]);
  form38.financial.Caption :=
    format('%0.0m', [strtofloat(IntToStr(thecontract.Advanceminimum))]) +
    ' - ' + format('%0.0m', [strtofloat(IntToStr(thecontract.Advancemaximum))]);
  if check_allow_signing = True then
  begin
    if thecontract.Sign_status_artist = 'Not signed' then
      Form38.signbtn.Enabled := True;

  end;

  Form38.rejectbutton.Visible := check_allow_reject;
  Form38.rejectbutton.Enabled := check_allow_reject;
end;

procedure TForm38.signbtnClick(Sender: TObject);
begin
  thecontract.Sign_status_artist := 'Signed';
  thecontract.Sign_status_label  := 'Signed';
  SetContractDetails(thissignedband, thecontract, thelabel, False, false);
  signbtn.Enabled := False;
end;

procedure TForm38.rejectbuttonClick(Sender: TObject);
begin
  form38.ModalResult := mrCancel;
end;

end.
