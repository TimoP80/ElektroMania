unit Engine.Simulation.Mail;

interface

uses
  System.Classes, System.SysUtils, System.Generics.Collections, System.DateUtils,
  Engine.Simulation.Interfaces, GameStructures, GamePlayerEmail, GameEngineConfig,
  Xml.XMLIntf;

type
  TFileAttachment = record
    filename: ansistring;
    filesize: int64;
    content_type: ansistring;
    contents: ansistring;
  end;

  TMailData = class
  public
    triggerdate: TDateTime;
    from: ansistring;
    email: ansistring;
    songattachment: ansistring;
    releaseattachment: ansistring;
    fileattachments: TArray<TFileAttachment>;
    message_context: integer;
    mailto: ansistring;
    mailto_email: ansistring;
    subject: ansistring;
    msgtext: ansistring;
    processed: Boolean;
  end;

  TMailSystem = class(TInterfacedObject, IMailSystem)
  private
    FDelayedMails: TObjectList<TMailData>;
    procedure SendMailToPlayer(from, email, subject, body: string; songattachment: string = '');
    procedure CheckDelayedMailEvents(date: TDateTime);
    procedure ReadDelayedMailEvents(fname: string);
    procedure WriteDelayedMailEvents(fname: string);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Initialize;
    procedure Update(const DeltaTime: Double);
    procedure Shutdown;

    procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
      subject: string; msg: string; songattachment: string = '');

    function GetOnMailReceived: TNotifyEvent;
    procedure SetOnMailReceived(const Value: TNotifyEvent);
    property OnMailReceived: TNotifyEvent read GetOnMailReceived write SetOnMailReceived;
  private
    FOnMailReceived: TNotifyEvent;

var
  GlobalMailSystem: TMailSystem;

implementation

uses
  Engine_FileSystemFunctions;

{ TMailSystem }

constructor TMailSystem.Create;
begin
  FDelayedMails := TObjectList<TMailData>.Create(True);
end;

destructor TMailSystem.Destroy;
begin
  FDelayedMails.Free;
  inherited;
end;

procedure TMailSystem.Initialize;
begin
  // Load delayed mails
  // Assuming filename is standard or passed via config. For now using hardcoded name from original code
  // Original code used 'WorldSentMailEventTABLE.dat' (implied from Readheader)
  // But filename was passed as argument.
  // We'll assume a default path or get it from config.
  // For now, let's use a fixed path relative to game data.
  // Original code called ReadDelayedMailEvents(fname) from somewhere.
  // We'll try to load from 'Data/WorldSentMailEventTABLE.dat'
  if FileExists('Data/WorldSentMailEventTABLE.dat') then
    ReadDelayedMailEvents('Data/WorldSentMailEventTABLE.dat');
end;

procedure TMailSystem.Shutdown;
begin
  WriteDelayedMailEvents('Data/WorldSentMailEventTABLE.dat');
end;

procedure TMailSystem.Update(const DeltaTime: Double);
begin
  // Check for delayed mails
  // game_date is from GameEngineConfig
  CheckDelayedMailEvents(game_date);
end;

procedure TMailSystem.SendMailToPlayer(from, email, subject, body: string; songattachment: string = '');
var
  msg: IXMLMessageType;
begin
  msg := gameplayermail.Message.Add;
  msg.from.text := from;
  msg.from.email := email;
  msg.To_.email := player.email;
  msg.To_.text := player.FirstName + ' ' + player.lastname;
  msg.folder := 'Inbox';

  msg.SongAttachment := songattachment;
  msg.subject := subject;
  msg.MessageBody := body;
  msg.SendDate := datetostr(game_date);
  msg.IsRead := False;
  msg.IsRead := False;
  // RefreshEmailList; // This seems to be a UI update function, we might need to trigger an event or ignore it for now
  if Assigned(FOnMailReceived) then
    FOnMailReceived(Self);
end;

procedure TMailSystem.CheckDelayedMailEvents(date: TDateTime);
var
  i: integer;
  mail: TMailData;
begin
  for i := 0 to FDelayedMails.Count - 1 do
  begin
    mail := FDelayedMails[i];
    if (mail.processed = False) and (date >= mail.triggerdate) then // Changed = to >= to be safer
    begin
      SendMailToPlayer(mail.from, mail.email, mail.subject, mail.msgtext, mail.songattachment);
      mail.processed := True;
    end;
  end;
end;

procedure TMailSystem.SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
  subject: string; msg: string; songattachment: string = '');
var
  mail: TMailData;
begin
  mail := TMailData.Create;
  mail.triggerdate := date;
  mail.from := from;
  mail.email := email;
  mail.songattachment := songattachment;
  // mail.message_context := MESSAGE_CONTEXT_REGULAR; // Need to define constants or use enum
  mail.mailto := player.FirstName + ' ' + player.lastname;
  mail.mailto_email := player.email;
  mail.subject := subject;
  mail.msgtext := msg;
  mail.processed := False;
  FDelayedMails.Add(mail);
end;

procedure TMailSystem.ReadDelayedMailEvents(fname: string);
var
  T: integer;
  f: file;
  Mailcnt: integer;
  mail: TMailData;
begin
  if not FileExists(fname) then Exit;

  assignfile(f, fname);
  Reset(f, 1);
  ReadHeader(f, 'WorldSentMailEventTABLE v1.0');
  
  BlockRead(f, Mailcnt, 4);
  for T := 0 to Mailcnt - 1 do
  begin
    mail := TMailData.Create;
    BlockRead(f, mail.triggerdate, SizeOf(TDateTime));
    BlockRead(f, mail.processed, 1);
    
    ReadString(f, mail.from);
    ReadString(f, mail.email);
    ReadString(f, mail.mailto);
    ReadString(f, mail.mailto_email);
    ReadString(f, mail.songattachment);
    ReadString(f, mail.releaseattachment);
    ReadString(f, mail.subject);
    ReadString(f, mail.msgtext);
    
    FDelayedMails.Add(mail);
  end;
  CloseFile(f);
end;

procedure TMailSystem.WriteDelayedMailEvents(fname: string);
var
  T: integer;
  f: file;
  mail: TMailData;
  cnt: integer;
begin
  assignfile(f, fname);
  Rewrite(f, 1);
  WriteStringNoLength(f, 'WorldSentMailEventTABLE v1.0');
  
  cnt := FDelayedMails.Count;
  BlockWrite(f, cnt, 4);
  for T := 0 to cnt - 1 do
  begin
    mail := FDelayedMails[T];
    BlockWrite(f, mail.triggerdate, SizeOf(TDateTime));
    BlockWrite(f, mail.processed, 1);
    WriteString(f, mail.from);
    WriteString(f, mail.email);
    WriteString(f, mail.mailto);
    WriteString(f, mail.mailto_email);
    WriteString(f, mail.songattachment);
    WriteString(f, mail.releaseattachment);
    WriteString(f, mail.subject);
    WriteString(f, mail.msgtext);
  end;
  CloseFile(f);
end;

function TMailSystem.GetOnMailReceived: TNotifyEvent;
begin
  Result := FOnMailReceived;
end;

procedure TMailSystem.SetOnMailReceived(const Value: TNotifyEvent);
begin
  FOnMailReceived := Value;
end;

initialization
  GlobalMailSystem := TMailSystem.Create;
  GlobalMailSystem.Initialize;

finalization
  GlobalMailSystem.Shutdown;
  GlobalMailSystem.Free;

end.
