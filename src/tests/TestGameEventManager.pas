unit TestGameEventManager;

interface

uses
  DUnitX.TestFramework,
  Engine.Simulation.Events,
  System.SysUtils,
  System.DateUtils;

type
  [TestFixture]
  TTestGameEventManager = class
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure TestAddEvent;
    [Test]
    procedure TestProcessEvent;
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

  TMockMailSystem = class(TInterfacedObject, IMailSystem)
    procedure Initialize;
    procedure Update(const DeltaTime: Double);
    procedure Shutdown;
    procedure SendMail(const Sender, Recipient, Subject, Body: string);
    procedure SendDelayedMailToPlayer(DeliveryDate: TDateTime; SenderName, SenderEmail, Subject, Body: string);
  end;

  TMockGameDatabase = class(TInterfacedObject, IGameDatabase)
    procedure AddSingleReleaseAsTransaction(const rel: IXMLReleaseType);
  end;

implementation

{ TMockGameData }

function TMockGameData.GetArtists: IXMLPreDefinedArtistsType;
begin
  Result := nil;
end;

function TMockGameData.GetGameDate: TDateTime;
begin
  Result := Now;
end;

function TMockGameData.GetMusicShops: IXMLMusicStoresDBType;
begin
  Result := nil;
end;

function TMockGameData.GetPlayerMail: IXMLPlayerMessageDBType;
begin
  Result := nil;
end;

function TMockGameData.GetRecordLabels: IXMLPreDefRecordLabelsType;
begin
  Result := nil;
end;

function TMockGameData.GetReleases: IXMLReleaseDBType;
begin
  Result := nil;
end;

function TMockGameData.GetSceneGroups: IXMLReleaseGroupDBType;
begin
  Result := nil;
end;

function TMockGameData.GetSceneReleases: IXMLMusicSceneDBType;
begin
  Result := nil;
end;

function TMockGameData.GetSongs: IXMLPreDefSongsType;
begin
  Result := nil;
end;

function TMockGameData.GetPlayer: IXMLArtistType;
begin
  Result := nil;
end;

{ TMockMailSystem }

procedure TMockMailSystem.Initialize;
begin
end;

procedure TMockMailSystem.SendDelayedMailToPlayer(DeliveryDate: TDateTime;
  SenderName, SenderEmail, Subject, Body: string);
begin
end;

procedure TMockMailSystem.SendMail(const Sender, Recipient, Subject, Body: string);
begin
end;

procedure TMockMailSystem.Shutdown;
begin
end;

procedure TMockMailSystem.Update(const DeltaTime: Double);
begin
end;

{ TMockGameDatabase }

procedure TMockGameDatabase.AddSingleReleaseAsTransaction(const rel: IXMLReleaseType);
begin
end;

procedure TTestGameEventManager.Setup;
begin
  GlobalGameEventManager := TGameEventManager.Create(TMockGameData.Create, TMockMailSystem.Create, TMockGameDatabase.Create);
  GlobalGameEventManager.Events.Clear;
end;

procedure TTestGameEventManager.TearDown;
begin
  GlobalGameEventManager.Events.Clear;
end;

procedure TTestGameEventManager.TestAddEvent;
begin
  GlobalGameEventManager.AddGameWorldEvent(Now, 'Test Event', True, 0, 0, 'Test Text');
  Assert.AreEqual(1, GlobalGameEventManager.Events.Count);
  Assert.AreEqual('Test Event', GlobalGameEventManager.Events[0].event_title);
end;

procedure TTestGameEventManager.TestProcessEvent;
var
  TestDate: TDateTime;
begin
  TestDate := Now;
  GlobalGameEventManager.AddGameWorldEvent(TestDate, 'Test Event', False, EVENT_TYPE_NEW_ARTIST, 0, 'Test Text');
  
  // Should process and make visible
  GlobalGameEventManager.ProcessWorldEventVisibility(TestDate);
  
  Assert.IsTrue(GlobalGameEventManager.Events[0].Visible, 'Event should be visible after processing');
end;

end.
