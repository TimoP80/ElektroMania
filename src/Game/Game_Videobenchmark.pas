unit Game_VideoBenchmark;

interface

uses
  System.Math, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, HardwareEquipment, Vcl.StdCtrls,  Vcl.Mask;

type
  TForm27 = class(TForm)
    procedure spSkinXFormButton1Click(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form27: TForm27;


// Constants to get proper and realistic performance scaling

// Things that should affect frame rate

 // - core frequency 60%
 // - memory frequency 60%
 // - shader frequency 10%
 // - card GFLOPS value
 // - memory bus width
 // - TMUs
 // - ROPs

// So far problems are:

 // - CPU Frequency scaling is too high
 // - Shader frequency scaling is too high (fps bumps up way too easily)
 // - cards with a higher shader frequency vs core freq perform faster and it shouldn't

  (*
    REAL 3dMark06 example results for various cpu + display card combinations

    Athlon 64 X2 4800+ with 8600GT:

    GT1 16.42 fps     \
                       >- 2041
    GT2 17.59 fps     /


    CPU1 0.6fps       \
                       >- 1906
    CPU2 0.97fps      /


    GT3 17.32fps      \
                       >- 1908
    GY4 20.84fps      /


  *)


function GameTest1_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
function GameTest2_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
function GameTest3_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
function GameTest4_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
function Test_GPU_Performance(cpuname: string; gearitem: IXMLGearItemType): extended;
procedure GFXTest_UpdateCPUList;
function GetGPUGFLOPS(gearitem: IXMLGearItemType): extended;
procedure Run_FireStrike (gpu: IXMLGearItemType; cpu: IXMLGearItemType; var cpuscore: integer; var gpuscore: integer; var combinedscore: integer; var totalscore: integer);
function BenchmarkFPS_CPU(gpu: IXMLGearItemType; displaycaption: string; simulatedframes: integer; cpumips: extended = 0.0; usedisplay: boolean = True; FrameRateBase: Integer = 8; FrameRateModifier: integer = 0): extended;

implementation

uses ComputerMemorySticksEditor, Engine_HardwareCPUFunctions,
  GameStructures, DataEditor,GameEngineConfig,  Mainform, ComObj;

{$R *.dfm}

procedure dbg_msg(s: string);
begin
  application.ProcessMessages;
end;


function GetGPUGFLOPS(gearitem: IXMLGearItemType): extended;
var
  corefreq: integer;
  shaders: extended;
begin
  corefreq := gearitem.DisplayCardData.GPUFreq;

 shaders := gearitem.DisplayCardData.ShaderProcessors;

    Result := (shaders * 2 * corefreq / 1000);
end;

function GameTest1_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod: extended;
  performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  cpumodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result  := 0.0;
  corefreq := thegearitem.DisplayCardData.GPUFreq;
  memfreq := thegearitem.DisplayCardData.MemoryFreq;
  shaderfreq := thegearitem.displaycarddata.ShaderFreq;
  membus  := thegearitem.DisplayCardData.BusWidth;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := thegearitem.DisplayCardData.ShaderProcessors div 5
  else
    shaders := thegearitem.DisplayCardData.ShaderProcessors;
  tmus := thegearitem.DisplayCardData.TMUs;
  rops := thegearitem.DisplayCardData.ROPs;
  gflops := GetGPUGFLOPS(thegearitem);
  debug('gpu performance: ' + IntToStr(trunc(gflops)) + ' GFLOPS');
  numframes  := 1600;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 10;
(*  speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.');
*)
  gflopmod := 1.00 + (gflops * 0.001);
  gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
 debug(format('GFlopModifier = %0.4f', [gflopmod]));
  fpspeakmodifier := 0.000;
   Debug('CPU MIPS  = '+IntToStr(Trunc(cpumips)));
// CPU speed modifiers
// based on mips and gflops
 cpumodifier := 1.0;
  if (gflops>=1000.0) and (cpumips > 100000.0) then
  cpumodifier := 1.05 else
  if (gflops>=1000.0) and (cpumips < 100000.0) then
  cpumodifier := 0.85 else
  if (gflops>=1000.0) and (cpumips < 50000.0) then
  cpumodifier := 0.75 else
  if (gflops>=2000.0) and (cpumips < 50000.0) then
  cpumodifier := 0.65;

  for I := 0 to numframes - 1 do
  begin
    this_frame := (((membus) * (shaderfreq * FACTOR_SHADERFREQ) +
      (corefreq * FACTOR_COREFREQ) + (memfreq * FACTOR_MEMFREQ)) / DIVIDE_RESULT) /
      performance_modifier;
    this_frame := this_frame * gflopmod;
    this_frame := this_frame * cpumodifier;
   // Debug('This frame ('+inttostr(i+1)+') = '+format('%0.2f fps',[this_frame]));
    performance_modifier := 10 + random(GameTest1_Random) / 1000;
   (* if (i >= speedupframestart) and (i <= speedupframeend) then
    begin
      if (membus = 128) then
        fpspeakmodifier := 1.00 + (random(50) / 4000)
      else
      if (membus = 256) then
        fpspeakmodifier := 1.00 + (random(150) / 4000)
      else

      if (membus = 320) then
        fpspeakmodifier := 1.00 + (random(170) / 4000)
      else
      if (membus = 384) then
        fpspeakmodifier := 1.00 + (random(190) / 4000)
      else
      if (membus = 448) then
        fpspeakmodifier := 1.00 + (random(250) / 4000)
      else
      if (membus = 512) then
        fpspeakmodifier := 1.00 + (random(300) / 4000);

      this_frame := this_frame * fpspeakmodifier;
    end;   *)


    total_framerate := total_framerate + this_frame;

  end;
  Result := total_Framerate / numframes;
  dbg_msg(format('Result = %0.2f fps', [Result]));
end;




function BenchmarkFPS(gpu: IXMLGearItemType; displaycaption: string; simulatedframes: integer; cpumips: extended = 0.0; usedisplay: boolean = True; FrameRateBase: Integer = 8; FrameRateModifier: integer = 0): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod: extended;
  performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  cpumodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result  := 0.0;
  corefreq := gpu.DisplayCardData.GPUFreq;
  memfreq := gpu.DisplayCardData.MemoryFreq;
  shaderfreq := gpu.displaycarddata.ShaderFreq;
  membus  := gpu.DisplayCardData.BusWidth;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := gpu.DisplayCardData.ShaderProcessors div 5
  else
    shaders := gpu.DisplayCardData.ShaderProcessors;

  tmus := gpu.DisplayCardData.TMUs;
  rops := gpu.DisplayCardData.ROPs;
  gflops := GetGPUGFLOPS(gpu);
  numframes  := simulatedframes;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 10;
  Debug(displaycaption);
  Debug('Framecount: '+IntToStr(numframes));
  Debug('Gpu gflops: '+inttostr(trunc(gflops)));
  (*  speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.');
*)
  gflopmod := 1.00 + (gflops * 0.001);
  gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
  fpspeakmodifier := 0.000;
// CPU speed modifiers
// based on mips and gflops

  for I := 0 to numframes - 1 do
  begin
    this_frame := (((membus) * (shaderfreq * FACTOR_SHADERFREQ) +
      (corefreq * FACTOR_COREFREQ) + (memfreq * FACTOR_MEMFREQ)) / DIVIDE_RESULT) /
      performance_modifier;
    this_frame := this_frame * gflopmod;
    performance_modifier := FrameRateBase + random(FrameRateModifier) / 1000;
   (* if (i >= speedupframestart) and (i <= speedupframeend) then
    begin
      if (membus = 128) then
        fpspeakmodifier := 1.00 + (random(50) / 4000)
      else
      if (membus = 256) then
        fpspeakmodifier := 1.00 + (random(150) / 4000)
      else

      if (membus = 320) then
        fpspeakmodifier := 1.00 + (random(170) / 4000)
      else
      if (membus = 384) then
        fpspeakmodifier := 1.00 + (random(190) / 4000)
      else
      if (membus = 448) then
        fpspeakmodifier := 1.00 + (random(250) / 4000)
      else
      if (membus = 512) then
        fpspeakmodifier := 1.00 + (random(300) / 4000);

      this_frame := this_frame * fpspeakmodifier;
    end;   *)


    total_framerate := total_framerate + this_frame;

  end;
  Result := total_Framerate / numframes;
  dbg_msg(format('Result = %0.2f fps', [Result]));
end;

function BenchmarkFPS_CPU(gpu: IXMLGearItemType; displaycaption: string; simulatedframes: integer; cpumips: extended = 0.0; usedisplay: boolean = True; FrameRateBase: Integer = 8; FrameRateModifier: integer = 0): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod: extended;
  performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  cpumodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result  := 0.0;
  corefreq := gpu.DisplayCardData.GPUFreq;
  memfreq := gpu.DisplayCardData.MemoryFreq;
  shaderfreq := gpu.displaycarddata.ShaderFreq;
  membus  := gpu.DisplayCardData.BusWidth;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := gpu.DisplayCardData.ShaderProcessors div 5
  else
    shaders := gpu.DisplayCardData.ShaderProcessors;

  tmus := gpu.DisplayCardData.TMUs;
  rops := gpu.DisplayCardData.ROPs;
  gflops := GetGPUGFLOPS(gpu);
  numframes  := simulatedframes;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 10;
  Debug(displaycaption);
  (*  speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.');
*)
  gflopmod := 1.00 + (gflops * 0.001);
  gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
  fpspeakmodifier := 0.000;
// CPU speed modifiers
// based on mips and gflops

  for I := 0 to numframes - 1 do
  begin
    this_frame := ((cpumips / DIVIDE_RESULT) / cpudivider)+performance_modifier;
    performance_modifier := random(FrameRateModifier);

  // Debug('PERF MOD this_frame test (('+inttostr(trunc(cpumips))+' / '+inttostr(divide_result)+') / '+IntToStr(CPUDivider)+'): '+inttostr(Trunc((cpumips / DIVIDE_result) / cpudivider)));
 //  Debug('PERF MOD = '+inttostr(Trunc(performance_modifier)));
//   Debug('CPU Test frame '+inttostr(i)+': '+inttostr(trunc(this_frame))+' fps.');
   (* if (i >= speedupframestart) and (i <= speedupframeend) then
    begin
      if (membus = 128) then
        fpspeakmodifier := 1.00 + (random(50) / 4000)
      else
      if (membus = 256) then
        fpspeakmodifier := 1.00 + (random(150) / 4000)
      else

      if (membus = 320) then
        fpspeakmodifier := 1.00 + (random(170) / 4000)
      else
      if (membus = 384) then
        fpspeakmodifier := 1.00 + (random(190) / 4000)
      else
      if (membus = 448) then
        fpspeakmodifier := 1.00 + (random(250) / 4000)
      else
      if (membus = 512) then
        fpspeakmodifier := 1.00 + (random(300) / 4000);

      this_frame := this_frame * fpspeakmodifier;
    end;   *)


    total_framerate := total_framerate + this_frame;

  end;
  Result := total_Framerate / numframes;
  dbg_msg(format('Result = %0.2f fps', [Result]));
end;


function GameTest2_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod, performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  cpumodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result  := 0.0;
  corefreq := thegearitem.DisplayCardData.GPUFreq;
  memfreq := thegearitem.DisplayCardData.MemoryFreq;
  shaderfreq := thegearitem.displaycarddata.ShaderFreq;
  membus  := thegearitem.DisplayCardData.BusWidth;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := thegearitem.DisplayCardData.ShaderProcessors div 5
  else
    shaders := thegearitem.DisplayCardData.ShaderProcessors;
  tmus := thegearitem.DisplayCardData.TMUs;
  rops := thegearitem.DisplayCardData.ROPs;
  gflops := GetGPUGFLOPS(thegearitem);
  debug('gpu performance: ' + IntToStr(trunc(gflops)) + ' GFLOPS');
  numframes  := 1600;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 9;
(*  speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.');
  *)

  gflopmod := 1.00 + (gflops * 0.001);
   gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
Debug(Format('GflopMod = %0.3f',[gflopmod]));
 cpumodifier := 1.0;
  if (gflops>=1000.0) and (cpumips > 100000.0) then
  cpumodifier := 1.05 else
  if (gflops>=1000.0) and (cpumips < 100000.0) then
  cpumodifier := 0.85 else
  if (gflops>=1000.0) and (cpumips < 50000.0) then
  cpumodifier := 0.75 else
  if (gflops>=2000.0) and (cpumips < 50000.0) then
  cpumodifier := 0.65;


  for I := 0 to numframes - 1 do
  begin
    this_frame := (((membus) * (shaderfreq * FACTOR_SHADERFREQ) +
      (corefreq * FACTOR_COREFREQ) + (memfreq * FACTOR_MEMFREQ)) / DIVIDE_RESULT) /
      performance_modifier;
    this_frame := this_frame * gflopmod;
    this_frame := this_frame * cpumodifier;
    performance_modifier := 9 + random(GameTest2_Random) / 1000;

    total_framerate := total_framerate + this_frame;



  end;
  Result := total_Framerate / numframes;
  debug(format('Result = %0.2f fps', [Result]));
end;

function GameTest3_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod, performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result := 0.0;
  corefreq := thegearitem.DisplayCardData.GPUFreq;
  memfreq := thegearitem.DisplayCardData.MemoryFreq;
  shaderfreq := thegearitem.displaycarddata.ShaderFreq;
  membus := thegearitem.DisplayCardData.BusWidth;
  tmus := thegearitem.DisplayCardData.TMUs;
  rops := thegearitem.DisplayCardData.ROPs;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := thegearitem.DisplayCardData.ShaderProcessors div 5
  else
    shaders := thegearitem.DisplayCardData.ShaderProcessors;
  gflops := GetGPUGFLOPS(thegearitem);
  debug('gpu performance: ' + IntToStr(trunc(gflops)) + ' GFLOPS');
  numframes  := 1600;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 9;


  gflopmod := 1.00 + (gflops * 0.001);
   gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
(* speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.'); *)


  for I := 0 to numframes - 1 do
  begin
    this_frame := (((membus) * (shaderfreq * FACTOR_SHADERFREQ) +
      (corefreq * FACTOR_COREFREQ) + (memfreq * FACTOR_MEMFREQ)) / DIVIDE_RESULT) /
      performance_modifier;
    this_frame := this_frame * gflopmod;
    performance_modifier := 8 + random(GameTest3_Random) / 1000;
   (* if (i >= speedupframestart) and (i <= speedupframeend) then
    begin
      if (membus = 128) then
        fpspeakmodifier := 1.00 + (random(50) / 1000)
      else
      if (membus = 256) then
        fpspeakmodifier := 1.00 + (random(150) / 1000)
      else

      if (membus = 320) then
        fpspeakmodifier := 1.00 + (random(170) / 1000)
      else
      if (membus = 384) then
        fpspeakmodifier := 1.00 + (random(190) / 1000)
      else
      if (membus = 448) then
        fpspeakmodifier := 1.00 + (random(250) / 1000)
      else
      if (membus = 512) then
        fpspeakmodifier := 1.00 + (random(300) / 1000);
      this_frame := this_frame * fpspeakmodifier;
    end; *)

total_framerate := total_framerate + this_frame;
  end;
  Result := total_Framerate / numframes;
  debug(format('Result = %0.2f fps', [Result]));
end;

procedure GFXTest_UpdateCPUList;
var
  t: integer;
begin

end;

function GetCPUScore(usedcpu: IXMLGeariTemType;
  var cpufps1, cpufps2, cpuaveragefactor: extended): extended;
var
  cpumips: extended;
  x: integer;
  numframes: integer;
  test1_max: integer;
  test2_max: integer;
  test1_min: integer;
  test2_min: integer;
  this_frame: extended;
  total_framerate: extended;
  cputest1fps, cputest2fps: extended;
begin
  cpumips := measurecpuspeedmips(usedcpu);

  test1_max := usedcpu.ProcessorData.CPUTest1MaxFPS;
  test2_max := usedcpu.ProcessorData.CPUTest2MaxFPS;

  test1_min := usedcpu.ProcessorData.CPUTest1MinFPS;
  test2_min := usedcpu.ProcessorData.CPUTest2MinFPS;

  // Test 1
  numframes  := 40;
  total_framerate := 0.0;
  this_frame := 0.0;
  Debug('Max CPU Test 1 framerate (HIGH): '+inttostr(Trunc((cpumips)*0.00004)));
  Debug('Max CPU Test 1 framerate (LOW): '+inttostr(Trunc((cpumips)*0.00002)));
   Debug('From geardata: '+inttostr(test2_max));
  Debug('Test 1:');
  for x := 0 to numframes - 1 do
  begin
    if x < 20 then
    begin
    this_frame := test1_min;
    this_frame := this_frame + (random(Trunc(cpumips))*0.00002)
    end else
   begin
    this_frame := test1_min;
    this_frame := this_frame + (random(Trunc(test1_max)));
    end;

    total_framerate := total_framerate + this_frame;
   Debug(Format('Frame %d: %0.0f',[x, this_frame]));
  end;
  cputest1fps := total_framerate / numframes;
  debug('average: ' + format('%0.2f fps', [cputest1fps]));

  cpufps1 := cputest1fps;
  // Test 2
  numframes := 60;
  total_framerate := 0.0;
  this_frame := 0.0;
  // These will need careful calibration, since I roughly know how my processor performs in 3dmark06
  // Frame rates vary from 1 to 5, on more beefy processors probably higher
  Debug('Test 2:');
  Debug('Max CPU Test 2 framerate (HIGH): '+inttostr(1+Trunc((cpumips)*0.00004)));
  Debug('Max CPU Test 2 framerate (LOW): '+inttostr(1+Trunc((cpumips)*0.00001)));
  Debug('from gear data: '+IntToStr(test2_max));
  for x := 0 to numframes - 1 do
  begin
    this_frame := test2_min;

    this_frame := this_frame + (random(Trunc(test2_max)));

    total_framerate := total_framerate + this_frame;
   Debug(Format('Frame %d: %0.0f',[x, this_frame]));
  end;
  cputest2fps := total_framerate / numframes;
  debug('average: ' + format('%0.2f fps', [cputest2fps]));
  cpuaveragefactor := sqrt(cputest1fps * cputest2fps) * 0.95;
  debug('cpu average factor = ' + format('%0.2fx', [cpuaveragefactor]));
  Result  := 2500 * sqrt(cputest1fps * cputest2fps);
  cpufps2 := cputest2fps;

end;


function GameTest4_FPS(cpumips: extended = 0.0; usedisplay: boolean = True): extended;
var
  i: integer;
  numframes: int64;
  this_frame, total_framerate: extended;
  gflopmod, performance_modifier: extended;
  will_speed_up: int64;
  speed_up_threshold: int64;
  tmus, rops: int64;
  membus: int64;
  gflops: extended;
  shaderfreq, corefreq: extended;
  shaders, memfreq: extended;
  fpspeakmodifier: extended;
  speedupframestart: integer;
  speedupframeend: integer;
  speedupduration: integer;
begin
  Result  := 0.0;
  corefreq := thegearitem.DisplayCardData.GPUFreq;
  memfreq := thegearitem.DisplayCardData.MemoryFreq;
  shaderfreq := thegearitem.displaycarddata.ShaderFreq;
  membus  := thegearitem.DisplayCardData.BusWidth;
  if thegearitem.Manufacturer = 'AMD' then
    shaders := thegearitem.DisplayCardData.ShaderProcessors div 5
  else
    shaders := thegearitem.DisplayCardData.ShaderProcessors;
  tmus := thegearitem.DisplayCardData.TMUs;
  rops := thegearitem.DisplayCardData.ROPs;
  gflops := GetGPUGFLOPS(thegearitem);
  debug('gpu performance: ' + IntToStr(trunc(gflops)) + ' GFLOPS');
  numframes  := 1600;
  this_frame := 0;
  total_framerate := 0;
  performance_modifier := 9;
  (*speedupframestart := random((numframes div 2));
  speedupduration := 25 + random(250);
  speedupframeend := speedupframestart + speedupduration;
  debug('speed up starts at frame ' + IntToStr(speedupframestart));
  debug('speed up ends at frame ' + IntToStr(speedupframeend));
  debug('frame rate gets boosted for ' + IntToStr(speedupduration) + ' frames.');*)


  gflopmod := 1.00 + (gflops * 0.001);
  gflopmod := gflopmod * 0.01;
  gflopmod := 1.00 + gflopmod;
  for I := 0 to numframes - 1 do
  begin
    this_frame := (((membus) * (shaderfreq * FACTOR_SHADERFREQ) +
      (corefreq * FACTOR_COREFREQ) + (memfreq * FACTOR_MEMFREQ)) / DIVIDE_RESULT) /
      performance_modifier;

    this_frame := this_frame * gflopmod;
    performance_modifier := 8 + random(GameTest4_Random) / 1000;
  (*  if (i >= speedupframestart) and (i <= speedupframeend) then
    begin
      if (membus = 128) then
        fpspeakmodifier := 1.00 + (random(50) / 2000)
      else
      if (membus = 256) then
        fpspeakmodifier := 1.00 + (random(150) / 2000)
      else

      if (membus = 320) then
        fpspeakmodifier := 1.00 + (random(170) / 2000)
      else
      if (membus = 384) then
        fpspeakmodifier := 1.00 + (random(190) / 2000)
      else
      if (membus = 448) then
        fpspeakmodifier := 1.00 + (random(250) / 2000)
      else
      if (membus = 512) then
        fpspeakmodifier := 1.00 + (random(300) / 2000);

      this_frame := this_frame * fpspeakmodifier;
    end;  *)
    total_framerate := total_framerate + this_frame;
  //   debug('running at frame ' + IntToStr(i) +
    //     format(' modifier: %0.2f, this_frame: %0.2f', [performance_modifier, this_frame]));
  end;
  Result := total_Framerate / numframes;
  debug(format('Result = %0.2f fps', [Result]));
end;

function Test_GPU_Performance(cpuname: string; gearitem: IXMLGearItemType): extended;
var
  fps_1:  extended;
  fps_2:  extended;
  fps_3:  extended;
  fps_4:  extended;
  cpuscore: extended;
  cpufps: extended;
  cpumips: Extended;
  cpumultiplier: extended;
  score:  extended;
  scoremultiply: extended;
  geartemp, cputemp: IXMLGearItemType;
  cpufps1, cpufps2, finalscore: extended;
  thesm2score, thesm3hdrscore: extended;
begin
  cputemp  := GetGearItem(cpuname);
  cpumips := MeasureCPUSpeedMIPS(cputemp);

  GetHardwareSimulationData;
  GetGPUValues(gearitem.Name);

  cpuscore := GetCPUScore(cputemp, cpufps1, cpufps2, cpumultiplier);
  geartemp := thegearitem;
  thegearitem := gearitem;
 (* fps_1  := GameTest1_FPS(false);
  fps_2  := GameTest2_FPS(false);
  fps_3  := GameTest3_FPS(false);
  fps_4  := GameTest4_FPS(false);
  scoremultiply := 22.0;
  score  := (fps_1 + fps_2 + fps_3 + fps_4 / 4) * scoremultiply;
  Result := score;        *)
  if (thegearitem.DisplayCardData.BusWidth <= 128) then
  begin
    debug('cpu multiplier = ' + floattostr(cpumultiplier));
    if cpumultiplier < 1 then
      cpumultiplier := cpumultiplier * 1.09
    else

    if (cpumultiplier > 2) and (cpumultiplier <= 3) then
      cpumultiplier := cpumultiplier / 2
    else
    if (cpumultiplier > 3) and (cpumultiplier <= 5) then
      cpumultiplier := cpumultiplier / 4
    else
    if (cpumultiplier > 5) and (cpumultiplier <= 7) then
      cpumultiplier := cpumultiplier / 6
    else
    if (cpumultiplier > 7) and (cpumultiplier <= 9) then
      cpumultiplier := cpumultiplier / 8
    else
    if cpumultiplier > 9 then
    begin
      debug('over 9 ! Divide by 40');
      cpumultiplier := cpumultiplier / 12;
    end;

    debug('re-divided cpu multiplier for low end 128-bit (or less) gpu, new multiplier: '
      + format('x%0.2f', [cpumultiplier]));
  end else

  if (thegearitem.DisplayCardData.BusWidth >= 256) then
  begin
    debug('cpu multiplier = ' + floattostr(cpumultiplier));

    if (cpumultiplier <= 1.0) then
    begin
      debug('less than 1.0, not gonna do shit');
    end else
    if (cpumultiplier > 2) and (cpumultiplier <= 3) then
    begin
      debug('number > 2 & <= 3');
      cpumultiplier := cpumultiplier / 1.5;
    end else
    if (cpumultiplier > 3) and (cpumultiplier <= 5) then
    begin
      debug('number > 3 & <= 5');
      cpumultiplier := cpumultiplier / 2.5;
    end else
    if (cpumultiplier > 5) and (cpumultiplier <= 7) then
    begin
      debug('number > 5 & <= 7');
      cpumultiplier := cpumultiplier / 3.5;
    end else
    if (cpumultiplier > 7) and (cpumultiplier <= 9) then
    begin
      debug('number > 7 & <= 9');
      cpumultiplier := cpumultiplier / 8;
    end else
    if cpumultiplier > 9 then
    begin
      debug('over 9 ! Divide by 40');
      cpumultiplier := cpumultiplier / 12;
    end;

    debug('re-divided cpu multiplier for mid end 256-bit gpu, new multiplier: ' +
      format('x%0.2f', [cpumultiplier]));
  end else


  if (thegearitem.DisplayCardData.BusWidth >= 512) then
  begin
    debug('cpu multiplier = ' + floattostr(cpumultiplier));
    if cpumultiplier < 1 then
      cpumultiplier := cpumultiplier * 1.15
    else

    if (cpumultiplier > 2) and (cpumultiplier <= 3) then
      cpumultiplier := cpumultiplier * 0.65
    else
    if (cpumultiplier > 3) and (cpumultiplier <= 5) then
      cpumultiplier := cpumultiplier * 0.65
    else
    if (cpumultiplier > 5) and (cpumultiplier <= 7) then
      cpumultiplier := cpumultiplier * 0.45
    else
    if (cpumultiplier > 7) and (cpumultiplier <= 9) then
      cpumultiplier := cpumultiplier * 0.18
    else
    if cpumultiplier > 9 then
    begin
      debug('over 9 ! Divide by 40');
      cpumultiplier := cpumultiplier / 10;
    end;

    debug('re-divided cpu multiplier for high end 512-bit gpu, new multiplier: ' +
      format('x%0.2f', [cpumultiplier]));
  end;


  fps_1 := GameTest1_FPS(cpumips, false);
 // fps_1 := fps_1 * cpumultiplier;
  fps_2 := GameTest2_FPS(cpumips, false);
//  fps_2 := fps_2 * cpumultiplier;
  thesm2score := 60 * (fps_1 + fps_2);



  fps_3 := GameTest3_FPS(cpumips, false);
//  fps_3 := fps_3 * cpumultiplier;

  fps_4 := GameTest4_FPS(cpumips, false);
//  fps_4 := fps_4 * cpumultiplier;

  thesm3hdrscore := 50 * (fps_3 + fps_4);

  if (thesm2score > 0) and (thesm3hdrscore > 0) then

    finalscore := 2.5 * 1.0 / ((1.7 / (0.5 * (thesm2score + thesm3hdrscore)) +
      0.3 / cpuscore) / 2)
  else
    finalscore := 0.0;
  Result := finalscore;
  thegearitem := geartemp;
end;

procedure TForm27.spSkinXFormButton1Click(Sender: TObject);
begin
  modalresult := mrOk;
end;

procedure Run_FireStrike_Visual (gpu: IXMLGearItemType; cpu: IXMLGearItemType; var cpuscore: integer; var gpuscore: integer; var combinedscore: integer; var totalscore: integer);
var cpumips: extended;
var gt1fps, gt2fps, cpufps, combinedfps: extended;
begin
 GetFireStrikeValues(gpu.name);
GetFireStrikeCPUValues(cpu.Name);
 cpumips := MeasureCPUSpeedMIPS(cpu);
  gt1fps := BenchmarkFPS(gpu, 'Running Fire Strike graphics test 1', 3000, cpumips, true, 8, FSGT1);
  gt2fps := BenchmarkFPS(gpu, 'Running Fire Strike graphics test 2', 2000, cpumips, true, 8, FSGT2);
gpuscore := Trunc(230 * 2 / (1/gt1fps + 1/gt2fps));
  // dedicated function to simulate cpu speed in physics test
  // for now just random shit
  cpufps := BenchmarkFPS_CPU(gpu, 'Running Fire Strike physics test', 150, cpumips, true, 8, FSPhysics);
cpuscore := Trunc(315 * cpufps);
  combinedfps := BenchmarkFPS(gpu, 'Running Fire Strike combined test', 500, cpumips, true, 8, FSCombined);
combinedscore := Trunc(215 * combinedfps);
totalscore := Trunc(1 / (0.75 / gpuscore+ 0.15 / cpuscore + 0.10/combinedscore));
end;

procedure Run_FireStrike (gpu: IXMLGearItemType; cpu: IXMLGearItemType; var cpuscore: integer; var gpuscore: integer; var combinedscore: integer; var totalscore: integer);
var cpumips: extended;
var gt1fps, gt2fps, cpufps, combinedfps: extended;
begin
 GetFireStrikeValues(gpu.name);
GetFireStrikeCPUValues(cpu.Name);
 cpumips := MeasureCPUSpeedMIPS(cpu);
  gt1fps := BenchmarkFPS(gpu, 'Running Fire Strike graphics test 1', 3000, cpumips, false, 8, FSGT1);
  gt2fps := BenchmarkFPS(gpu, 'Running Fire Strike graphics test 2', 2000, cpumips, false, 8, FSGT2);
  // dedicated function to simulate cpu speed in physics test
  // for now just random shit
  cpufps := BenchmarkFPS_CPU(gpu, 'Running Fire Strike physics test', 150, cpumips, false, 8, FSPhysics);
  combinedfps := BenchmarkFPS(gpu, 'Running Fire Strike combined test', 500, cpumips, false, 8, FSCombined);
gpuscore := Trunc(230 * 2 / (1/gt1fps + 1/gt2fps));
cpuscore := Trunc(315 * cpufps);
combinedscore := Trunc(215 * combinedfps);
totalscore := Trunc(1 / (0.75 / gpuscore+ 0.15 / cpuscore + 0.10/combinedscore));
Debug('-----------------');
Debug('Fire strike score: '+inttostr(totalscore));
Debug('-----------------');
Debug('Graphics ==> '+inttostr(gpuscore)+format(', Test 1=%0.2f fps, Test 2=%0.2f fps',[gt1fps, gt2fps]));
Debug('Physics ==> '+inttostr(cpuscore)+format(', fps = %0.2f fps',[cpufps]));
Debug('Combined ==> '+inttostr(combinedscore)+format(', fps = %0.2f fps',[combinedfps]));
Debug('-----------------');
end;

procedure TForm27.spSkinButton1Click(Sender: TObject);
var
  fps_1:  extended;
  fps_2:  extended;
  fps_3:  extended;
  fps_4:  extended;
  cpuscore: extended;
  cpumips: extended;
  cpufps: extended;
  cpumultiplier: extended;
  score:  extended;
  scoremultiply: extended;
  cputemp: IXMLGearItemType;
  cpufps1, cpufps2, finalscore: extended;
  fs_cpu, fs_gpu, fs_total, fs_combined: integer;
  thesm2score, thesm3hdrscore: extended;
begin
  // Update data from INI each time so tweaking these values is easier.
end;

end.
