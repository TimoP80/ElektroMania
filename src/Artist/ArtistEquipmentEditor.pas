unit ArtistEquipmentEditor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  artistpool_predefined, GameStructures, HardwareEquipment, SampleLibraries,
  SoftwareEquipment,
  Dialogs, StdCtrls, ComCtrls, DynamicSkinForm, dsaadapter;

type
  TForm30 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Label1: TLabel;
    hwlist: TListBox;
    Label2: TLabel;
    hwproto: TComboBox;
    Label3: TLabel;
    hwlabeled: TEdit;
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    priceovrflag: TCheckBox;
    priceoverride: TEdit;
    Label4: TLabel;
    srcport: TComboBox;
    Label5: TLabel;
    destdevice: TComboBox;
    Label6: TLabel;
    destport: TComboBox;
    deviceconnlst: TListBox;
    Button3: TButton;
    Button4: TButton;
    Label7: TLabel;
    slibraries: TListBox;
    Button5: TButton;
    Button6: TButton;
    Label8: TLabel;
    Label9: TLabel;
    libname: TLabel;
    Label11: TLabel;
    libmanu: TLabel;
    Label13: TLabel;
    libprice: TLabel;
    Label15: TLabel;
    libsize: TLabel;
    Label17: TLabel;
    libformat: TLabel;
    Label10: TLabel;
    libdesc: TLabel;
    Edit3: TEdit;
    CheckBox2: TCheckBox;
    Label14: TLabel;
    ListBox4: TListBox;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    sliblist: TComboBox;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure hwlistClick(Sender: TObject);
    procedure priceovrflagClick(Sender: TObject);
    procedure destdeviceClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hwprotoClick(Sender: TObject);
    procedure hwlabeledKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button2Click(Sender: TObject);
    procedure deviceconnlstClick(Sender: TObject);
    procedure srcportClick(Sender: TObject);
    procedure destportClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure sliblistClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure slibrariesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form30: TForm30;
  hwdata: IXMLHWItemType;
  slibdata: IXMLLibItemType;
  swdata: IXMLSoftwareItemType;
  theport: IXMLInputOverrideType;
  gearlist: IXMLGearListType;
  gearproto: IXMLGearItemType;

procedure UpdateHWList;
procedure UpdateSampleLibList;
procedure UpdateOwnedHWList;
procedure UpdateSamplelibs;

implementation

uses DataEditor, MainForm;

{$R *.dfm}

procedure UpdateSamplelibs;
var
  y: integer;
begin
  Form30.slibraries.clear;
  for y := 0 to gearlist.SoundLibs.Count - 1 do
  begin
    Form30.slibraries.items.add(gearlist.SoundLibs.LibItem[y].Text);
  end;
end;

procedure UpdateSampleLibList;
var
  t: integer;
begin
  Form30.sliblist.clear;

  for t := 0 to samplelibs.Count - 1 do
  begin
    Form30.sliblist.items.add(samplelibs.SLibraryItem[t].Manufacturer + ' ' +
      samplelibs.SLibraryItem[t].Name);
  end;

end;

procedure UpdateOwnedHWList;
var
  t: integer;
begin
  Form30.hwlist.clear;
  Form30.destdevice.clear;

  for t := 0 to gearlist.Hardware.Count - 1 do
  begin
    Form30.hwlist.items.add(gearlist.Hardware.HWItem[t].Title + ' [' +
      gearlist.Hardware.HWItem[t].Proto + ']');
    Form30.destdevice.items.add(gearlist.Hardware.HWItem[t].Title);
  end;

end;

procedure UpdateHWList;
var
  HWItem: IXMLGearItemType;
var
  t: integer;
begin
  Form30.hwproto.clear;

  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    HWItem := thehardwareequipment.GearItem[t];
    Form30.hwproto.items.add(HWItem.Manufacturer + ' ' + HWItem.Name);

  end;

end;

function GetHWData(s: string): IXMLHWItemType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to gearlist.Hardware.Count - 1 do
  begin
    if s = gearlist.Hardware.HWItem[t].Title then
    begin
      Result := gearlist.Hardware.HWItem[t];
      exit;
    end;
  end;
end;

procedure UpdateComboItem(new: string; box: TComboBox; index: integer);
begin
  box.items[index] := new;
end;

procedure UpdateListItem(new: string; box: TListBox; index: integer);
begin
  box.items[index] := new;
end;

procedure UpdatePorts(findtext: string; cmbbox: TComboBox);
var
  t: integer;
  hwdata: IXMLHWItemType;
  gp: integer;
begin
  gp := findgearitem(findtext);
  if gp = -1 then
  begin
    hwdata := GetHWData(findtext);
    if hwdata <> nil then
    begin
      gp := findgearitem(hwdata.Proto);

      gearproto := thehardwareequipment.GearItem[gp];
      cmbbox.clear;
      for t := 0 to gearproto.IOConnectors.Count - 1 do
      begin
        cmbbox.items.add(gearproto.IOConnectors.Connector[t].Text + ' (' +
          gearproto.IOConnectors.Connector[t].Interface_ + ' ' +
          gearproto.IOConnectors.Connector[t].Direction + ')');
      end;
    end;

  end;

  if gp <> -1 then
  begin
    gearproto := thehardwareequipment.GearItem[gp];
    cmbbox.clear;
    for t := 0 to gearproto.IOConnectors.Count - 1 do
    begin
      cmbbox.items.add(gearproto.IOConnectors.Connector[t].Text);
    end;

  end;

end;

procedure updateconnections;
var
  t: integer;
begin
  Form30.deviceconnlst.clear;
  for t := 0 to hwdata.Connections.Count - 1 do
  begin
    Form30.deviceconnlst.items.add(hwdata.Connections.InputOverride[t]
      .Source_port + ' -> ' + hwdata.Connections.InputOverride[t].Connect_device
      + ' (' + hwdata.Connections.InputOverride[t].Connect_port + ')');
  end;

end;

procedure TForm30.hwlistClick(Sender: TObject);
begin
  if hwlist.ItemIndex = -1 then
    exit;

  hwdata := gearlist.Hardware.HWItem[hwlist.ItemIndex];
  ComboBoxSetIndex(hwdata.Proto, hwproto);
  priceovrflag.Checked := (hwdata.priceoverride <> -1);
  if hwdata.priceoverride <> -1 then
    priceoverride.Text := IntToStr(hwdata.priceoverride);

  hwlabeled.Text := hwdata.Title;
  updateconnections;
  UpdatePorts(hwdata.Proto, Form30.srcport);
end;

procedure TForm30.priceovrflagClick(Sender: TObject);
begin
  priceoverride.Enabled := priceovrflag.Checked;
end;

procedure TForm30.destdeviceClick(Sender: TObject);
begin
  UpdatePorts(destdevice.Text, Form30.destport);
  theport.Connect_device := destdevice.Text;

  UpdateListItem(theport.Source_port + ' -> ' + theport.Connect_device + ' (' +
    theport.Connect_port + ')', deviceconnlst, deviceconnlst.ItemIndex);

end;

procedure TForm30.Button1Click(Sender: TObject);
begin
  hwdata := gearlist.Hardware.add;
  hwdata.priceoverride := -1;
  hwdata.Proto := '';
  hwdata.Title := 'New Hardware';
  hwdata.Connections.clear;
  UpdateOwnedHWList;
end;

procedure TForm30.hwprotoClick(Sender: TObject);
begin
  hwdata.Proto := hwproto.Text;
  UpdateListItem(hwdata.Title + ' [' + hwdata.Proto + ']', hwlist,
    hwlist.ItemIndex);
end;

procedure TForm30.hwlabeledKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  hwdata.Title := hwlabeled.Text;
  UpdateListItem(hwdata.Title + ' [' + hwdata.Proto + ']', hwlist,
    hwlist.ItemIndex);
  UpdateComboItem(hwdata.Title, destdevice, hwlist.ItemIndex);
end;

procedure TForm30.Button2Click(Sender: TObject);
begin
  gearlist.Hardware.Delete(hwlist.ItemIndex);
  UpdateOwnedHWList;
end;

procedure TForm30.deviceconnlstClick(Sender: TObject);
begin
  theport := hwdata.Connections.InputOverride[deviceconnlst.ItemIndex];
  ComboBoxSetIndex(theport.Source_port, srcport);
  ComboBoxSetIndex(theport.Connect_device, destdevice);
  destdeviceClick(nil);
  ComboBoxSetIndex(theport.Connect_port, destport);
end;

procedure TForm30.srcportClick(Sender: TObject);
begin
  theport.Source_port := srcport.Text;
  UpdateListItem(theport.Source_port + ' -> ' + theport.Connect_device + ' (' +
    theport.Connect_port + ')', deviceconnlst, deviceconnlst.ItemIndex);
end;

procedure TForm30.destportClick(Sender: TObject);
begin
  theport.Connect_port := destport.Text;
  UpdateListItem(theport.Source_port + ' -> ' + theport.Connect_device + ' (' +
    theport.Connect_port + ')', deviceconnlst, deviceconnlst.ItemIndex);
end;

procedure TForm30.Button3Click(Sender: TObject);
begin
  theport := hwdata.Connections.add;
  theport.Source_port := 'new connection';
  theport.Connect_device := 'new connection';
  theport.Connect_port := 'new connection';
  updateconnections;
end;

procedure TForm30.Button4Click(Sender: TObject);
begin
  hwdata.Connections.Delete(deviceconnlst.ItemIndex);
  updateconnections;
end;

procedure TForm30.sliblistClick(Sender: TObject);
var
  thelib: IXMLslibraryitemtype;
  price: extended;
begin
  thelib := GetSampeLib(sliblist.Text);
  if thelib <> nil then
  begin
    libname.Caption := thelib.Name;
    libmanu.Caption := thelib.Manufacturer;
    libsize.Caption := IntToStr(thelib.DiskSpaceRequired);
    libformat.Caption := thelib.DiscFormat;
    price := thelib.price;
    libprice.Caption := format('%0.2m', [price]);
    libdesc.Caption := thelib.ProductDescription;
  end;

end;

function GetSampleLibraryData(lookup: string): IXMLslibraryitemtype;
var
  I: integer;
begin
  Result := nil;
  for I := 0 to samplelibs.Count - 1 do
  begin
    if samplelibs.SLibraryItem[I].Manufacturer + ' ' + samplelibs.SLibraryItem
      [I].Name = lookup then
    begin
      Result := samplelibs.SLibraryItem[I];
      exit;
    end;
  end;
end;

procedure TForm30.Button5Click(Sender: TObject);
var
  data: IXMLslibraryitemtype;
var
  I: integer;
begin
  slibdata := gearlist.SoundLibs.add;
  slibdata.Text := sliblist.Text;
  data := GetSampleLibraryData(slibdata.Text);
  if data <> nil then
  begin
    slibdata.Manufacturer := data.Manufacturer;
    slibdata.Slibname := data.Name;
    slibdata.priceoverride := 0;

  end;
  UpdateSamplelibs;
end;

procedure TForm30.Button6Click(Sender: TObject);
begin
gearlist.SoundLibs.Delete(slibraries.ItemIndex);
UpdateSamplelibs;
  end;

procedure TForm30.slibrariesClick(Sender: TObject);
begin
  slibdata := gearlist.SoundLibs.LibItem[slibraries.ItemIndex];
  sliblist.ItemIndex := sliblist.items.IndexOf(slibdata.Text);
  sliblistClick(nil);
end;

end.
