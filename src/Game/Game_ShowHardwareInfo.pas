unit Game_ShowHardwareInfo;

interface

uses
 System.DateUtils, Engine_Filesystemfunctions, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  FolderViewer, GameEngineConfig, GameSTructures, Vcl.Dialogs, HardwareEquipment,
  Vcl.StdCtrls, SkinCtrls, Vcl.ImgList, SkinBoxCtrls,
  Vcl.ExtCtrls, JvGIF;

const
  WM_MYMEMO_ENTER = WM_USER + 500;

type
  THardwareViewer = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinLabel1: TspSkinLabel;
    spSkinStdLabel2: TspSkinStdLabel;
    spSkinLabel2: TspSkinLabel;
    spSkinButton1: TspSkinButton;
    spSkinStdLabel3: TspSkinStdLabel;
    spSkinMemo1:  TspSkinMemo;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinStdLabel4: TspSkinStdLabel;
    synthesismethod: TspSkinLabel;
    spSkinStdLabel5: TspSkinStdLabel;
    polyphony:    TspSkinLabel;
    spSkinCheckGroup1: TspSkinCheckGroup;
    spSkinStdLabel6: TspSkinStdLabel;
    category:     TspSkinLabel;
    spSkinStdLabel7: TspSkinStdLabel;
    produced:     TspSkinLabel;
    subcategory:  TspSkinLabel;
    spSkinStdLabel8: TspSkinStdLabel;
    gearimage:    TImage;
    spSkinStdLabel9: TspSkinStdLabel;
    osclist:      TspSkinListBox;
    spSkinStdLabel10: TspSkinStdLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    filterlist:   TspSkinListBox;
    spSkinBevel1: TspSkinBevel;
    suitablegenres: TspSkinListBox;
    spSkinStdLabel12: TspSkinStdLabel;
    multitimbral: TspSkinLabel;
    romsize:      TspSkinLabel;
    spSkinStdLabel13: TspSkinStdLabel;
    spSkinStdLabel14: TspSkinStdLabel;
    aftertouch:   TspSkinLabel;
    spSkinStdLabel15: TspSkinStdLabel;
    velosens:     TspSkinLabel;
    lfocount:     TspSkinStdLabel;
    lfos:         TspSkinLabel;
    subosc:       TspSkinLabel;
    spSkinStdLabel16: TspSkinStdLabel;
    presetbanks:  TspSkinStdLabel;
    presetmem:    TspSkinLabel;
    Keyboardtype: TspSkinStdLabel;
    keybinfo:     TspSkinLabel;
    procedure spSkinButton1Click(Sender: TObject);
    procedure spSkinMemo1Enter(Sender: TObject);
    procedure spSkinMemo1Exit(Sender: TObject);
    procedure spSkinMemo1Change(Sender: TObject);
  private
    { Private declarations }
  public
    procedure WMMYMEMOENTER(var Message: TMessage);
      message WM_MYMEMO_ENTER;
    { Public declarations }
  end;

var
  HardwareViewer: THardwareViewer;

procedure ShowHardwareInfo(thedata: IXMLGearItemType);

implementation

uses mainform;

(*


  const
    WM_MYMEMO_ENTER = WM_USER + 500;

  type
    TForm1 = class(TForm)
      Memo1: TMemo;
      procedure Memo1Enter(Sender: TObject) ;
      procedure Memo1Exit(Sender: TObject) ;
      procedure Memo1Change(Sender: TObject) ;
    private
    public
      procedure WMMYMEMOENTER(var Message: TMessage) ;
                message WM_MYMEMO_ENTER;
    end;

var Form1: TForm1;

implementation
{$R *.DFM}

procedure TForm1.WMMYMEMOENTER(var Message: TMessage) ;
begin
   CreateCaret(Memo1.Handle,0,0,0) ;
end;

procedure TForm1.Memo1Enter(Sender: TObject) ;
begin
   PostMessage(Handle, WM_MYMEMO_ENTER, 0, 0) ;
end;

procedure TForm1.Memo1Exit(Sender: TObject) ;
begin
   CreateCaret(Memo1.handle,1,1,1) ;
end;

procedure TForm1.MemoChange(Sender: TObject) ;
begin
   CreateCaret(Memo1.handle,0,0,0) ;
end;

*)



{$R *.dfm}


procedure SetFeatureOnOff(val: boolean; ind: integer);
begin
  hardwareviewer.spSkinCheckGroup1.ItemChecked[ind] := val;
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

procedure ShowHardwareInfo(thedata: IXMLGearItemType);
var
  u: integer;
  price: extended;
  temp: TStrings;
begin

  hardwareviewer.spSkinLabel1.Caption := thedata.Manufacturer + ' ' + thedata.Name;
  price := thedata.Price.BasicPrice;
  hardwareviewer.spSkinLabel2.Caption := format('%0.2m', [price]);
  hardwareviewer.spSkinMemo1.Text := thedata.Description;
  hardwareviewer.spSkinMemo1.Text :=
    STringreplace(hardwareviewer.spSkinMemo1.Text, #10, #13#10, [rfReplaceAll]);
  hardwareviewer.polyphony.Caption := IntToStr(thedata.SynthData.Polyphony);
  hardwareviewer.synthesismethod.Caption := thedata.SynthesisType;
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
      hardwareviewer.gearimage.picture);
  end else
    LoadImageFromVFS('GFX\ProductImages\no_image.png',
      hardwareviewer.gearimage.picture);
  temp := TStringList.Create;
  temp.commatext := thedata.SynthData.SuitableGenres;

  if temp.Count = genredata.Count then
    HardwareViewer.suitablegenres.items.Text := 'All genres'
  else
    hardwareviewer.suitablegenres.Items.Assign(temp);


  hardwareviewer.category.Caption :=
    thedata.Categorization.MainCategory;
  hardwareviewer.subcategory.Caption :=
    thedata.Categorization.SubCategory;
  if thedata.ManufacturingStart = thedata.ManufacturingEnd then
    hardwareviewer.produced.Caption := IntToStr(thedata.ManufacturingStart)
  else
  begin
    if thedata.ManufacturingEnd >  yearof(game_date) then
      hardwareviewer.produced.Caption :=
        IntToStr(thedata.ManufacturingStart) + '-present'
    else
      hardwareviewer.produced.Caption :=
        IntToStr(thedata.ManufacturingStart) + '-' +
        IntToStr(thedata.ManufacturingEnd);
  end;

  hardwareviewer.osclist.Clear;

  for U := 0 to thedata.SynthData.Oscillators.Count - 1 do
  begin
    HardwareViewer.osclist.items.add(thedata.SynthData.Oscillators.Osc[u].Text +
      ' (' + IntToStr(thedata.SynthData.Oscillators.Osc[u].Count) +
      ' ' + thedata.SynthData.Oscillators.Osc[u].Type_ + ')');
  end;

  if thedata.EquipmentFlags.HasKeyboard = True then
    hardwareviewer.keybinfo.Caption :=
      thedata.synthdata.keyboard.Text + ' keys, ' + thedata.SynthData.Keyboard.Weighted
  else
    hardwareviewer.keybinfo.Caption := 'None';

  if thedata.synthdata.MultiTimbral > 1 then
    hardwareviewer.multitimbral.Caption :=
      IntToStr(thedata.synthdata.MultiTimbral) + ' parts'
  else
    hardwareviewer.multitimbral.Caption :=
      IntToStr(thedata.synthdata.MultiTimbral) + ' part';

  hardwareviewer.presetmem.Caption := GetRomString(thedata);
  hardwareviewer.aftertouch.Caption := YesNo(thedata.SynthData.aftertouch);
  hardwareviewer.velosens.Caption := YesNo(thedata.SynthData.VelocitySensitive);
  if thedata.SynthData.HasSamples = True then
    hardwareviewer.romsize.Caption :=
      FmtFileSize(thedata.synthdata.SampleROMSize * 1000)
  else
    hardwareviewer.romsize.Caption := 'None';
  if thedata.SynthData.SubOscillators > 0 then
    hardwareviewer.subosc.Caption := IntToStr(thedata.SynthData.SubOscillators)
  else
    hardwareviewer.subosc.Caption := 'None';

  if thedata.SynthData.lfocount > 0 then
    hardwareviewer.lfos.Caption := IntToStr(thedata.SynthData.LFOCount)
  else
    hardwareviewer.lfos.Caption := 'None';

  hardwareviewer.filterlist.Clear;

  for U := 0 to thedata.SynthData.Filters.Count - 1 do
  begin
    hardwareviewer.filterlist.Items.add(
      IntToStr(thedata.SynthData.Filters.Filter[u].Db) + 'db ' +
      thedata.synthdata.Filters.filter[u].Type_);
  end;

end;

procedure THardwareViewer.WMMYMEMOENTER(var Message: TMessage);
begin
  CreateCaret(spskinmemo1.Handle, 0, 0, 0);
end;

procedure THardwareViewer.spSkinButton1Click(Sender: TObject);
begin
  modalresult := mrOk;
end;

procedure THardwareViewer.spSkinMemo1Enter(Sender: TObject);
begin
  PostMessage(Handle, WM_MYMEMO_ENTER, 0, 0);

end;

procedure THardwareViewer.spSkinMemo1Exit(Sender: TObject);
begin
  CreateCaret(spskinmemo1.handle, 1, 1, 1);

end;

procedure THardwareViewer.spSkinMemo1Change(Sender: TObject);
begin
  CreateCaret(spskinmemo1.handle, 0, 0, 0);
end;

end.
