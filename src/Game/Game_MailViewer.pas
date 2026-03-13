unit Game_MailViewer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs,  GamePlayerEmail, System.DateUtils, Engine_Gameworldsimulator, game_msgdialog, SkinCtrls, Vcl.StdCtrls, Gamestructures, SkinBoxCtrls;

type
  TForm44 = class(TForm)
    spSkinStdLabel12: TspSkinStdLabel;
    spSkinStdLabel13: TspSkinStdLabel;
    spSkinStdLabel14: TspSkinStdLabel;
    spSkinStdLabel52: TspSkinStdLabel;
    emailfrom:        TspSkinLabel;
    emailsubj:        TspSkinLabel;
    emailmsg:         TspSkinMemo;
    spSkinScrollBar1: TspSkinScrollBar;
    datesent:         TspSkinLabel;
    spSkinButton1: TspSkinButton;
    emailto: TspSkinLabel;
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    songattachment: TspSkinLabel;
    spSkinButton2: TspSkinButton;
    spSkinButton3: TspSkinButton;
    procedure spSkinButton1Click(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form44: TForm44;
  msg: IXMLMessageType;
implementation

uses Game_Composemessage, Game_Gamescreenmain, mainform;

{$R *.dfm}

procedure TForm44.spSkinButton1Click(Sender: TObject);
begin
form44.hide;
end;

procedure TForm44.spSkinButton2Click(Sender: TObject);
var u: integer;
begin
     for u := 0 to gamesongs.Count-1 do
      begin
        if gamesongs.Song[u].Status = 'Mailed' then
        begin
            DisplayGameMessageAutoSize('You have accepted the remix '+buildtracktitle(gamesongs.Song[u]));
          gamesongs.Song[u].Status := 'Completed';
           Game_UpdateSongList;
        end;
      end;
end;

procedure TForm44.spSkinButton3Click(Sender: TObject);
var process_date: TDateTime;
begin
form44.Hide;


gamecomposemessageform.UpdateSongSelector;
  gamecomposemessageform.UpdateReleaseSelector;
  gamecomposemessageform.UpdateAddressBook;
GameComposeMessageForm.msgto_name.Text := themsg.From.Text;
GameComposeMessageForm.msgto_email.text := themsg.From.Email;
gamecomposemessageform.mailsubject.Text := 'RE: '+themsg.Subject;
gamecomposemessageform.msgtext.Text := 'Previous message sent by '+themsg.From.text+': '+#13#10+themsg.MessageBody;
gamecomposemessageform.msgtext.Text := stringreplace(gamecomposemessageform.msgtext.Text, #13,'',[rfReplaceAll]);
gamecomposemessageform.msgtext.Text := stringreplace(gamecomposemessageform.msgtext.Text, #10,'\n',[rfReplaceAll]);
gamecomposemessageform.msgtext.Text := stringreplace(gamecomposemessageform.msgtext.Text, '\n',#13#10,[rfReplaceAll]);

  gamecomposemessageform.showmodal;
  if gamecomposemessageform.modalresult = mrOk then
  begin
    // Need something to process the mail that was sent
    // keyword h�ss�kk� perseen kikkare tms
    msg := gameplayermail.Message.Add;
    msg.Folder := 'Sent';
    msg.From.Email := player.Email;
    msg.From.Text := player.FirstName + ' ' + player.LastName;
    msg.To_.Email := gamecomposemessageform.msgto_email.Text;
    msg.To_.Text := gamecomposemessageform.msgto_name.Text;
    msg.Subject := gamecomposemessageform.mailsubject.Text;
    msg.MessageBody := gamecomposemessageform.msgtext.Text;
    msg.IsRead := True;
    msg.SendDate := datetostr(game_date);

    msg.PlayerMailContextData.MailType :=
      determineemailcontext(gamecomposemessageform.context.ItemIndex);
    if gamecomposemessageform.remixrequestlist.ItemIndex <> -1 then
      msg.PlayerMailContextData.SongUID :=
        SongUIDList[gamecomposemessageform.remixrequestlist.ItemIndex];

    debug('======================================================');
    debug('                  E-Mail message sent');
    debug('======================================================');
    debug('From:                   ' + msg.From.Text + ' <' +
      msg.From.Email + '>');
    debug('To:                     ' + msg.To_.Text + ' <' +
      msg.To_.Email + '>');
    debug('Subject:                ' + msg.Subject);
    debug('');
    debug('Message context:        ' + msg.PlayerMailContextData.MailType);
    if msg.PlayerMailContextData.SongUID <> '' then
      debug('UID Data:               ' + msg.PlayerMailContextData.SongUID);

    // if msg.PlayerMailContextData.SongUID <> '' then
    // msg.PlayerMailContextData.MailType
    process_date := game_date;
    // cannot reply on the same day LOL
    process_date := incday(game_date, 1 + random(4));
    debug('Message index:          ' + IntToStr(gameplayermail.Message.Count));
    debug('Recipient replies on :  ' + datetostr(process_date));
    debug('======================================================');
    addgameworldevent(process_date, '', False,
      EVENT_TYPE_PROCESS_MAIL_SENT_BY_PLAYER,
      gameplayermail.Message.Count - 1, '');
    // msg.SongAttachment :=
    RefreshEmailList;
  end;

end;

end.
