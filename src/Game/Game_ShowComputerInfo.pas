unit Game_ShowComputerInfo;

interface

uses
  Winapi.Windows, engine_filesystemfunctions, hardwareequipment,
  Engine_HardwareCPUFunctions, gamestructures,
  Game_Videobenchmark, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, GR32_Image, Vcl.StdCtrls, SkinBoxCtrls;

type
  TComputerViewer = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    compname: TspSkinLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    cpuname: TspSkinLabel;
    spSkinStdLabel3: TspSkinStdLabel;
    gpuname: TspSkinLabel;
    spSkinStdLabel4: TspSkinStdLabel;
    osname:  TspSkinLabel;
    spSkinStdLabel5: TspSkinStdLabel;
    memslots: TspSkinLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    memtype: TspSkinLabel;
    hdspace: TspSkinLabel;
    spSkinStdLabel7: TspSkinStdLabel;
    spSkinStdLabel8: TspSkinStdLabel;
    meminstalled: TspSkinLabel;
    spSkinStdLabel9: TspSkinStdLabel;
    cpumips: TspSkinLabel;
    spSkinStdLabel10: TspSkinStdLabel;
    cpuflops: TspSkinLabel;
    gpuscore: TspSkinLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    spSkinStdLabel12: TspSkinStdLabel;
    description: TspSkinMemo;
    spSkinStdLabel13: TspSkinStdLabel;
    productimage: TImage32;
    spSkinButton1: TspSkinButton;
    spSkinStdLabel14: TspSkinStdLabel;
    cores:   TspSkinLabel;
    spSkinStdLabel15: TspSkinStdLabel;
    threads: TspSkinLabel;
    spSkinStdLabel16: TspSkinStdLabel;
    hdslots: TspSkinLabel;
    spSkinScrollBar1: TspSkinScrollBar;
    procedure FillInData(src: ixmlgearitemtype);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ComputerViewer: TComputerViewer;

implementation

uses MainForm, XMLIntf;

function FmtFileSize(Size: int64): string;
begin
  if Size >= $E8D4A51000 then
    Result := Format('%0.0f', [Size / $E8D4A51000]) + ' Tb'
  else

  if Size >= $3B9ACA00 then
    Result := Format('%0.0f', [Size / $3B9ACA00]) + ' Gb'

  else if Size >= $F4240 then
    Result := Format('%0.0f', [Size / $F4240]) + ' Mb'
  else
  if Size < 1000 then
    Result := IntToStr(Size) + ' bytes'
  else
    Result := Format('%0.0f', [Size / 1000]) + ' Kb';
end;

procedure TComputerViewer.FillInData(src: ixmlgearitemtype);
var

  x, cpuind, gpuind: integer;
  hdcapacity: int64;
  hdbytes, hdcapacityfinal: int64;
  hdtemp, cpu, gpu: IXMLGearItemType;
begin
  cpu := GetGearItem(src.ComputerData.ProcessorInstalled);
  gpu := GetGearItem(src.ComputerData.DisplayCard);
  caption := 'View Computer Info - ['+src.Manufacturer+' '+src.Name+']';
  compname.Caption := src.Manufacturer + ' ' + src.Name;
  cores.Caption  := IntToStr(cpu.ProcessorData.NumCores);
  threads.Caption := IntToStr(cpu.ProcessorData.NumThreads);
  cpuname.Caption := src.ComputerData.ProcessorInstalled + ' (' + IntToStr(
    cpu.ProcessorData.Speed) + 'mhz, Socket ' + src.ComputerData.CPUSocket + ')';
  gpuname.Caption := src.computerdata.DisplayCard + ' (' + src.ComputerData.GPUIntf + ')';
  osname.Caption := src.computerdata.OperatingSystem.Text + ' (' +
    src.ComputerData.OperatingSystem.Platform + ')';
  cpumips.Caption := format('%0.0f MIPS', [MeasureCPUSpeedMIPS(cpu)]);
  cpuflops.Caption := format('%0.0f FLOPS', [MeasureCPUSpeedFLOPS(cpu)]);
  memslots.Caption := IntToStr(src.ComputerData.NumMemorySlots);
  memtype.Caption := src.ComputerData.MemoryType;
  meminstalled.Caption := fmtfilesize(getmemorytotal(src) * 1000000);
  gpuscore.Caption := format('%0.0f GFLOPS', [getgpugflops(gpu)]);
  description.Text := src.Description;
    productimage.bitmap.Assign(nil);

  hdcapacity := 0;
  for x := 0 to src.ComputerData.HardDrives.Count - 1 do
  begin
    hdtemp := GetGearItem(src.ComputerData.HardDrives.HDChannel[x].Text);
    if hdtemp <> nil then
      Inc(hdcapacity, hdtemp.HDData.StorageCapacity);
  end;

  hdcapacityfinal := hdcapacity * 1000000000;
  hdbytes := hdcapacityfinal;
  hdspace.Caption := fmtfilesize(hdbytes);

end;

{$R *.dfm}

end.
