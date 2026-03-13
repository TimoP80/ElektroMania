unit Game_CharBio_Gear;

interface

uses
  engine_filesystemfunctions, Winapi.Windows, GameStructures, artistpool_predefined,
  engine_gameworldsimulator, hardwareequipment,
  GameEngineConfig, samplelibraries, softwareequipment,
  Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, SkinCtrls, Vcl.StdCtrls, SkinBoxCtrls, Vcl.ImgList,
  spMessages, SkinExCtrls, Vcl.Mask, System.ImageList, Vcl.ExtCtrls;

type
  TForm25 = class(TForm)
    spSkinStdLabel1: TspSkinStdLabel;
    spSkinMemo1:   TspSkinMemo;
    spSkinButton1: TspSkinButton;
    spSkinButton2: TspSkinButton;
    Name:          TspSkinLabel;
    age:           TspSkinLabel;
    bandname:      TspSkinLabel;
    location:      TspSkinLabel;
    spSkinGroupBox1: TspSkinGroupBox;
    spSkinStdLabel2: TspSkinStdLabel;
    computerlist:  TspSkinComboBoxEx;
    spSkinStdLabel3: TspSkinStdLabel;
    sequencerlist: TspSkinComboBoxEx;
    spSkinStdLabel4: TspSkinStdLabel;
    selectedhardware: TspSkinListBox;
    hwlist:        TspSkinComboBoxEx;
    spSkinStdLabel5: TspSkinStdLabel;
    spSkinButton3: TspSkinButton;
    spSkinButton4: TspSkinButton;
    spSkinLabel1:  TspSkinLabel;
    spSkinLabel2:  TspSkinLabel;
    spSkinLabel3:  TspSkinLabel;
    spSkinLabel4:  TspSkinLabel;
    spSkinStdLabel6: TspSkinStdLabel;
    selectedsoundlibs: TspSkinListBox;
    spSkinStdLabel7: TspSkinStdLabel;
    soundliblist:  TspSkinComboBoxEx;
    spSkinButton5: TspSkinButton;
    spSkinButton6: TspSkinButton;
    thehelptext:   TspSkinTextLabel;
    spSkinStdLabel8: TspSkinStdLabel;
    cashleft:      TspSkinLabel;
    spSkinStdLabel9: TspSkinStdLabel;
    computercost:  TspSkinLabel;
    spSkinStdLabel10: TspSkinStdLabel;
    sequencercost: TspSkinLabel;
    hwsynthcost:   TspSkinLabel;
    spSkinStdLabel11: TspSkinStdLabel;
    spSkinStdLabel12: TspSkinStdLabel;
    slibcost:      TspSkinLabel;
    spSkinStdLabel13: TspSkinStdLabel;
    grandtotal:    TspSkinLabel;
    spSkinStdLabel14: TspSkinStdLabel;
    selhwcost:     TspSkinLabel;
    sellibcost:    TspSkinLabel;
    spSkinStdLabel15: TspSkinStdLabel;
    spSkinXFormButton1: TspSkinXFormButton;
    spSkinXFormButton2: TspSkinXFormButton;
    spSkinButton7: TspSkinButton;
    spSkinLabel5:  TspSkinLabel;
    birthyear:     TspSkinLabel;
    spSkinLabel6:  TspSkinLabel;
    gender:        TspSkinLabel;
    ImageList1:    TImageList;
    spSkinMessage1: TspSkinMessage;
    spSkinLabel7:  TspSkinLabel;
    thegenre:      TspSkinLabel;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinButton8: TspSkinButton;
    spSkinGroupBox2: TspSkinGroupBox;
    npcartistminimalbudget: TspSkinCheckRadioBox;
    spSkinStdLabel16: TspSkinStdLabel;
    spSkinDateEdit1: TspSkinDateEdit;
    spSkinButton9: TspSkinButton;
    spSkinButton10: TspSkinButton;
    spSkinStdLabel17: TspSkinStdLabel;
    spSkinStdLabel18: TspSkinStdLabel;
    spSkinStdLabel19: TspSkinStdLabel;
    spSkinStdLabel20: TspSkinStdLabel;
    selectedmiscgear: TspSkinListBox;
    miscgear:      TspSkinComboBoxEx;
    spSkinButton11: TspSkinButton;
    spSkinButton12: TspSkinButton;
    miscHWCost:    TspSkinLabel;
    selmisccost: TspSkinLabel;
    spSkinXFormButton3: TspSkinXFormButton;
    btn1: TspSkinButton;
    btn2: TspSkinButton;
    procedure spSkinButton1Click(Sender: TObject);
    procedure spSkinButton2Click(Sender: TObject);
    procedure computerlistMouseEnter(Sender: TObject);
    procedure computerlistMouseLeave(Sender: TObject);
    procedure sequencerlistMouseEnter(Sender: TObject);
    procedure sequencerlistMouseLeave(Sender: TObject);
    procedure selectedhardwareMouseEnter(Sender: TObject);
    procedure spSkinMemo1MouseLeave(Sender: TObject);
    procedure selectedhardwareMouseLeave(Sender: TObject);
    procedure selectedsoundlibsMouseEnter(Sender: TObject);
    procedure soundliblistMouseEnter(Sender: TObject);
    procedure spSkinGroupBox1MouseEnter(Sender: TObject);
    procedure hwlistMouseEnter(Sender: TObject);
    procedure spSkinMemo1MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure computerlistClick(Sender: TObject);
    procedure sequencerlistClick(Sender: TObject);
    procedure spSkinButton3Click(Sender: TObject);
    procedure spSkinButton4Click(Sender: TObject);
    procedure hwlistClick(Sender: TObject);
    procedure soundliblistClick(Sender: TObject);
    procedure spSkinButton5Click(Sender: TObject);
    procedure spSkinXFormButton2Click(Sender: TObject);
    procedure spSkinButton7MouseLeave(Sender: TObject);
    procedure spSkinButton7MouseEnter(Sender: TObject);
    procedure spSkinButton8Click(Sender: TObject);
    procedure npcartistminimalbudgetClick(Sender: TObject);
    procedure spSkinDateEdit1DateChange(Sender: TObject);
    procedure spSkinButton6Click(Sender: TObject);
    procedure miscgearClick(Sender: TObject);
    procedure spSkinButton11Click(Sender: TObject);
    procedure spSkinButton12Click(Sender: TObject);
procedure AddGear;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form25:     TForm25;
  helptextid: string;
  totalcost:  int64;
  characterloaded: boolean;
  startcash:  int64;
  cash_left:  int64;
  compprice, mischwtotal, seqprice, hwtotal, slibtotal: int64;

procedure Game_EQDB_ListSynths;
procedure Game_EQDB_ListSequencers;
procedure Game_EQDB_ListComputers;
procedure Game_EQDB_ListSampleLibs;
procedure Game_EQDB_ListMiscGear;
procedure UpdateCost;

implementation

uses MainForm, folderviewer, Game_ShowHardwareInfo, Game_MSGDialog,
  Game_WaitScreen, Game_ImageSelector;

procedure SetHelpText(id: string);
begin
  form25.thehelptext.Lines.Text := GetStaticTextString(gamehelptext, id);
end;

procedure ClearHelpText;
begin
  form25.thehelptext.Lines.Text := '';
end;


procedure Game_EQDB_ListSampleLibs;
var
  theitem: TspComboExItem;
  t: integer;
begin
  form25.soundliblist.ItemsEx.Clear;

  for t := 0 to samplelibs.Count - 1 do
  begin
    if (samplelibs.SLibraryItem[t].ReleaseYear <= Startyear) then
    begin
      theitem := form25.soundliblist.ItemsEx.Add;
      theitem.Caption := samplelibs.SLibraryItem[t].Manufacturer +
        ' ' + samplelibs.SLibraryItem[t].Name;
    end;

  end;
  form25.soundliblist.Sorted := True;
end;

procedure Game_EQDB_ListSequencers;
var
  theitem: TspComboExItem;
  t: integer;
begin
  Form25.sequencerlist.ItemsEx.Clear;

  for t := 0 to thesoftware.Count - 1 do
  begin
    if (thesoftware.SoftwareItem[t].SoftwareFlags.Sequencer = True) and
      (thesoftware.SoftwareItem[t].ReleaseYear <= startyear) then
    begin
      theitem := form25.sequencerlist.ItemsEx.Add;
      theitem.Caption := thesoftware.softwareItem[t].Manufacturer +
        ' ' + thesoftware.softwareItem[t].Name;
    end;
  end;
  Form25.sequencerlist.Sorted := True;
end;

procedure Game_EQDB_ListSynths;
var
  theitem: TspComboExItem;
  t: integer;
begin
  form25.hwlist.ItemsEx.Clear;

  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if ((thehardwareequipment.GearItem[t].EquipmentFlags.Synth = True) or
      (thehardwareequipment.GearItem[t].EquipmentFlags.Effect = True) or
      (thehardwareequipment.GearItem[t].EquipmentFlags.DrumMachine = True) or
      (thehardwareequipment.GearItem[t].EquipmentFlags.Sampler = True)) and
      (thehardwareequipment.GearItem[t].ManufacturingStart <= startyear) then

    begin
      theitem := form25.hwlist.ItemsEx.Add;
      theitem.ImageIndex := 0;
      theitem.Caption := thehardwareequipment.GearItem[t].Manufacturer +
        ' ' + thehardwareequipment.GearItem[t].Name;
    end else
    begin
      if (thehardwareequipment.GearItem[t].ManufacturingStart > startyear) then
      begin
        debug('Hidden: '+thehardwareequipment.GearItem[t].Manufacturer+' '+thehardwareequipment.GearItem[t].Name);
        // DEBUG MESSAGE ONLY
        // MessageDlg(format('The item %s was hidden because it is not available yet as of the Game startyear %d',[thehardwareequipment.GearItem[t].Manufacturer+' '+thehardwareequipment.GearItem[t].Name, startyear]), mtInformation, [mbOK], 0);
      end;

    end;

  end;
  form25.hwlist.Sorted := True;
  //  form25.hwlist.Sorted := True;
end;


procedure Game_EQDB_ListMiscGear;
var
  theitem: TspComboExItem;
  t: integer;
begin
  Form25.miscgear.ItemsEx.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.Computer = False) and
      (thehardwareequipment.GearItem[t].EquipmentFlags.Synth = False) and
      (thehardwareequipment.GearItem[t].ManufacturingStart <= startyear) then
    begin
      theitem := form25.miscgear.ItemsEx.Add;
      theitem.Caption := thehardwareequipment.GearItem[t].Manufacturer +
        ' ' + thehardwareequipment.GearItem[t].Name;
    end;
  end;
  Form25.miscgear.Sorted := True;

end;

procedure Game_EQDB_ListComputers;
var
  theitem: TspComboExItem;
  t: integer;
begin
  Form25.computerlist.ItemsEx.Clear;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.Computer = True) and
      (thehardwareequipment.GearItem[t].ManufacturingStart <= startyear) then
    begin
      theitem := form25.computerlist.ItemsEx.Add;
      theitem.Caption := thehardwareequipment.GearItem[t].Manufacturer +
        ' ' + thehardwareequipment.GearItem[t].Name;
    end;
  end;

end;

{$R *.dfm}
function LocateGearItem(gear: string): IXMLGearItemType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].Manufacturer + ' ' +
      thehardwareequipment.GearItem[t].Name = gear then
    begin
      Result := thehardwareequipment.GearItem[t];
      exit;
    end;
  end;
end;

procedure TForm25.AddGear;
var hw: IXMLHWItemType;
sw: IXMLSWItemType;
t: integer;
comp: IXMLGearItemType;
slib: IXMLLibItemType;
begin


  if computerlist.itemindex<>-1 then
  begin
 // hw := PlayerBand.GearList.Hardware.Add;
 // hw.Proto := computerlist.Text;
 // hw.title := computerlist.text;
 // hw.Priceoverride := -1;
  comp := locategearitem(computerlist.Text);
  createplayercomputer(comp);
  end;

  for t := 0 to selectedhardware.Items.Count - 1 do
  begin
    hw := PlayerBand.GearList.Hardware.Add;
    hw.Priceoverride := -1;
    hw.Proto := selectedhardware.items[t];
    hw.Title := selectedhardware.items[t];
  end;

  for t := 0 to selectedmiscgear.Items.Count - 1 do
  begin
    hw := PlayerBand.GearList.Hardware.Add;
    hw.Priceoverride := -1;
    hw.Proto := selectedmiscgear.items[t];
    hw.Title := selectedmiscgear.items[t];
  end;



  sw := PlayerBand.GearList.Software.Add;
  sw.Text := sequencerlist.Text;

  for t := 0 to selectedsoundlibs.Items.Count - 1 do
  begin
    slib := PlayerBand.GearList.SoundLibs.Add;
    slib.Text := selectedsoundlibs.Items[t];
    slib.Priceoverride:=0;
  end;

  recordfinancialtransaction(game_date, 'Starting gear','Online Hardware Store', DIRECTION_FLAG_DEBIT, totalcost);
  playerband.Cash := playerband.Cash - totalcost;

end;

procedure TForm25.spSkinButton1Click(Sender: TObject);
var
  t:  integer;
begin
  // Here insert all the gear that was bought!
  AddGear;
  modalresult := mrOk;
end;

procedure TForm25.spSkinButton2Click(Sender: TObject);
begin
  modalresult := mrCancel;
end;




procedure TForm25.computerlistMouseEnter(Sender: TObject);
begin
  SetHelpText('HELP_TEXT_COMPUTERLIST');
end;

procedure TForm25.computerlistMouseLeave(Sender: TObject);
begin
  ClearHelpText;
end;

procedure TForm25.sequencerlistMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SEQUENCERLIST');
end;

procedure TForm25.sequencerlistMouseLeave(Sender: TObject);
begin
  ClearHelpText;
end;

procedure TForm25.selectedhardwareMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SELECTEDHARDWARE');
end;

procedure TForm25.spSkinMemo1MouseLeave(Sender: TObject);
begin
  clearhelptext;
end;

procedure TForm25.selectedhardwareMouseLeave(Sender: TObject);
begin
  clearhelptext;
end;

procedure TForm25.selectedsoundlibsMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SELECTEDSOUNDLIBS');
end;

procedure TForm25.soundliblistMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_SOUNDLIBLIST');
end;

procedure TForm25.spSkinGroupBox1MouseEnter(Sender: TObject);
begin
  clearhelptext;
end;

procedure TForm25.hwlistMouseEnter(Sender: TObject);
begin
  sethelptext('HELP_TEXT_HWLIST');
end;

procedure TForm25.spSkinMemo1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  SetHelpText('HELP_TEXT_BIOGRAPHYTEXT');
end;


function FindSLib(lookup: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to samplelibs.Count - 1 do
  begin
    if samplelibs.SLibraryItem[t].Manufacturer + ' ' +
      samplelibs.SLibraryItem[t].Name = lookup then
    begin
      Result := t;
      exit;
    end;
  end;
end;

function FindSoftware(lookup: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to thesoftware.Count - 1 do
  begin
    if thesoftware.SoftwareItem[t].Manufacturer + ' ' +
      thesoftware.SoftwareItem[t].Name = lookup then
    begin
      Result := t;
      exit;
    end;
  end;
end;

function FindGearItem(gear: string): integer;
var
  t: integer;
begin
  Result := -1;
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if thehardwareequipment.GearItem[t].Manufacturer + ' ' +
      thehardwareequipment.GearItem[t].Name = gear then
    begin
      Result := t;
      exit;
    end;

  end;

end;

procedure updatemischwtotal;
var
  theitem: IXMLGearItemType;
  ind: integer;
  t: integer;
begin
  mischwtotal := 0;

  for t := 0 to Form25.selectedmiscgear.Items.Count - 1 do
  begin
    ind := FindGearItem(form25.selectedmiscgear.Items[t]);
    if ind <> -1 then
    begin
      theitem := thehardwareequipment.GearItem[ind];
      mischwtotal := mischwtotal + theitem.Price.BasicPrice;
    end;

  end;
  form25.mischwcost.Caption := IntToStr(mischwtotal) + '€';
  updatecost;
end;


procedure updatehwtotal;
var
  theitem: IXMLGearItemType;
  ind: integer;
  t: integer;
begin
  hwtotal := 0;

  for t := 0 to Form25.selectedhardware.Items.Count - 1 do
  begin
    ind := FindGearItem(form25.selectedhardware.Items[t]);
    if ind <> -1 then
    begin
      theitem := thehardwareequipment.GearItem[ind];
      hwtotal := hwtotal + theitem.Price.BasicPrice;
    end;

  end;
  form25.hwsynthcost.Caption := IntToStr(hwtotal) + '€';
  updatecost;
end;

procedure updateslibtotal;
var
  theitem: IXMLSLibraryItemType;
  ind: integer;
  t: integer;
begin
  slibtotal := 0;

  for t := 0 to Form25.selectedsoundlibs.Items.Count - 1 do
  begin
    ind := FindSLib(form25.selectedsoundlibs.Items[t]);
    if ind <> -1 then
    begin
      theitem := samplelibs.slibraryitem[ind];
      slibtotal := slibtotal + theitem.price;
    end;

  end;
  form25.slibcost.Caption := IntToStr(slibtotal) + '€';
  updatecost;
end;

procedure UpdateCost;
begin
  totalcost := 0;
  totalcost := totalcost + seqprice;
  totalcost := totalcost + compprice;
  totalcost := totalcost + slibtotal;
  totalcost := totalcost + hwtotal;
  form25.grandtotal.Caption := IntToStr(totalcost) + '€';
  cash_left := startcash - totalcost;
  form25.cashleft.Caption := IntToStr(startcash - totalcost) + '€';
end;

procedure TForm25.computerlistClick(Sender: TObject);
var
  u: integer;
var
  thecomp: IXMLGearItemType;
begin
  u := FindGearItem(computerlist.Items[computerlist.ItemIndex]);
  if u <> -1 then
  begin
    thecomp := thehardwareequipment.GearItem[u];
    compprice := thecomp.Price.BasicPrice;
    computercost.Caption := IntToStr(compprice) + '€';
    UpdateCost;
  end;

end;

procedure TForm25.sequencerlistClick(Sender: TObject);

var
  u: integer;
var
  theseq: IXMLSoftwareItemType;
begin
  u := Findsoftware(sequencerlist.Items[sequencerlist.ItemIndex]);
  if u <> -1 then
  begin
    theseq := thesoftware.softwareItem[u];
    seqprice := theseq.Price;
    sequencercost.Caption := IntToStr(seqprice) + '€';
    UpdateCost;
  end;

end;

procedure TForm25.spSkinButton3Click(Sender: TObject);
var
  i:  integer;
  hw: IXMLGearItemType;
begin
  i := FindGearItem(hwlist.Text);
  if i <> -1 then
  begin

    hw := thehardwareequipment.GearItem[i];
    if hw.Price.BasicPrice > cash_left then
    begin
      spSkinMessage1.MessageDlg('You cannot buy this item because you can''t afford it.',
        mtWarning, [mbOK], 0);
    end else
    begin
      selectedhardware.Items.Add(hwlist.Text);
      updatehwtotal;
    end;

  end else
  begin
    spSkinMessage1.MessageDlg('Engine error: GearItem "' + hwlist.Text +
      '" not found', mtError, [mbOK], 0);
  end;

end;

procedure TForm25.spSkinButton4Click(Sender: TObject);
begin
  if selectedhardware.ItemIndex <> -1 then
  begin
    selectedhardware.Items.Delete(selectedhardware.ItemIndex);
    updatehwtotal;
  end;

end;

procedure TForm25.hwlistClick(Sender: TObject);
var
  dprice: int64;
  u: integer;
var
  thedata: IXMLGearItemType;
begin
  u := FindGearItem(hwlist.Text);
  if u <> -1 then
  begin
    thedata := thehardwareequipment.GearItem[u];
    dprice  := thedata.Price.BasicPrice;
    selhwcost.Caption := IntToStr(dprice) + '€';
    UpdateCost;
  end;

end;

procedure TForm25.soundliblistClick(Sender: TObject);
var
  dprice: int64;
  u: integer;
  thedata: IXMLSLibraryItemType;
begin
  u := FindSlib(soundliblist.Text);
  if u <> -1 then
  begin
    thedata := samplelibs.SLibraryItem[u];
    dprice  := thedata.Price;
    sellibcost.Caption := IntToStr(dprice) + '€';
    UpdateCost;
  end;
end;

procedure TForm25.spSkinButton5Click(Sender: TObject);
begin
  selectedsoundlibs.Items.Add(soundliblist.Text);
  updateslibtotal;
end;

procedure TForm25.spSkinXFormButton2Click(Sender: TObject);
var
  u: integer;
  price: extended;
  temp: TStrings;
  thedata: IXMLGearItemType;
begin
  u := FindGearItem(hwlist.Text);
  if u <> -1 then
  begin
    thedata := thehardwareequipment.GearItem[u];
    ShowHardwareInfo(thedata);
    hardwareviewer.showmodal;
  end;
end;

procedure TForm25.spSkinButton7MouseLeave(Sender: TObject);
begin
  clearhelptext;
end;

procedure TForm25.spSkinButton7MouseEnter(Sender: TObject);
begin
  SetHelpText('HELP_TEXT_GENERATEBUTTON');
end;

procedure TForm25.spSkinButton8Click(Sender: TObject);
begin
  form24.DisplayWaitScreen('Loading images', False, False, False);

  path := 'GFX\Photos\' + player.Gender;
  if player.gender = 'male' then
    BuildList(photolist, path + '\MALEIMG*.jpg')
  else

  if player.gender = 'female' then
    BuildList(photolist, path + '\FEMIMG*.jpg');
  application.ProcessMessages;
  ListImages(photolist, True);
  Form24.HideWaitScreen;
  form36.showmodal;
  if form36.ModalResult = mrOk then
  begin
    player.MemberPhoto := Form36.chosenimage.Caption;

  end;
end;

procedure TForm25.npcartistminimalbudgetClick(Sender: TObject);
begin
  npcminimalbudgetflag := npcartistminimalbudget.Checked;
end;

procedure TForm25.spSkinDateEdit1DateChange(Sender: TObject);
begin
  simstartdate := spskindateedit1.Date;
end;

procedure TForm25.spSkinButton6Click(Sender: TObject);
begin
  selectedsoundlibs.Items.Delete(soundliblist.ItemIndex);
  updateslibtotal;
end;

procedure TForm25.miscgearClick(Sender: TObject);
var
  dprice: int64;
  u: integer;
var
  thedata: IXMLGearItemType;
begin
  u := FindGearItem(miscgear.Text);
  if u <> -1 then
  begin
    thedata := thehardwareequipment.GearItem[u];
    dprice  := thedata.Price.BasicPrice;
    selmisccost.Caption := IntToStr(dprice) + '€';
    UpdateCost;
  end;


end;

procedure TForm25.spSkinButton11Click(Sender: TObject);
var
  i:  integer;
  hw: IXMLGearItemType;
begin
  i := FindGearItem(miscgear.Text);
  if i <> -1 then
  begin

    hw := thehardwareequipment.GearItem[i];
    if hw.Price.BasicPrice > cash_left then
    begin
      spSkinMessage1.MessageDlg('You cannot buy this item because you can''t afford it.',
        mtWarning, [mbOK], 0);
    end else
    begin
      selectedmiscgear.Items.Add(miscgear.text);
      updatemischwtotal;
    end;

  end else
  begin
    spSkinMessage1.MessageDlg('Engine error: GearItem "' + hwlist.Text +
      '" not found', mtError, [mbOK], 0);
  end;


end;

procedure TForm25.spSkinButton12Click(Sender: TObject);
begin
      selectedmiscgear.Items.Delete(selectedmiscgear.itemindex);
      updatemischwtotal;
end;

end.
