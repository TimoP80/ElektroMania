
{*********************************************************************************************}
{                                                                                             }
{                                      XML Data Binding                                       }
{                                                                                             }
{         Generated on: 9.12.2007 6:47:42                                                     }
{       Generated from: C:\CodeProjects\ElektroMania\data\Equipment\EquipmentCategories.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Equipment\EquipmentCategories.xdb   }
{                                                                                             }
{*********************************************************************************************}

unit EquipmentCategories;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLEquipmentCategoryDBType = interface;
  IXMLHardwareManufacturersType = interface;
  IXMLMainCategoryType = interface;
  IXMLMainCategoryTypeList = interface;
  IXMLSubcategoriesType = interface;
  IXMLSubcategoryType = interface;

{ IXMLEquipmentCategoryDBType }

  IXMLEquipmentCategoryDBType = interface(IXMLNode)
    ['{3F627EFA-C981-4E7D-8A8C-7897B9DB355D}']
    { Property Accessors }
    function Get_HardwareManufacturers: IXMLHardwareManufacturersType;
    function Get_MainCategory: IXMLMainCategoryTypeList;
    { Methods & Properties }
    property HardwareManufacturers: IXMLHardwareManufacturersType read Get_HardwareManufacturers;
    property MainCategory: IXMLMainCategoryTypeList read Get_MainCategory;
  end;

{ IXMLHardwareManufacturersType }

  IXMLHardwareManufacturersType = interface(IXMLNodeCollection)
    ['{4343B111-2594-42C2-BD73-C8ABE932E198}']
    { Property Accessors }
    function Get_Company(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Company: WideString): IXMLNode;
    function Insert(const Index: Integer; const Company: WideString): IXMLNode;
    property Company[Index: Integer]: WideString read Get_Company; default;
  end;

{ IXMLMainCategoryType }

  IXMLMainCategoryType = interface(IXMLNode)
    ['{598F3535-5CA6-47D6-9052-C82E33CCB4B9}']
    { Property Accessors }
    function Get_Id: WideString;
    function Get_Name: WideString;
    function Get_Subcategories: IXMLSubcategoriesType;
    procedure Set_Id(Value: WideString);
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    property Id: WideString read Get_Id write Set_Id;
    property Name: WideString read Get_Name write Set_Name;
    property Subcategories: IXMLSubcategoriesType read Get_Subcategories;
  end;

{ IXMLMainCategoryTypeList }

  IXMLMainCategoryTypeList = interface(IXMLNodeCollection)
    ['{0888A6F7-C1C9-441C-98BE-D657DE28DFB1}']
    { Methods & Properties }
    function Add: IXMLMainCategoryType;
    function Insert(const Index: Integer): IXMLMainCategoryType;
    function Get_Item(Index: Integer): IXMLMainCategoryType;
    property Items[Index: Integer]: IXMLMainCategoryType read Get_Item; default;
  end;

{ IXMLSubcategoriesType }

  IXMLSubcategoriesType = interface(IXMLNodeCollection)
    ['{3C69DC67-B8A0-4CCE-B00E-8E568C416E3E}']
    { Property Accessors }
    function Get_Subcategory(Index: Integer): IXMLSubcategoryType;
    { Methods & Properties }
    function Add: IXMLSubcategoryType;
    function Insert(const Index: Integer): IXMLSubcategoryType;
    property Subcategory[Index: Integer]: IXMLSubcategoryType read Get_Subcategory; default;
  end;

{ IXMLSubcategoryType }

  IXMLSubcategoryType = interface(IXMLNode)
    ['{3FE0A618-196F-47B8-AB4B-9851F5448B8E}']
    { Property Accessors }
    function Get_Id: WideString;
    procedure Set_Id(Value: WideString);
    { Methods & Properties }
    property Id: WideString read Get_Id write Set_Id;
  end;

{ Forward Decls }

  TXMLEquipmentCategoryDBType = class;
  TXMLHardwareManufacturersType = class;
  TXMLMainCategoryType = class;
  TXMLMainCategoryTypeList = class;
  TXMLSubcategoriesType = class;
  TXMLSubcategoryType = class;

{ TXMLEquipmentCategoryDBType }

  TXMLEquipmentCategoryDBType = class(TXMLNode, IXMLEquipmentCategoryDBType)
  private
    FMainCategory: IXMLMainCategoryTypeList;
  protected
    { IXMLEquipmentCategoryDBType }
    function Get_HardwareManufacturers: IXMLHardwareManufacturersType;
    function Get_MainCategory: IXMLMainCategoryTypeList;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLHardwareManufacturersType }

  TXMLHardwareManufacturersType = class(TXMLNodeCollection, IXMLHardwareManufacturersType)
  protected
    { IXMLHardwareManufacturersType }
    function Get_Company(Index: Integer): WideString;
    function Add(const Company: WideString): IXMLNode;
    function Insert(const Index: Integer; const Company: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMainCategoryType }

  TXMLMainCategoryType = class(TXMLNode, IXMLMainCategoryType)
  protected
    { IXMLMainCategoryType }
    function Get_Id: WideString;
    function Get_Name: WideString;
    function Get_Subcategories: IXMLSubcategoriesType;
    procedure Set_Id(Value: WideString);
    procedure Set_Name(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMainCategoryTypeList }

  TXMLMainCategoryTypeList = class(TXMLNodeCollection, IXMLMainCategoryTypeList)
  protected
    { IXMLMainCategoryTypeList }
    function Add: IXMLMainCategoryType;
    function Insert(const Index: Integer): IXMLMainCategoryType;
    function Get_Item(Index: Integer): IXMLMainCategoryType;
  end;

{ TXMLSubcategoriesType }

  TXMLSubcategoriesType = class(TXMLNodeCollection, IXMLSubcategoriesType)
  protected
    { IXMLSubcategoriesType }
    function Get_Subcategory(Index: Integer): IXMLSubcategoryType;
    function Add: IXMLSubcategoryType;
    function Insert(const Index: Integer): IXMLSubcategoryType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSubcategoryType }

  TXMLSubcategoryType = class(TXMLNode, IXMLSubcategoryType)
  protected
    { IXMLSubcategoryType }
    function Get_Id: WideString;
    procedure Set_Id(Value: WideString);
  end;

{ Global Functions }

function GetEquipmentCategoryDB(Doc: IXMLDocument): IXMLEquipmentCategoryDBType;
function LoadEquipmentCategoryDB(const FileName: WideString): IXMLEquipmentCategoryDBType;
function NewEquipmentCategoryDB: IXMLEquipmentCategoryDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetEquipmentCategoryDB(Doc: IXMLDocument): IXMLEquipmentCategoryDBType;
begin
  Result := Doc.GetDocBinding('EquipmentCategoryDB', TXMLEquipmentCategoryDBType, TargetNamespace) as IXMLEquipmentCategoryDBType;
end;

function LoadEquipmentCategoryDB(const FileName: WideString): IXMLEquipmentCategoryDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('EquipmentCategoryDB', TXMLEquipmentCategoryDBType, TargetNamespace) as IXMLEquipmentCategoryDBType;
end;

function NewEquipmentCategoryDB: IXMLEquipmentCategoryDBType;
begin
  Result := NewXMLDocument.GetDocBinding('EquipmentCategoryDB', TXMLEquipmentCategoryDBType, TargetNamespace) as IXMLEquipmentCategoryDBType;
end;

{ TXMLEquipmentCategoryDBType }

procedure TXMLEquipmentCategoryDBType.AfterConstruction;
begin
  RegisterChildNode('HardwareManufacturers', TXMLHardwareManufacturersType);
  RegisterChildNode('MainCategory', TXMLMainCategoryType);
  FMainCategory := CreateCollection(TXMLMainCategoryTypeList, IXMLMainCategoryType, 'MainCategory') as IXMLMainCategoryTypeList;
  inherited;
end;

function TXMLEquipmentCategoryDBType.Get_HardwareManufacturers: IXMLHardwareManufacturersType;
begin
  Result := ChildNodes['HardwareManufacturers'] as IXMLHardwareManufacturersType;
end;

function TXMLEquipmentCategoryDBType.Get_MainCategory: IXMLMainCategoryTypeList;
begin
  Result := FMainCategory;
end;

{ TXMLHardwareManufacturersType }

procedure TXMLHardwareManufacturersType.AfterConstruction;
begin
  ItemTag := 'Company';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLHardwareManufacturersType.Get_Company(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLHardwareManufacturersType.Add(const Company: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Company;
end;

function TXMLHardwareManufacturersType.Insert(const Index: Integer; const Company: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Company;
end;

{ TXMLMainCategoryType }

procedure TXMLMainCategoryType.AfterConstruction;
begin
  RegisterChildNode('Subcategories', TXMLSubcategoriesType);
  inherited;
end;

function TXMLMainCategoryType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLMainCategoryType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

function TXMLMainCategoryType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLMainCategoryType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLMainCategoryType.Get_Subcategories: IXMLSubcategoriesType;
begin
  Result := ChildNodes['Subcategories'] as IXMLSubcategoriesType;
end;

{ TXMLMainCategoryTypeList }

function TXMLMainCategoryTypeList.Add: IXMLMainCategoryType;
begin
  Result := AddItem(-1) as IXMLMainCategoryType;
end;

function TXMLMainCategoryTypeList.Insert(const Index: Integer): IXMLMainCategoryType;
begin
  Result := AddItem(Index) as IXMLMainCategoryType;
end;
function TXMLMainCategoryTypeList.Get_Item(Index: Integer): IXMLMainCategoryType;
begin
  Result := List[Index] as IXMLMainCategoryType;
end;

{ TXMLSubcategoriesType }

procedure TXMLSubcategoriesType.AfterConstruction;
begin
  RegisterChildNode('Subcategory', TXMLSubcategoryType);
  ItemTag := 'Subcategory';
  ItemInterface := IXMLSubcategoryType;
  inherited;
end;

function TXMLSubcategoriesType.Get_Subcategory(Index: Integer): IXMLSubcategoryType;
begin
  Result := List[Index] as IXMLSubcategoryType;
end;

function TXMLSubcategoriesType.Add: IXMLSubcategoryType;
begin
  Result := AddItem(-1) as IXMLSubcategoryType;
end;

function TXMLSubcategoriesType.Insert(const Index: Integer): IXMLSubcategoryType;
begin
  Result := AddItem(Index) as IXMLSubcategoryType;
end;

{ TXMLSubcategoryType }

function TXMLSubcategoryType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLSubcategoryType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

end. 