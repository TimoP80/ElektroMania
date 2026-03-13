
{*******************************************************************************************}
{                                                                                           }
{                                     XML Data Binding                                      }
{                                                                                           }
{         Generated on: 24.1.2008 14:50:21                                                  }
{       Generated from: C:\CodeProjects\ElektroMania\data\Equipment\SoftwareEquipment.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Equipment\SoftwareEquipment.xdb   }
{                                                                                           }
{*******************************************************************************************}

unit SoftwareEquipment;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLSoftwareDBType = interface;
  IXMLSoftwareItemType = interface;
  IXMLSoftwareItemTypeList = interface;
  IXMLCategorizationType = interface;
  IXMLSoftwareFlagsType = interface;

{ IXMLSoftwareDBType }

  IXMLSoftwareDBType = interface(IXMLNodeCollection)
    ['{D5AA2F64-6108-4E41-ADE5-DB91811D757B}']
    { Property Accessors }
    function Get_SoftwareItem(Index: Integer): IXMLSoftwareItemType;
    { Methods & Properties }
    function Add: IXMLSoftwareItemType;
    function Insert(const Index: Integer): IXMLSoftwareItemType;
    property SoftwareItem[Index: Integer]: IXMLSoftwareItemType read Get_SoftwareItem; default;
  end;

{ IXMLSoftwareItemType }

  IXMLSoftwareItemType = interface(IXMLNode)
    ['{82BCBD94-12DC-4A0C-9052-AE59D14FEFA4}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Manufacturer: WideString;
    function Get_DiskSpaceRequired: Integer;
    function Get_MultiThreadingSupport: Boolean;
    function Get_Price: Integer;
    function Get_ReleaseYear: Integer;
    function Get_Platform: WideString;
    function Get_PurchaseDiaryAction: WideString;
    function Get_ProductDescription: WideString;
    function Get_Categorization: IXMLCategorizationType;
    function Get_SoftwareFlags: IXMLSoftwareFlagsType;
    procedure Set_Name(Value: WideString);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_DiskSpaceRequired(Value: Integer);
    procedure Set_MultiThreadingSupport(Value: Boolean);
    procedure Set_Price(Value: Integer);
    procedure Set_ReleaseYear(Value: Integer);
    procedure Set_Platform(Value: WideString);
    procedure Set_PurchaseDiaryAction(Value: WideString);
    procedure Set_ProductDescription(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Manufacturer: WideString read Get_Manufacturer write Set_Manufacturer;
    property DiskSpaceRequired: Integer read Get_DiskSpaceRequired write Set_DiskSpaceRequired;
    property MultiThreadingSupport: Boolean read Get_MultiThreadingSupport write Set_MultiThreadingSupport;
    property Price: Integer read Get_Price write Set_Price;
    property ReleaseYear: Integer read Get_ReleaseYear write Set_ReleaseYear;
    property Platform: WideString read Get_Platform write Set_Platform;
    property PurchaseDiaryAction: WideString read Get_PurchaseDiaryAction write Set_PurchaseDiaryAction;
    property ProductDescription: WideString read Get_ProductDescription write Set_ProductDescription;
    property Categorization: IXMLCategorizationType read Get_Categorization;
    property SoftwareFlags: IXMLSoftwareFlagsType read Get_SoftwareFlags;
  end;

{ IXMLSoftwareItemTypeList }

  IXMLSoftwareItemTypeList = interface(IXMLNodeCollection)
    ['{073DF39C-0C01-4281-8DED-9BB3FD3B4849}']
    { Methods & Properties }
    function Add: IXMLSoftwareItemType;
    function Insert(const Index: Integer): IXMLSoftwareItemType;
    function Get_Item(Index: Integer): IXMLSoftwareItemType;
    property Items[Index: Integer]: IXMLSoftwareItemType read Get_Item; default;
  end;

{ IXMLCategorizationType }

  IXMLCategorizationType = interface(IXMLNode)
    ['{211C322E-ADAF-49D0-BA62-59F974C61B7B}']
    { Property Accessors }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
    { Methods & Properties }
    property MainCategory: WideString read Get_MainCategory write Set_MainCategory;
    property SubCategory: WideString read Get_SubCategory write Set_SubCategory;
  end;

{ IXMLSoftwareFlagsType }

  IXMLSoftwareFlagsType = interface(IXMLNode)
    ['{A098E1BB-18CA-48B3-BC48-1664D1EC55E7}']
    { Property Accessors }
    function Get_Sequencer: Boolean;
    function Get_OperatingSystem: Boolean;
    function Get_WaveEditor: Boolean;
    function Get_Tracker: Boolean;
    function Get_ModularTracker: Boolean;
    function Get_VSTEffect: Boolean;
    function Get_VSTInstrument: Boolean;
    procedure Set_Sequencer(Value: Boolean);
    procedure Set_OperatingSystem(Value: Boolean);
    procedure Set_WaveEditor(Value: Boolean);
    procedure Set_Tracker(Value: Boolean);
    procedure Set_ModularTracker(Value: Boolean);
    procedure Set_VSTEffect(Value: Boolean);
    procedure Set_VSTInstrument(Value: Boolean);
    { Methods & Properties }
    property Sequencer: Boolean read Get_Sequencer write Set_Sequencer;
    property OperatingSystem: Boolean read Get_OperatingSystem write Set_OperatingSystem;
    property WaveEditor: Boolean read Get_WaveEditor write Set_WaveEditor;
    property Tracker: Boolean read Get_Tracker write Set_Tracker;
    property ModularTracker: Boolean read Get_ModularTracker write Set_ModularTracker;
    property VSTEffect: Boolean read Get_VSTEffect write Set_VSTEffect;
    property VSTInstrument: Boolean read Get_VSTInstrument write Set_VSTInstrument;
  end;

{ Forward Decls }

  TXMLSoftwareDBType = class;
  TXMLSoftwareItemType = class;
  TXMLSoftwareItemTypeList = class;
  TXMLCategorizationType = class;
  TXMLSoftwareFlagsType = class;

{ TXMLSoftwareDBType }

  TXMLSoftwareDBType = class(TXMLNodeCollection, IXMLSoftwareDBType)
  protected
    { IXMLSoftwareDBType }
    function Get_SoftwareItem(Index: Integer): IXMLSoftwareItemType;
    function Add: IXMLSoftwareItemType;
    function Insert(const Index: Integer): IXMLSoftwareItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSoftwareItemType }

  TXMLSoftwareItemType = class(TXMLNode, IXMLSoftwareItemType)
  protected
    { IXMLSoftwareItemType }
    function Get_Name: WideString;
    function Get_Manufacturer: WideString;
    function Get_DiskSpaceRequired: Integer;
    function Get_MultiThreadingSupport: Boolean;
    function Get_Price: Integer;
    function Get_ReleaseYear: Integer;
    function Get_Platform: WideString;
    function Get_PurchaseDiaryAction: WideString;
    function Get_ProductDescription: WideString;
    function Get_Categorization: IXMLCategorizationType;
    function Get_SoftwareFlags: IXMLSoftwareFlagsType;
    procedure Set_Name(Value: WideString);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_DiskSpaceRequired(Value: Integer);
    procedure Set_MultiThreadingSupport(Value: Boolean);
    procedure Set_Price(Value: Integer);
    procedure Set_ReleaseYear(Value: Integer);
    procedure Set_Platform(Value: WideString);
    procedure Set_PurchaseDiaryAction(Value: WideString);
    procedure Set_ProductDescription(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSoftwareItemTypeList }

  TXMLSoftwareItemTypeList = class(TXMLNodeCollection, IXMLSoftwareItemTypeList)
  protected
    { IXMLSoftwareItemTypeList }
    function Add: IXMLSoftwareItemType;
    function Insert(const Index: Integer): IXMLSoftwareItemType;
    function Get_Item(Index: Integer): IXMLSoftwareItemType;
  end;

{ TXMLCategorizationType }

  TXMLCategorizationType = class(TXMLNode, IXMLCategorizationType)
  protected
    { IXMLCategorizationType }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
  end;

{ TXMLSoftwareFlagsType }

  TXMLSoftwareFlagsType = class(TXMLNode, IXMLSoftwareFlagsType)
  protected
    { IXMLSoftwareFlagsType }
    function Get_Sequencer: Boolean;
    function Get_OperatingSystem: Boolean;
    function Get_WaveEditor: Boolean;
    function Get_Tracker: Boolean;
    function Get_ModularTracker: Boolean;
    function Get_VSTEffect: Boolean;
    function Get_VSTInstrument: Boolean;
    procedure Set_Sequencer(Value: Boolean);
    procedure Set_OperatingSystem(Value: Boolean);
    procedure Set_WaveEditor(Value: Boolean);
    procedure Set_Tracker(Value: Boolean);
    procedure Set_ModularTracker(Value: Boolean);
    procedure Set_VSTEffect(Value: Boolean);
    procedure Set_VSTInstrument(Value: Boolean);
  end;

{ Global Functions }

function GetSoftwareDB(Doc: IXMLDocument): IXMLSoftwareDBType;
function LoadSoftwareDB(const FileName: WideString): IXMLSoftwareDBType;
function NewSoftwareDB: IXMLSoftwareDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetSoftwareDB(Doc: IXMLDocument): IXMLSoftwareDBType;
begin
  Result := Doc.GetDocBinding('SoftwareDB', TXMLSoftwareDBType, TargetNamespace) as IXMLSoftwareDBType;
end;

function LoadSoftwareDB(const FileName: WideString): IXMLSoftwareDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('SoftwareDB', TXMLSoftwareDBType, TargetNamespace) as IXMLSoftwareDBType;
end;

function NewSoftwareDB: IXMLSoftwareDBType;
begin
  Result := NewXMLDocument.GetDocBinding('SoftwareDB', TXMLSoftwareDBType, TargetNamespace) as IXMLSoftwareDBType;
end;

{ TXMLSoftwareDBType }

procedure TXMLSoftwareDBType.AfterConstruction;
begin
  RegisterChildNode('SoftwareItem', TXMLSoftwareItemType);
  ItemTag := 'SoftwareItem';
  ItemInterface := IXMLSoftwareItemType;
  inherited;
end;

function TXMLSoftwareDBType.Get_SoftwareItem(Index: Integer): IXMLSoftwareItemType;
begin
  Result := List[Index] as IXMLSoftwareItemType;
end;

function TXMLSoftwareDBType.Add: IXMLSoftwareItemType;
begin
  Result := AddItem(-1) as IXMLSoftwareItemType;
end;

function TXMLSoftwareDBType.Insert(const Index: Integer): IXMLSoftwareItemType;
begin
  Result := AddItem(Index) as IXMLSoftwareItemType;
end;

{ TXMLSoftwareItemType }

procedure TXMLSoftwareItemType.AfterConstruction;
begin
  RegisterChildNode('Categorization', TXMLCategorizationType);
  RegisterChildNode('SoftwareFlags', TXMLSoftwareFlagsType);
  inherited;
end;

function TXMLSoftwareItemType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLSoftwareItemType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_Manufacturer: WideString;
begin
  Result := ChildNodes['Manufacturer'].Text;
end;

procedure TXMLSoftwareItemType.Set_Manufacturer(Value: WideString);
begin
  ChildNodes['Manufacturer'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_DiskSpaceRequired: Integer;
begin
  Result := ChildNodes['DiskSpaceRequired'].NodeValue;
end;

procedure TXMLSoftwareItemType.Set_DiskSpaceRequired(Value: Integer);
begin
  ChildNodes['DiskSpaceRequired'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_MultiThreadingSupport: Boolean;
begin
  Result := ChildNodes['MultiThreadingSupport'].NodeValue;
end;

procedure TXMLSoftwareItemType.Set_MultiThreadingSupport(Value: Boolean);
begin
  ChildNodes['MultiThreadingSupport'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_Price: Integer;
begin
  Result := ChildNodes['Price'].NodeValue;
end;

procedure TXMLSoftwareItemType.Set_Price(Value: Integer);
begin
  ChildNodes['Price'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_ReleaseYear: Integer;
begin
  Result := ChildNodes['ReleaseYear'].NodeValue;
end;

procedure TXMLSoftwareItemType.Set_ReleaseYear(Value: Integer);
begin
  ChildNodes['ReleaseYear'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_Platform: WideString;
begin
  Result := ChildNodes['Platform'].Text;
end;

procedure TXMLSoftwareItemType.Set_Platform(Value: WideString);
begin
  ChildNodes['Platform'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_PurchaseDiaryAction: WideString;
begin
  Result := ChildNodes['PurchaseDiaryAction'].Text;
end;

procedure TXMLSoftwareItemType.Set_PurchaseDiaryAction(Value: WideString);
begin
  ChildNodes['PurchaseDiaryAction'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_ProductDescription: WideString;
begin
  Result := ChildNodes['ProductDescription'].Text;
end;

procedure TXMLSoftwareItemType.Set_ProductDescription(Value: WideString);
begin
  ChildNodes['ProductDescription'].NodeValue := Value;
end;

function TXMLSoftwareItemType.Get_Categorization: IXMLCategorizationType;
begin
  Result := ChildNodes['Categorization'] as IXMLCategorizationType;
end;

function TXMLSoftwareItemType.Get_SoftwareFlags: IXMLSoftwareFlagsType;
begin
  Result := ChildNodes['SoftwareFlags'] as IXMLSoftwareFlagsType;
end;

{ TXMLSoftwareItemTypeList }

function TXMLSoftwareItemTypeList.Add: IXMLSoftwareItemType;
begin
  Result := AddItem(-1) as IXMLSoftwareItemType;
end;

function TXMLSoftwareItemTypeList.Insert(const Index: Integer): IXMLSoftwareItemType;
begin
  Result := AddItem(Index) as IXMLSoftwareItemType;
end;
function TXMLSoftwareItemTypeList.Get_Item(Index: Integer): IXMLSoftwareItemType;
begin
  Result := List[Index] as IXMLSoftwareItemType;
end;

{ TXMLCategorizationType }

function TXMLCategorizationType.Get_MainCategory: WideString;
begin
  Result := ChildNodes['MainCategory'].Text;
end;

procedure TXMLCategorizationType.Set_MainCategory(Value: WideString);
begin
  ChildNodes['MainCategory'].NodeValue := Value;
end;

function TXMLCategorizationType.Get_SubCategory: WideString;
begin
  Result := ChildNodes['SubCategory'].Text;
end;

procedure TXMLCategorizationType.Set_SubCategory(Value: WideString);
begin
  ChildNodes['SubCategory'].NodeValue := Value;
end;

{ TXMLSoftwareFlagsType }

function TXMLSoftwareFlagsType.Get_Sequencer: Boolean;
begin
  Result := ChildNodes['Sequencer'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_Sequencer(Value: Boolean);
begin
  ChildNodes['Sequencer'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_OperatingSystem: Boolean;
begin
  Result := ChildNodes['OperatingSystem'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_OperatingSystem(Value: Boolean);
begin
  ChildNodes['OperatingSystem'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_WaveEditor: Boolean;
begin
  Result := ChildNodes['WaveEditor'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_WaveEditor(Value: Boolean);
begin
  ChildNodes['WaveEditor'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_Tracker: Boolean;
begin
  Result := ChildNodes['Tracker'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_Tracker(Value: Boolean);
begin
  ChildNodes['Tracker'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_ModularTracker: Boolean;
begin
  Result := ChildNodes['ModularTracker'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_ModularTracker(Value: Boolean);
begin
  ChildNodes['ModularTracker'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_VSTEffect: Boolean;
begin
  Result := ChildNodes['VSTEffect'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_VSTEffect(Value: Boolean);
begin
  ChildNodes['VSTEffect'].NodeValue := Value;
end;

function TXMLSoftwareFlagsType.Get_VSTInstrument: Boolean;
begin
  Result := ChildNodes['VSTInstrument'].NodeValue;
end;

procedure TXMLSoftwareFlagsType.Set_VSTInstrument(Value: Boolean);
begin
  ChildNodes['VSTInstrument'].NodeValue := Value;
end;

end. 