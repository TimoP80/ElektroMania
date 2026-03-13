unit EditHDChannels;

interface

uses
  Windows, GameStructures, HardwareEquipment, Messages, SysUtils,
  Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, DynamicSkinForm, dsaadapter;

type
  THDChannelsEditor = class(TForm)
    Label1:     TLabel;
    hdlist:     TListView;
    Button1:    TButton;
    Button2:    TButton;
    hdmodel:    TComboBox;
    Label2:     TLabel;
    Label3:     TLabel;
    hdintf:     TComboBox;
    Label4:     TLabel;
    hdcapacity: TLabel;
    Button3:    TButton;
    Label5: TLabel;
    totalcapacity: TLabel;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure Button1Click(Sender: TObject);
    procedure hdintfClick(Sender: TObject);
    procedure hdlistClick(Sender: TObject);
    procedure hdmodelClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  HDChannelsEditor: THDChannelsEditor;
  tempHD:           IXMLHDChannelType;
  thehdtemp:        IXMLGearItemType;

procedure UpdateHardDrives;

implementation

uses ComputerMemorySticksEditor, DataEditor, MainForm;

{$R *.dfm}

function GetTotalCapacity: integer;
var
  hdcapacity, x: integer;
  hdtemp: IXMLGearItemType;
begin
  hdcapacity := 0;
  for x := 0 to thegearitem.ComputerData.HardDrives.Count - 1 do
  begin
    hdtemp := EditorLocateGearItem(
      thegearitem.ComputerData.HardDrives.HDChannel[x].Text);
    if hdtemp <> nil then
      Inc(hdcapacity, hdtemp.HDData.StorageCapacity);
  end;
  Result := hdcapacity;
end;

procedure UpdateHDSelector;
var
  t: integer;
begin

  hdchannelseditor.hdmodel.Clear;

  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.HardDrive = True) and
      (thehardwareequipment.GearItem[t].HDData.Interface_ =
      hdchannelseditor.hdintf.Text) then
    begin
      hdchannelseditor.hdmodel.Items.add(thehardwareequipment.GearItem[t].Manufacturer +
        ' ' + thehardwareequipment.GearItem[t].Name);
    end;

  end;

end;

procedure UpdateSelected;
var
  t: integer;
  x: TListItem;
  hdtemp: IXMLGearItemType;
begin

  x := HDChannelsEditor.hdlist.Selected;
  x.Caption := IntToStr(x.Index + 1);
  x.SubItems[0] := thegearitem.ComputerData.HardDrives.HDChannel[x.Index].Chtype;
  x.SubItems[1] := thegearitem.ComputerData.HardDrives.HDChannel[x.Index].Text;
  hdtemp := editorlocategearitem(
    thegearitem.ComputerData.HardDrives.HDChannel[x.Index].Text);
  if hdtemp <> nil then
  begin
    x.subitems[2] := IntToStr(hdtemp.HDData.StorageCapacity) + 'gb';
  end else
    x.subitems[2] := 'N/A';
   HDChannelsEditor.totalcapacity.caption:=inttostr(GetTotalCapacity)+' GB';
end;

procedure UpdateHardDrives;
var
  t: integer;
  x: TListItem;
  hdtemp: IXMLGearItemType;
begin

  HDChannelsEditor.hdlist.Items.Clear;

  for t := 0 to thegearitem.ComputerData.HardDrives.Count - 1 do
  begin
    x := hdchannelseditor.hdlist.Items.Add;
    x.Caption := IntToStr(t + 1);
    x.SubItems.Add(thegearitem.ComputerData.HardDrives.HDChannel[t].Chtype);
    x.SubItems.Add(thegearitem.ComputerData.HardDrives.HDChannel[t].Text);
    hdtemp := editorlocategearitem(
      thegearitem.ComputerData.HardDrives.HDChannel[t].Text);
    if hdtemp <> nil then
    begin
      x.subitems.add(IntToStr(hdtemp.HDData.StorageCapacity) + 'gb');
    end else
      x.subitems.add('N/A');
  end;

   HDChannelsEditor.totalcapacity.caption:=inttostr(GetTotalCapacity)+' GB';
end;


procedure THDChannelsEditor.Button1Click(Sender: TObject);
begin
  tempHD := thegearitem.ComputerData.HardDrives.Add;
  temphd.Text := '<New HD Entry>';
  temphd.Chtype := '';
  UpdateHardDrives;
end;

procedure THDChannelsEditor.hdintfClick(Sender: TObject);
begin
  tempHD.Chtype := hdintf.Text;
  UpdateSelected;
  UpdateHDSelector;
end;

procedure THDChannelsEditor.hdlistClick(Sender: TObject);
begin
  if hdlist.Selected <> nil then
  begin
    tempHD := thegearitem.ComputerData.HardDrives.HDChannel[hdlist.selected.index];
    hdintf.ItemIndex := hdintf.Items.IndexOf(temphd.Chtype);
    UpdateHDSelector;
    hdmodel.ItemIndex := hdmodel.items.indexof(temphd.Text);
    thehdtemp := editorlocategearitem(temphd.Text);
    if thehdtemp <> nil then
    begin
      hdcapacity.Caption := IntToStr(thehdtemp.HDData.StorageCapacity) + 'gb';
    end;

  end;

end;

procedure THDChannelsEditor.hdmodelClick(Sender: TObject);
begin
  tempHD.Text := hdmodel.Text;
  UpdateSelected;
  thehdtemp := editorlocategearitem(temphd.Text);
  if thehdtemp <> nil then
  begin
    hdcapacity.Caption := IntToStr(thehdtemp.HDData.StorageCapacity) + 'gb';
  end;
end;

procedure THDChannelsEditor.Button2Click(Sender: TObject);
begin
  if hdlist.selected <> nil then
  begin
    thegearitem.ComputerData.HardDrives.Delete(hdlist.Selected.index);
  UpdateHardDrives;
  end;

end;

end.
