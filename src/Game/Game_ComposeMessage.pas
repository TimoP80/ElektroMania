unit Game_ComposeMessage;

interface

uses
  Winapi.Windows, GameStructures, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
strutils_,  Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  GamePlayerEmail, Vcl.Dialogs, SkinBoxCtrls, Vcl.StdCtrls, Vcl.Mask, SkinCtrls, Engine_GameWorldSimulator;

type
  TGameComposeMessageForm = class(TForm)
    spSkinButton1:    TspSkinButton;
    spSkinButton2:    TspSkinButton;
    spSkinStdLabel1:  TspSkinStdLabel;
    msgto_name: TspSkinEdit;
    msgto_email: TspSkinEdit;
    AddressBook:      TspSkinComboBox;
    spSkinButton3:    TspSkinButton;
    spSkinStdLabel3:  TspSkinStdLabel;
    msgtext: TspSkinMemo;
    spSkinStdLabel4:  TspSkinStdLabel;
    context:          TspSkinComboBox;
    spSkinStdLabel5:  TspSkinStdLabel;
    remixrequestlist: TspSkinComboBox;
    spSkinStdLabel6:  TspSkinStdLabel;
    fileslist: TspSkinListBox;
    addfile: TspSkinButton;
    deletefile: TspSkinButton;
    spSkinStdLabel7:  TspSkinStdLabel;
    releaseselector:  TspSkinComboBox;
    spSkinStdLabel2: TspSkinStdLabel;
    mailsubject: TspSkinEdit;
    procedure UpdateSongSelector;
    procedure UpdateAddressBook;
    procedure UpdateReleaseSelector;
    procedure contextClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure AddressBookClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GameComposeMessageForm: TGameComposeMessageForm;
  SongUIDList:    TStrings;
  ReleaseUIDList: TStrings;
  addrindexlist: TStringlist;
  addr: IXMLAddressType;

implementation

uses mainform;

{$R *.dfm}


procedure TGameComposeMessageForm.UpdateReleaseSelector;
var
  t: integer;
begin
  releaseselector.Items.Clear;
  releaseuidlist.Clear;

  for t := 0 to gamereleases.Count - 1 do
  begin
    if gamereleases.Release[t].Artist = playerband.Name then
    begin
      releaseuidlist.Add(gamereleases.Release[t].ReleaseUID);
      releaseselector.Items.add(GetReleaseArtist(gamereleases.Release[t]) +
        ' - ' + gamereleases.Release[t].Title);
    end;
  end;

end;

procedure TGameComposeMessageForm.UpdateSongSelector;
var
  t: integer;
begin
  SongUIDList.Clear;
  remixrequestlist.Items.Clear;

  // Here we obviously should display only original mixes
  for t := 0 to gamesongs.Count - 1 do
  begin
    if (gamesongs.Song[t].Artist = playerband.Name)
    and (gamesongs.Song[t].RemixFlag = false) then
    begin
      remixrequestlist.Items.Add(gamesongs.Song[t].DisplayedArtist +
        ' - ' + gamesongs.Song[t].Name);
      songuidlist.add(gamesongs.Song[t].SongUID);
    end;

  end;
end;

procedure TGameComposeMessageForm.UpdateAddressBook;
var
  t: integer;
begin
  addrindexlist.Sorted := true;
  AddressBook.Items.Clear;
  for t := 0 to gameplayermail.AddressBookDB.Count - 1 do
  begin
      addrindexlist.Add(gameplayermail.AddressBookDB.Address[t].Displayname +
      ' <' + gameplayermail.AddressBookDB.Address[t].EmailTarget + '>;'+inttostr(t));
      AddressBook.Items.Add(gameplayermail.AddressBookDB.Address[t].Displayname +
      ' <' + gameplayermail.AddressBookDB.Address[t].EmailTarget + '> ('+gameplayermail.AddressBookDB.Address[t].PersonAttachedTo+')');
  end;
end;

procedure TGameComposeMessageForm.contextClick(Sender: TObject);
begin
(*
None (Regular Message)
Remix Request
Send Promo Release
Collaboration Request
Remix Submission


*)

  remixrequestlist.Enabled := False;
  releaseselector.Enabled  := False;

  case context.ItemIndex of
    MESSAGE_CONTEXT_REQUESTREMIX:
    begin
      remixrequestlist.Enabled := True;
    end;
    MESSAGE_CONTEXT_PROMO_RELEASE:
    begin
      releaseselector.Enabled := True;
    end;

  end;

end;

procedure TGameComposeMessageForm.FormCreate(Sender: TObject);
begin
  SongUIDList := TStringList.Create;
  ReleaseUIDList := TStringList.Create;
  addrindexlist := TStringlist.Create;
end;

procedure TGameComposeMessageForm.spSkinButton3Click(Sender: TObject);
begin
if addr<>nil then
begin
  msgto_name.Text := addr.Displayname;
  msgto_email.Text := addr.EmailTarget;
end;
  // msgto_name.Text :=
end;

procedure TGameComposeMessageForm.AddressBookClick(Sender: TObject);
var ind: integer;

begin
ind := strtoint(extractword(2,addrindexlist[addressbook.itemindex],[';']));
addr := gameplayermail.AddressBookDB.Address[ind];


  end;

end.
