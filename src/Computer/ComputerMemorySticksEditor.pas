unit ComputerMemorySticksEditor;

interface

uses
  Windows, gamestructures, Messages, hardwareequipment, SysUtils,
  Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, DynamicSkinForm, dsaadapter;

type
  TMemSlotEditor = class(TForm)
    Label1:        TLabel;
    MemorySlots:   TListView;
    Label2:        TLabel;
    memstickmodel: TComboBox;
    Label3:        TLabel;
    TotalMemcount: TLabel;
    Button1:       TButton;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure MemorySlotsClick(Sender: TObject);
    procedure memstickmodelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MemSlotEditor: TMemSlotEditor;
  theslot:       IXMLSlotType;

procedure UpdateMemorySlotOptions;
procedure RefreshMemorySticks;
function EditorLocateGearItem(gear: string): IXMLGearItemType;
function GetTotalMemory: int64;
function GetTotalMemoryForGear(gearitem: IXMLGearItemType): int64;

implementation

uses dataeditor, mainform, XMLIntf;

function EditorLocateGearItem(gear: string): IXMLGearItemType;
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

function GetTotalMemoryForGear(gearitem: IXMLGearItemType): int64;
var
  themem: IXMLGearItemType;
  t: integer;
  size, total: int64;
begin
  Result := 0;
  for t := 0 to gearitem.ComputerData.MemoryBanks.Count - 1 do
  begin

    if gearitem.ComputerData.MemoryBanks.Slot[t].Memory_installed = 'True' then
    begin
      themem := Editorlocategearitem(gearitem.ComputerData.MemoryBanks.Slot[t].Text);
      if themem <> nil then
      begin
        size  := themem.MemoryData.ModuleSize;
        total := total + size;
      end;
    end;
  end;
  Result := total;
end;
function GetTotalMemory: int64;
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
      themem := Editorlocategearitem(thegearitem.ComputerData.MemoryBanks.Slot[t].Text);
      if themem <> nil then
      begin
        size  := themem.MemoryData.ModuleSize;
        total := total + size;
      end;
    end;
  end;
  Result := total;
end;

procedure UpdateMemorySlotOptions;
var
  t: integer;
begin
  memsloteditor.memstickmodel.Clear;
  MemSlotEditor.memstickmodel.Items.Add('Free slot');
  for t := 0 to thehardwareequipment.Count - 1 do
  begin
    if (thehardwareequipment.GearItem[t].EquipmentFlags.MemoryModule = True) and
      (thehardwareequipment.GearItem[t].MemoryData.Type_ =
      thegearitem.ComputerData.MemoryType) then
    begin
      MemSlotEditor.memstickmodel.Items.Add(
        thehardwareequipment.GearItem[t].Manufacturer + ' ' +
        thehardwareequipment.GearItem[t].Name);
    end;
  end;
end;

procedure RefreshMemorySticks;
var
  x: TListitem;
  t: integer;
begin
  MemSlotEditor.MemorySlots.Clear;

  for t := 0 to thegearitem.computerdata.MemoryBanks.Count - 1 do
  begin
    x := MemSlotEditor.MemorySlots.Items.Add;
    x.Caption := IntToStr(t + 1);
    x.SubItems.Add(thegearitem.computerdata.MemoryBanks.Slot[t].Memory_installed);
    x.SubItems.Add(thegearitem.computerdata.MemoryBanks.Slot[t].Text);
  end;
  memsloteditor.totalmemcount.Caption := IntToStr(GetTotalMemory) + ' mb';

end;

{$R *.dfm}

procedure TMemSlotEditor.MemorySlotsClick(Sender: TObject);
begin
  if memoryslots.selected = nil then
    exit;

  theslot := thegearitem.ComputerData.MemoryBanks.Slot[MemorySlots.selected.index];
  memstickmodel.ItemIndex := memstickmodel.items.indexof(theslot.Text);
end;

procedure TMemSlotEditor.memstickmodelClick(Sender: TObject);
begin
  if memstickmodel.ItemIndex = 0 then
  begin
    theslot.Memory_installed := 'False';
    theslot.Text := 'Free slot';

  end else
  begin
    theslot.Memory_installed := 'True';
    theslot.Text := memstickmodel.Text;
  end;

  if MemorySlots.Selected <> nil then
  begin
    memoryslots.Selected.subitems[1] := theslot.Text;
    memoryslots.Selected.subitems[0] := theslot.Memory_installed;
  end;
  memsloteditor.totalmemcount.Caption := IntToStr(GetTotalMemory) + ' mb';

end;

end.
