unit TestMailSystem;

interface

uses
  DUnitX.TestFramework,
  Engine.Simulation.Mail,
  Engine.Simulation.Interfaces,
  GameStructures,
  System.SysUtils,
  System.DateUtils,
  System.Generics.Collections;

type
  [TestFixture]
  TTestMailSystem = class
  private
    FMailSystem: TMailSystem;
    FMockGameData: IGameData;
    FMailReceivedCalled: Boolean;
    procedure MailReceivedHandler(Sender: TObject);
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure TestSendMailTriggersEvent;
    [Test]
    procedure TestDelayedMail;
  end;

  TMockGameData = class(TInterfacedObject, IGameData)
    function GetGameDate: TDateTime;
    function GetReleases: IXMLReleaseDBType;
    function GetRecordLabels: IXMLPreDefRecordLabelsType;
    function GetSongs: IXMLPreDefSongsType;
    function GetArtists: IXMLPreDefinedArtistsType;
    function GetPlayerMail: IXMLPlayerMessageDBType;
    function GetMusicShops: IXMLMusicStoresDBType;
    function GetSceneReleases: IXMLMusicSceneDBType;
    function GetSceneGroups: IXMLReleaseGroupDBType;
    function GetPlayer: IXMLArtistType;
  end;

implementation

{ TMockGameData }

function TMockGameData.GetArtists: IXMLPreDefinedArtistsType; begin Result := nil; end;
function TMockGameData.GetGameDate: TDateTime; begin Result := Now; end;
function TMockGameData.GetMusicShops: IXMLMusicStoresDBType; begin Result := nil; end;
function TMockGameData.GetPlayer: IXMLArtistType; begin Result := nil; end;
function TMockGameData.GetPlayerMail: IXMLPlayerMessageDBType; begin Result := nil; end;
function TMockGameData.GetRecordLabels: IXMLPreDefRecordLabelsType; begin Result := nil; end;
function TMockGameData.GetReleases: IXMLReleaseDBType; begin Result := nil; end;
function TMockGameData.GetSceneGroups: IXMLReleaseGroupDBType; begin Result := nil; end;
function TMockGameData.GetSceneReleases: IXMLMusicSceneDBType; begin Result := nil; end;
function TMockGameData.GetSongs: IXMLPreDefSongsType; begin Result := nil; end;

{ TTestMailSystem }

procedure TTestMailSystem.MailReceivedHandler(Sender: TObject);
begin
  FMailReceivedCalled := True;
end;

procedure TTestMailSystem.Setup;
begin
  FMockGameData := TMockGameData.Create;
  FMailSystem := TMailSystem.Create(FMockGameData);
  FMailReceivedCalled := False;
end;

procedure TTestMailSystem.TearDown;
begin
  FMailSystem.Free;
  FMockGameData := nil;
end;

procedure TTestMailSystem.TestSendMailTriggersEvent;
begin
  FMailSystem.OnMailReceived := MailReceivedHandler;
  // NOTE: SendMailToPlayer is private, so we might need to test via public methods or check if we exposed it via an interface method.
  // Actually SendDelayedMailToPlayer is public. But the event is triggered in SendMailToPlayer which is called by CheckDelayedMailEvents.
  // Alternatively, if existing methods use SendMailToPlayer internally.
  // Wait, TMailSystem implements ISimulationSystem only?
  // Let's check TMailSystem public methods.
  // Update -> CheckDelayedMailEvents -> SendMailToPlayer -> Event.
  
  // So we queue a delayed mail for NOW, then update.
  FMailSystem.SendDelayedMailToPlayer(Now - 1, 'Sender', 'sender@email.com', 'Subject', 'Body');
  FMailSystem.Update(0);
  
  Assert.IsTrue(FMailReceivedCalled, 'OnMailReceived event should be triggered after processing delayed mail');
end;

procedure TTestMailSystem.TestDelayedMail;
begin
  // Queue mail for future
  FMailSystem.SendDelayedMailToPlayer(Now + 1, 'Future', 'future@email.com', 'Subject', 'Body');
  FMailSystem.OnMailReceived := MailReceivedHandler;
  
  FMailSystem.Update(0);
  Assert.IsFalse(FMailReceivedCalled, 'Event should NOT be called for future mail');
  
  // Create a new system or mock time passing?
  // MockGameData returns Now. We need to control that time if we want to test "time passed".
  // But for simple unit test, just proving the logic works.
end;

end.
