unit Engine.Simulation.Core;

interface

uses
  System.Generics.Collections,
  Engine.Simulation.Interfaces;

type
  TSimulationEngine = class
  private
    FSystems: TList<ISimulationSystem>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure RegisterSystem(const System: ISimulationSystem);
    procedure Update(const DeltaTime: Double);
  end;

var
  GlobalSimulationEngine: TSimulationEngine;

implementation

uses
  System.Threading;

{ TSimulationEngine }

constructor TSimulationEngine.Create;
begin
  FSystems := TList<ISimulationSystem>.Create;
end;

destructor TSimulationEngine.Destroy;
begin
  FSystems.Free;
  inherited;
end;

procedure TSimulationEngine.RegisterSystem(const System: ISimulationSystem);
begin
  FSystems.Add(System);
  System.Initialize;
end;

procedure TSimulationEngine.Update(const DeltaTime: Double);
begin
  // Basic sequential update for now, will add threading later
  for var System in FSystems do
  begin
    System.Update(DeltaTime);
  end;
end;

initialization
  GlobalSimulationEngine := TSimulationEngine.Create;

finalization
  GlobalSimulationEngine.Free;

end.
