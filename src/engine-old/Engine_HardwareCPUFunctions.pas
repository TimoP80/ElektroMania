unit Engine_HardwareCPUFunctions;

interface

uses System.Classes, HardwareEquipment, GameStructures, System.SysUtils;

function MeasureCPUSpeedMIPS(hw: IXMLGearItemType; corespeedoverride: integer = -1; turbooverride: integer = -1): extended;
function MeasureCPUSpeedFLOPS(hw: IXMLGearItemType; corespeedoverride: integer = -1; turbooverride: integer = -1): extended;

function GetMemoryTotal(thegearitem: IXMLGearItemType): int64;

implementation

uses MainForm, DataEditor;

function GetMemoryTotal(thegearitem: IXMLGearItemType): int64;
var
  themem: IXMLGearItemType;
  t: integer;
  size, total: int64;
begin
  Result := 0;
  for t := 0 to thegearitem.ComputerData.MemoryBanks.Count - 1 do
  begin

    if thegearitem.ComputerData.MemoryBanks.Slot[t].Memory_installed = 'True' then
    begin
      themem := GetGearItem(thegearitem.ComputerData.MemoryBanks.Slot[t].Text);
      if themem <> nil then
      begin
        size  := themem.MemoryData.ModuleSize;
        total := total + size;
      end;
    end;
  end;
  Result := total;
end;

function MeasureCPUSpeedMIPS(hw: IXMLGearItemType; corespeedoverride: integer = -1; turbooverride: integer = -1): extended;
var
  i: integer;
  instructionspermhz: extended;
  instructionspersecond: extended;
  corespeed: extended;
  coreturbo: extended;
  numthreads, numcores: extended;
  mips: extended;
  instructionbonus: extended;
  instructionsdivisor: extended;
  tech: TStrings;
  l3cache, l2cache: extended;
begin
debug('CpuPerf(): Assessing cpu performance for '+hw.manufacturer+' '+hw.Name);
  numcores := hw.ProcessorData.NumCores;
  numthreads := hw.ProcessorData.NumThreads;
  if corespeedoverride<>-1 then
  corespeed := corespeedoverride else
  corespeed := hw.ProcessorData.Speed;

  if turbooverride<>-1 then
  coreturbo := turbooverride else
  coreturbo := hw.processordata.TurboClock;

  l2cache := hw.ProcessorData.L2Cache;
  l3cache := hw.processordata.l3cache;
  tech := TStringList.Create;
  tech.commatext := hw.processordata.Technologies.Data;
  instructionbonus := 0.0;
  instructionsdivisor := 4.0;
  if tech.indexof('MMX') <> -1 then
  begin
    instructionsdivisor := 3.7;
    instructionbonus := instructionbonus + 15;
  end;

  if tech.indexof('SSE') <> -1 then
  begin
    instructionsdivisor := 3.5;
    instructionbonus := instructionbonus + 25;
  end;
  if tech.indexof('SSE2') <> -1 then
  begin
    instructionsdivisor := 3.2;
    instructionbonus := instructionbonus + 50;
  end;
  if tech.indexof('SSE3') <> -1 then
  begin
    instructionsdivisor := 3.1;
    instructionbonus := instructionbonus + 50;
  end;
  if tech.indexof('SSE4') <> -1 then
  begin
    instructionsdivisor := 2.5;
    instructionbonus := instructionbonus + 75;
  end;
  if tech.indexof('SSE4.1') <> -1 then
  begin

    instructionbonus := instructionbonus + 475;
  end;
    if tech.indexof('SSE4.2') <> -1 then
  begin

    instructionbonus := instructionbonus + 775;
  end;
  if tech.indexof('AVX') <> -1 then
  begin
    instructionsdivisor := 1.6;
    instructionbonus := instructionbonus + 6250;
  end;

  if tech.indexof('AVX2') <> -1 then
  begin
    instructionsdivisor := 1.6;
    instructionbonus := instructionbonus + 7450;
  end;

  if tech.indexof('SSE5') <> -1 then
  begin
    instructionsdivisor := 1.8;
    instructionbonus := instructionbonus + 100;
  end;
  if tech.indexof('HyperCPU') <> -1 then
  begin
    instructionsdivisor := 0.2;
    instructionbonus := instructionbonus + 600;
  end;

  if tech.indexof('UltraCPU') <> -1 then
  begin
    instructionsdivisor := 0.15;
    instructionbonus := instructionbonus + 3200;
  end;
  if tech.indexof('ExtremeCPU') <> -1 then
  begin
    instructionsdivisor := 0.09;
    instructionbonus := instructionbonus + 6500;
  end;

  if numthreads>numcores then
  begin
    instructionbonus := instructionbonus * (numthreads * 0.250) * 1.75;
  end;
  debug('CPUPerf(): Instruction bonus: ' + format('%0.2f', [instructionbonus]));
  debug('CPUPerf(): Instruction divisor: ' + format('%0.2f', [instructionsdivisor]));

  instructionspermhz := 0;
  mips := 0;
  if l3cache > 0 then
    instructionspermhz := ((corespeed * numcores) +
      (((l3cache / 5) + (l2cache / 5) + instructionbonus) / instructionsdivisor)) / 620
  else

    instructionspermhz := ((corespeed * numcores) +
      (((l2cache / 5) + instructionbonus) / instructionsdivisor)) / 620;
  debug('CPUPerf(): Instructions per megahertz: ' + format('%0.2f', [instructionspermhz]));
  if coreturbo>corespeed then
  mips := instructionspermhz * coreturbo else
  mips := instructionspermhz * corespeed;
  Result := mips;
  debug('CPUPerf(): final result ' + format('%0.2f', [mips]));

end;

function MeasureCPUSpeedFLOPS(hw: IXMLGearItemType; corespeedoverride: integer = -1; turbooverride: integer = -1): extended;
var
  i: integer;
  instructionspermhz: extended;
  instructionspersecond: extended;
  coreturbo, corespeed: extended;
  numcores: integer;
  flops: extended;
  instructionbonus: extended;
  instructionsdivisor: extended;
  tech: TStrings;
  l2cache: extended;
begin
  numcores := hw.ProcessorData.NumCores;
  if corespeedoverride<>-1 then
  corespeed := corespeedoverride else
  corespeed := hw.ProcessorData.Speed;

  if turbooverride<>-1 then
  coreturbo := turbooverride else
  coreturbo := hw.processordata.TurboClock;

  l2cache := hw.ProcessorData.L2Cache;
  tech := TStringList.Create;
  tech.commatext := hw.processordata.Technologies.Data;
  instructionbonus := 0.0;
  instructionsdivisor := 4.0;

  if tech.indexof('SSE') <> -1 then
    instructionsdivisor := 3.5;
  if tech.indexof('SSE2') <> -1 then
    instructionsdivisor := 3.2;
  if tech.indexof('SSE3') <> -1 then
  begin
    instructionsdivisor := 2.5;
    instructionbonus := 300;
  end;
  if tech.indexof('SSE4') <> -1 then
  begin
    instructionsdivisor := 1.5;
    instructionbonus := 350;
  end;
  if tech.indexof('SSE5') <> -1 then
  begin
    instructionsdivisor := 0.8;
    instructionbonus := 400;
  end;

  if tech.indexof('AVX') <> -1 then
  begin
    instructionsdivisor := 0.6;
    instructionbonus := 2400;
  end;

  if tech.indexof('AVX2') <> -1 then
  begin
    instructionsdivisor := 0.5;
    instructionbonus := 6400;
  end;
  if tech.indexof('HyperCPU') <> -1 then
  begin
    instructionsdivisor := 0.4;
    instructionbonus := 2500;
  end;

  if tech.indexof('UltraCPU') <> -1 then
  begin
    instructionsdivisor := 0.15;
    instructionbonus := 7500;
  end;
  if tech.indexof('ExtremeCPU') <> -1 then
  begin
    instructionsdivisor := 0.09;
    instructionbonus := 16000;
  end;
  instructionspermhz := ((corespeed * numcores) +
    ((l2cache + instructionbonus) / instructionsdivisor)) / 750;

  if coreturbo>corespeed then
  flops  := instructionspermhz * coreturbo else

  flops  := instructionspermhz * corespeed;
  Result := flops;
end;


end.
