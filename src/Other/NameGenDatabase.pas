
{**********************************************************************************}
{                                                                                  }
{                                 XML Data Binding                                 }
{                                                                                  }
{         Generated on: 30.8.2007 14:26:04                                         }
{       Generated from: C:\CodeProjects\SuperstarDJ\data\XML\NameGenDatabase.xml   }
{   Settings stored in: C:\CodeProjects\SuperstarDJ\data\XML\NameGenDatabase.xdb   }
{                                                                                  }
{**********************************************************************************}

unit NameGenDatabase;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLNameDataBaseType = interface;
  IXMLGroupType = interface;

{ IXMLNameDataBaseType }

  IXMLNameDataBaseType = interface(IXMLNodeCollection)
    ['{7BA555FB-41C7-4FD1-B065-46041C4F140E}']
    { Property Accessors }
    function Get_Group(Index: Integer): IXMLGroupType;
    { Methods & Properties }
    function Add: IXMLGroupType;
    function Insert(const Index: Integer): IXMLGroupType;
    property Group[Index: Integer]: IXMLGroupType read Get_Group; default;
  end;

{ IXMLGroupType }

  IXMLGroupType = interface(IXMLNodeCollection)
    ['{398113A1-9558-40BF-A884-9317E6A6BA00}']
    { Property Accessors }
    function Get_Lang_id: WideString;
    function Get_Gender: WideString;
    function Get_Type_: WideString;
    function Get_Data(Index: Integer): WideString;
    procedure Set_Lang_id(Value: WideString);
    procedure Set_Gender(Value: WideString);
    procedure Set_Type_(Value: WideString);
    { Methods & Properties }
    function Add(const Data: WideString): IXMLNode;
    function Insert(const Index: Integer; const Data: WideString): IXMLNode;
    property Lang_id: WideString read Get_Lang_id write Set_Lang_id;
    property Gender: WideString read Get_Gender write Set_Gender;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Data[Index: Integer]: WideString read Get_Data; default;
  end;

{ Forward Decls }

  TXMLNameDataBaseType = class;
  TXMLGroupType = class;

{ TXMLNameDataBaseType }

  TXMLNameDataBaseType = class(TXMLNodeCollection, IXMLNameDataBaseType)
  protected
    { IXMLNameDataBaseType }
    function Get_Group(Index: Integer): IXMLGroupType;
    function Add: IXMLGroupType;
    function Insert(const Index: Integer): IXMLGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGroupType }

  TXMLGroupType = class(TXMLNodeCollection, IXMLGroupType)
  protected
    { IXMLGroupType }
    function Get_Lang_id: WideString;
    function Get_Gender: WideString;
    function Get_Type_: WideString;
    function Get_Data(Index: Integer): WideString;
    procedure Set_Lang_id(Value: WideString);
    procedure Set_Gender(Value: WideString);
    procedure Set_Type_(Value: WideString);
    function Add(const Data: WideString): IXMLNode;
    function Insert(const Index: Integer; const Data: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetNameDataBase(Doc: IXMLDocument): IXMLNameDataBaseType;
function LoadNameDataBase(const FileName: WideString): IXMLNameDataBaseType;
function NewNameDataBase: IXMLNameDataBaseType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetNameDataBase(Doc: IXMLDocument): IXMLNameDataBaseType;
begin
  Result := Doc.GetDocBinding('NameDataBase', TXMLNameDataBaseType, TargetNamespace) as IXMLNameDataBaseType;
end;

function LoadNameDataBase(const FileName: WideString): IXMLNameDataBaseType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('NameDataBase', TXMLNameDataBaseType, TargetNamespace) as IXMLNameDataBaseType;
end;

function NewNameDataBase: IXMLNameDataBaseType;
begin
  Result := NewXMLDocument.GetDocBinding('NameDataBase', TXMLNameDataBaseType, TargetNamespace) as IXMLNameDataBaseType;
end;

{ TXMLNameDataBaseType }

procedure TXMLNameDataBaseType.AfterConstruction;
begin
  RegisterChildNode('group', TXMLGroupType);
  ItemTag := 'group';
  ItemInterface := IXMLGroupType;
  inherited;
end;

function TXMLNameDataBaseType.Get_Group(Index: Integer): IXMLGroupType;
begin
  Result := List[Index] as IXMLGroupType;
end;

function TXMLNameDataBaseType.Add: IXMLGroupType;
begin
  Result := AddItem(-1) as IXMLGroupType;
end;

function TXMLNameDataBaseType.Insert(const Index: Integer): IXMLGroupType;
begin
  Result := AddItem(Index) as IXMLGroupType;
end;

{ TXMLGroupType }

procedure TXMLGroupType.AfterConstruction;
begin
  ItemTag := 'data';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLGroupType.Get_Lang_id: WideString;
begin
  Result := AttributeNodes['lang_id'].Text;
end;

procedure TXMLGroupType.Set_Lang_id(Value: WideString);
begin
  SetAttribute('lang_id', Value);
end;

function TXMLGroupType.Get_Gender: WideString;
begin
  Result := AttributeNodes['gender'].Text;
end;

procedure TXMLGroupType.Set_Gender(Value: WideString);
begin
  SetAttribute('gender', Value);
end;

function TXMLGroupType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLGroupType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLGroupType.Get_Data(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLGroupType.Add(const Data: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Data;
end;

function TXMLGroupType.Insert(const Index: Integer; const Data: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Data;
end;

end. 