unit Game_InviteArtist;

interface

uses
  System.DateUtils, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  artistpool_predefined, GameStructures, Vcl.Dialogs, SkinCtrls,
  SkinBoxCtrls, Vcl.StdCtrls;

type
  TForm37 = class(TForm)
    spSkinStdLabel1:    TspSkinStdLabel;
    artistlist:         TspSkinListBox;
    spSkinStdLabel2:    TspSkinStdLabel;
    memberlist:         TspSkinListBox;
    spSkinButton1:      TspSkinButton;
    spSkinButton2:      TspSkinButton;
    spSkinStdLabel3:    TspSkinStdLabel;
    membername:         TspSkinLabel;
    spSkinStdLabel4:    TspSkinStdLabel;
    membergend:         TspSkinLabel;
    spSkinStdLabel5:    TspSkinStdLabel;
    memberage:          TspSkinLabel;
    spSkinStdLabel6:    TspSkinStdLabel;
    membercountry:      TspSkinLabel;
    membercity:         TspSkinLabel;
    procedure artistlistListBoxClick(Sender: TObject);
    procedure memberlistListBoxClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  selband:   IXMLBandType;
  selmember: IXMLArtistType;
  Form37:    TForm37;

procedure UpdateUnsignedBands;

implementation



uses mainform;

procedure UpdateUnsignedBands;
var
  t: integer;
begin
  Form37.artistlist.Clear;

  for t := 0 to gameartists.Count - 1 do
  begin
    if artisthascontract(gameartists.Band[t].Name, gamerecordlabels) = False then
    begin
      form37.artistlist.Items.Add(gameartists.Band[t].Name);
    end;

  end;

end;


{$R *.dfm}


procedure ListMembers(band: IXMLBandType);
var
  t: integer;
begin
  form37.memberlist.Clear;
  for t := 0 to band.Members.Count - 1 do
  begin
    form37.memberlist.Items.Add(band.Members.Artist[t].Handle);
  end;
end;

procedure TForm37.artistlistListBoxClick(Sender: TObject);
var
  ind: integer;
begin
  ind := GetArtistIndex(artistlist.Items[artistlist.ItemIndex], gameartists);
  if ind <> -1 then
  begin
    selband := gameartists.Band[ind];
    ListMembers(selband);
  end;
end;

procedure TForm37.memberlistListBoxClick(Sender: TObject);
begin
  selmember := selband.Members.Artist[memberlist.ItemIndex];

  membername.Caption := selmember.firstname + ' ' + selmember.LastName;
  membergend.Caption := selmember.Gender;
  memberage.Caption  := IntToStr(yearof(game_date) - selmember.BirthYear) +
    ' (born in ' + IntToStr(selmember.BirthYear) + ')';
  membercountry.Caption := selmember.Country;
  membercity.Caption := selmember.City;
end;

end.
