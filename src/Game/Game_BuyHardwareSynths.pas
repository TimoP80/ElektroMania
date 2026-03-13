unit Game_BuyHardwareSynths;

interface

uses
  GameStructures, System.DateUtils, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  FolderViewer, GameEngineConfig, Engine_FileSystemFunctions,
  HardwareEquipment, Vcl.Dialogs, Game_ShowHardwareInfo,
  SkinBoxCtrls, SkinCtrls,
  Vcl.StdCtrls, Vcl.ExtCtrls, SkinExCtrls;

type
  TBuyNewGear = class(THardwareViewer)
    spSkinStdLabel17: TspSkinStdLabel;
    AvailGearList:    TspSkinListBox;
    spSkinButton2:    TspSkinButton;
    spSkinStdLabel18: TspSkinStdLabel;
    GearToPurchase:   TspSkinListBox;
    spSkinStdLabel19: TspSkinStdLabel;
    geartotalcost: TspSkinLabel;
    addbutton: TspSkinButton;
    removebutton: TspSkinButton;
    notenoughmoney: TspSkinShadowLabel;
    procedure AvailGearListListBoxClick(Sender: TObject);
    procedure GearToPurchaseListBoxClick(Sender: TObject);
    procedure addbuttonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure removebuttonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BuyNewGear: TBuyNewGear;
  selectedhw: IXMLGearItemType;
  synthcart: TStrings;
  totalcost: int64;

  procedure UpdateHWItems;
procedure UpdateSynthCart;
implementation

uses game_gamescreenmain, mainform;

{$R *.dfm}

procedure UpdateSynthCart;
begin
 BuyNewGear.GearToPurchase.Items.Assign(synthcart);
end;

procedure ResolveSynthCart;
var i: integer;
item: IXMLGearItemType;
begin
 totalcost:=0;
 for i:=0 to synthcart.Count-1 do
 begin
   item:=LocateGearItem(synthcart[i]);
   if item<>nil then
   begin
   totalcost := totalcost + item.Price.BasicPrice;
   end;
 end;
buynewgear.geartotalcost.Caption := inttostr( totalcost) + ' �';
end;


procedure UpdateHWItems;
var
  t: integer;
begin
  BuyNewGear.AvailGearList.Clear;

  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.Synth = True) and
      (thehardwareequipment.GearItem[t].ManufacturingStart <= yearof(game_date)) then
    begin
      BuyNewGear.AvailGearList.Items.add(thehardwareequipment.GearItem[t].Manufacturer +
        ' ' + thehardwareequipment.GearItem[t].Name);
    end;

  end;

end;

procedure SetFeatureOnOff(val: boolean; ind: integer);
begin
  BuyNewGear.spSkinCheckGroup1.ItemChecked[ind] := val;
end;

function GetRomString(gear: IXMLGearItemType): string;
var
  t: integer;
var
  total: integer;
begin
  total  := 0;
  Result := '';
  if gear.synthdata.presetmemory.Count = 0 then
  begin
    Result := 'No preset banks present.';
    exit;
  end;

  for t := 0 to gear.SynthData.PresetMemory.Count - 1 do
  begin
    total := total + StrToInt(gear.synthdata.PresetMemory.ProgramBank[t].Text);
  end;
  Result := IntToStr(total) + ' total, ';
  for t := 0 to gear.SynthData.PresetMemory.Count - 1 do
  begin
    Result := Result + gear.synthdata.PresetMemory.ProgramBank[t].Text +
      ' ' + gear.synthdata.PresetMemory.ProgramBank[t].Type_;
    if t < gear.SynthData.PresetMemory.Count - 1 then
      Result := Result + '/';
  end;

end;

function yesNo(b: boolean): string;
begin
  Result := 'N/A';
  if b = True then
    Result := 'Yes'
  else
  if b = False then
    Result := 'No';
end;


procedure BuyScreenShowHardwareInfo(thedata: IXMLGearItemType);
var
  u: integer;
  price: extended;
  temp: TStrings;
begin

  BuyNewGear.spSkinLabel1.Caption := thedata.Manufacturer + ' ' + thedata.Name;
  price := thedata.Price.BasicPrice;
  BuyNewGear.spSkinLabel2.Caption := format('%0.2m', [price]);
  BuyNewGear.spSkinMemo1.Text := thedata.Description;
  BuyNewGear.spSkinMemo1.Text :=
    STringreplace(BuyNewGear.spSkinMemo1.Text, #10, #13#10, [rfReplaceAll]);
  BuyNewGear.polyphony.Caption := IntToStr(thedata.SynthData.Polyphony);
  BuyNewGear.synthesismethod.Caption := thedata.SynthesisType;
   (*
0 Sequencer
1 Synth worktstation
2 Sampler
3 USB Soundcard
4 Built-in hard drive
5 Drum machine
6 Built-in mixer
7 Built-in CPU
8 Keyboard
   *)
  setfeatureonoff(thedata.EquipmentFlags.Sequencer, 0);
  setfeatureonoff(thedata.EquipmentFlags.Workstation, 1);
  setfeatureonoff(thedata.EquipmentFlags.Sampler, 2);
  setfeatureonoff(thedata.EquipmentFlags.USBSoundCard, 3);
  setfeatureonoff(thedata.EquipmentFlags.HardDrive, 4);
  setfeatureonoff(thedata.EquipmentFlags.DrumMachine, 5);
  setfeatureonoff(thedata.EquipmentFlags.Mixer, 6);
  setfeatureonoff(thedata.EquipmentFlags.Processor, 7);
  setfeatureonoff(thedata.EquipmentFlags.HasKeyboard, 8);
  setfeatureonoff(thedata.EquipmentFlags.Microphone, 9);


  if thedata.ProductImage <> '' then
  begin
    LoadImageFromVFS('GFX\ProductImages\' + thedata.ProductImage,
      BuyNewGear.gearimage.picture);
  end else
    LoadImageFromVFS('GFX\ProductImages\no_image.png',
      BuyNewGear.gearimage.picture);
  temp := TStringList.Create;
  temp.commatext := thedata.SynthData.SuitableGenres;

  if temp.Count = genredata.Count then
    BuyNewGear.suitablegenres.items.Text := 'All genres'
  else
    BuyNewGear.suitablegenres.Items.Assign(temp);


  BuyNewGear.category.Caption :=
    thedata.Categorization.MainCategory;
  BuyNewGear.subcategory.Caption :=
    thedata.Categorization.SubCategory;
  if thedata.ManufacturingStart = thedata.ManufacturingEnd then
    BuyNewGear.produced.Caption := IntToStr(thedata.ManufacturingStart)
  else
  begin
    if thedata.ManufacturingEnd > yearof(game_date) then
      BuyNewGear.produced.Caption :=
        IntToStr(thedata.ManufacturingStart) + '-present'
    else
      BuyNewGear.produced.Caption :=
        IntToStr(thedata.ManufacturingStart) + '-' +
        IntToStr(thedata.ManufacturingEnd);
  end;

  BuyNewGear.osclist.Clear;

  for U := 0 to thedata.SynthData.Oscillators.Count - 1 do
  begin
    BuyNewGear.osclist.items.add(thedata.SynthData.Oscillators.Osc[u].Text +
      ' (' + IntToStr(thedata.SynthData.Oscillators.Osc[u].Count) +
      ' ' + thedata.SynthData.Oscillators.Osc[u].Type_ + ')');
  end;

  if thedata.EquipmentFlags.HasKeyboard = True then
    BuyNewGear.keybinfo.Caption :=
      thedata.synthdata.keyboard.Text + ' keys, ' + thedata.SynthData.Keyboard.Weighted
  else
    BuyNewGear.keybinfo.Caption := 'None';

  if thedata.synthdata.MultiTimbral > 1 then
    BuyNewGear.multitimbral.Caption :=
      IntToStr(thedata.synthdata.MultiTimbral) + ' parts'
  else
    BuyNewGear.multitimbral.Caption :=
      IntToStr(thedata.synthdata.MultiTimbral) + ' part';

  BuyNewGear.presetmem.Caption := GetRomString(thedata);
  BuyNewGear.aftertouch.Caption := YesNo(thedata.SynthData.aftertouch);
  BuyNewGear.velosens.Caption := YesNo(thedata.SynthData.VelocitySensitive);
  if thedata.SynthData.HasSamples = True then
    BuyNewGear.romsize.Caption :=
      FmtFileSize(thedata.synthdata.SampleROMSize * 1000)
  else
    BuyNewGear.romsize.Caption := 'None';
  if thedata.SynthData.SubOscillators > 0 then
    BuyNewGear.subosc.Caption := IntToStr(thedata.SynthData.SubOscillators)
  else
    BuyNewGear.subosc.Caption := 'None';

  if thedata.SynthData.lfocount > 0 then
    BuyNewGear.lfos.Caption := IntToStr(thedata.SynthData.LFOCount)
  else
    BuyNewGear.lfos.Caption := 'None';

  BuyNewGear.filterlist.Clear;

  for U := 0 to thedata.SynthData.Filters.Count - 1 do
  begin
    BuyNewGear.filterlist.Items.add(
      IntToStr(thedata.SynthData.Filters.Filter[u].Db) + 'db ' +
      thedata.synthdata.Filters.filter[u].Type_);
  end;

end;




procedure TBuyNewGear.AvailGearListListBoxClick(Sender: TObject);
begin
selectedhw := LocateGearItem(availgearlist.items[availgearlist.itemindex]);
if selectedhw<>nil then
BuyScreenShowHardwareInfo(selectedhw);

if playerband.Cash<selectedhw.Price.BasicPrice then
addbutton.Enabled:=false else
addbutton.enabled:=true;
end;

procedure TBuyNewGear.GearToPurchaseListBoxClick(Sender: TObject);
begin

if GearToPurchase.ItemIndex<>-1 then
removebutton.Enabled:=true else
removebutton.enabled:=false;

end;

procedure TBuyNewGear.addbuttonClick(Sender: TObject);
begin
synthcart.Add(AvailGearList.Items[Availgearlist.itemindex]);
UpdateSynthCart;
ResolveSynthCart;
end;

procedure TBuyNewGear.FormCreate(Sender: TObject);
begin

synthcart := TSTringlist.create;

end;

procedure TBuyNewGear.removebuttonClick(Sender: TObject);
begin
  inherited;
synthcart.Delete(GearToPurchase.itemindex);
UpdateSynthCart;
ResolveSynthCart;
end;

end.
