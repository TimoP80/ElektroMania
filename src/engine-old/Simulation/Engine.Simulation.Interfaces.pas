unit Engine.Simulation.Interfaces;

interface

uses
  PredefinedReleases, RecordLabels, MusicStores, MusicSceneDB,
  artistpool_predefined, predefined_songs, GamePlayerEmail,
  Xml.XMLIntf, SceneGroups, System.Classes;

type
  ISimulationSystem = interface
    ['{12345678-1234-1234-1234-1234567890AB}']
    procedure Initialize;
    procedure Update(const DeltaTime: Double);
    procedure Shutdown;
  end;

  IMailSystem = interface(ISimulationSystem)
    ['{ABCDEF01-1234-1234-1234-1234567890AB}']
    procedure SendDelayedMailToPlayer(date: TDateTime; from: string; email: string;
      subject: string; msg: string; songattachment: string = '');
    function GetOnMailReceived: TNotifyEvent;
    procedure SetOnMailReceived(const Value: TNotifyEvent);
    property OnMailReceived: TNotifyEvent read GetOnMailReceived write SetOnMailReceived;
  end;

  IGameDatabase = interface
    ['{98765432-1234-1234-1234-1234567890AB}']
    procedure AddSingleReleaseAsTransaction(const rel: IXMLReleaseType);
  end;



implementation

end.
