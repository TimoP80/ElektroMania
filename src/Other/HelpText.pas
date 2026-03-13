
{*******************************************************************************}
{                                                                               }
{                               XML Data Binding                                }
{                                                                               }
{         Generated on: 7.12.2007 9:33:46                                       }
{       Generated from: C:\CodeProjects\ElektroMania\data\TextDB\HelpText.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\TextDB\HelpText.xdb   }
{                                                                               }
{*******************************************************************************}

unit HelpText;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLTextDBType = interface;
  IXMLStaticTextDBType = interface;
  IXMLStaticTextType = interface;
  IXMLRandomTextDBType = interface;
  IXMLRandomTextType = interface;
  IXMLRandomTextTypeList = interface;

{ IXMLTextDBType }

  IXMLTextDBType = interface(IXMLNode)
    ['{EC95D9D9-B750-4F01-AA2C-64BDBBE08175}']
    { Property Accessors }
    function Get_Version: WideString;
    function Get_Creator: WideString;
    function Get_StaticTextDB: IXMLStaticTextDBType;
    function Get_RandomTextDB: IXMLRandomTextDBType;
    procedure Set_Version(Value: WideString);
    procedure Set_Creator(Value: WideString);
    { Methods & Properties }
    property Version: WideString read Get_Version write Set_Version;
    property Creator: WideString read Get_Creator write Set_Creator;
    property StaticTextDB: IXMLStaticTextDBType read Get_StaticTextDB;
    property RandomTextDB: IXMLRandomTextDBType read Get_RandomTextDB;
  end;

{ IXMLStaticTextDBType }

  IXMLStaticTextDBType = interface(IXMLNodeCollection)
    ['{F729A60A-FEBF-4BD6-8F7D-76E47009CB13}']
    { Property Accessors }
    function Get_StaticText(Index: Integer): IXMLStaticTextType;
    { Methods & Properties }
    function Add: IXMLStaticTextType;
    function Insert(const Index: Integer): IXMLStaticTextType;
    property StaticText[Index: Integer]: IXMLStaticTextType read Get_StaticText; default;
  end;

{ IXMLStaticTextType }

  IXMLStaticTextType = interface(IXMLNode)
    ['{FA425356-9A03-4772-BBD0-42F6EAE58F32}']
    { Property Accessors }
    function Get_Id: WideString;
    procedure Set_Id(Value: WideString);
    { Methods & Properties }
    property Id: WideString read Get_Id write Set_Id;
  end;

{ IXMLRandomTextDBType }

  IXMLRandomTextDBType = interface(IXMLNodeCollection)
    ['{A4883872-8092-4BA2-99CE-B3F204E97344}']
    { Property Accessors }
    function Get_RandomText(Index: Integer): IXMLRandomTextType;
    { Methods & Properties }
    function Add: IXMLRandomTextType;
    function Insert(const Index: Integer): IXMLRandomTextType;
    property RandomText[Index: Integer]: IXMLRandomTextType read Get_RandomText; default;
  end;

{ IXMLRandomTextType }

  IXMLRandomTextType = interface(IXMLNodeCollection)
    ['{40369D3D-F521-4935-BB4D-6E60BB5A3419}']
    { Property Accessors }
    function Get_Id: WideString;
    function Get_RandomString(Index: Integer): WideString;
    procedure Set_Id(Value: WideString);
    { Methods & Properties }
    function Add(const RandomString: WideString): IXMLNode;
    function Insert(const Index: Integer; const RandomString: WideString): IXMLNode;
    property Id: WideString read Get_Id write Set_Id;
    property RandomString[Index: Integer]: WideString read Get_RandomString; default;
  end;

{ IXMLRandomTextTypeList }

  IXMLRandomTextTypeList = interface(IXMLNodeCollection)
    ['{2FBF3728-2C2A-49D4-8D52-86924E52395F}']
    { Methods & Properties }
    function Add: IXMLRandomTextType;
    function Insert(const Index: Integer): IXMLRandomTextType;
    function Get_Item(Index: Integer): IXMLRandomTextType;
    property Items[Index: Integer]: IXMLRandomTextType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLTextDBType = class;
  TXMLStaticTextDBType = class;
  TXMLStaticTextType = class;
  TXMLRandomTextDBType = class;
  TXMLRandomTextType = class;
  TXMLRandomTextTypeList = class;

{ TXMLTextDBType }

  TXMLTextDBType = class(TXMLNode, IXMLTextDBType)
  protected
    { IXMLTextDBType }
    function Get_Version: WideString;
    function Get_Creator: WideString;
    function Get_StaticTextDB: IXMLStaticTextDBType;
    function Get_RandomTextDB: IXMLRandomTextDBType;
    procedure Set_Version(Value: WideString);
    procedure Set_Creator(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLStaticTextDBType }

  TXMLStaticTextDBType = class(TXMLNodeCollection, IXMLStaticTextDBType)
  protected
    { IXMLStaticTextDBType }
    function Get_StaticText(Index: Integer): IXMLStaticTextType;
    function Add: IXMLStaticTextType;
    function Insert(const Index: Integer): IXMLStaticTextType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLStaticTextType }

  TXMLStaticTextType = class(TXMLNode, IXMLStaticTextType)
  protected
    { IXMLStaticTextType }
    function Get_Id: WideString;
    procedure Set_Id(Value: WideString);
  end;

{ TXMLRandomTextDBType }

  TXMLRandomTextDBType = class(TXMLNodeCollection, IXMLRandomTextDBType)
  protected
    { IXMLRandomTextDBType }
    function Get_RandomText(Index: Integer): IXMLRandomTextType;
    function Add: IXMLRandomTextType;
    function Insert(const Index: Integer): IXMLRandomTextType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRandomTextType }

  TXMLRandomTextType = class(TXMLNodeCollection, IXMLRandomTextType)
  protected
    { IXMLRandomTextType }
    function Get_Id: WideString;
    function Get_RandomString(Index: Integer): WideString;
    procedure Set_Id(Value: WideString);
    function Add(const RandomString: WideString): IXMLNode;
    function Insert(const Index: Integer; const RandomString: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRandomTextTypeList }

  TXMLRandomTextTypeList = class(TXMLNodeCollection, IXMLRandomTextTypeList)
  protected
    { IXMLRandomTextTypeList }
    function Add: IXMLRandomTextType;
    function Insert(const Index: Integer): IXMLRandomTextType;
    function Get_Item(Index: Integer): IXMLRandomTextType;
  end;

{ Global Functions }

function GetTextDB(Doc: IXMLDocument): IXMLTextDBType;
function LoadTextDB(const FileName: WideString): IXMLTextDBType;
function NewTextDB: IXMLTextDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetTextDB(Doc: IXMLDocument): IXMLTextDBType;
begin
  Result := Doc.GetDocBinding('TextDB', TXMLTextDBType, TargetNamespace) as IXMLTextDBType;
end;

function LoadTextDB(const FileName: WideString): IXMLTextDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('TextDB', TXMLTextDBType, TargetNamespace) as IXMLTextDBType;

  end;

function NewTextDB: IXMLTextDBType;
begin
  Result := NewXMLDocument.GetDocBinding('TextDB', TXMLTextDBType, TargetNamespace) as IXMLTextDBType;
end;

{ TXMLTextDBType }

procedure TXMLTextDBType.AfterConstruction;
begin
  RegisterChildNode('StaticTextDB', TXMLStaticTextDBType);
  RegisterChildNode('RandomTextDB', TXMLRandomTextDBType);
  inherited;
end;

function TXMLTextDBType.Get_Version: WideString;
begin
  Result := AttributeNodes['version'].Text;
end;

procedure TXMLTextDBType.Set_Version(Value: WideString);
begin
  SetAttribute('version', Value);
end;

function TXMLTextDBType.Get_Creator: WideString;
begin
  Result := AttributeNodes['creator'].Text;
end;

procedure TXMLTextDBType.Set_Creator(Value: WideString);
begin
  SetAttribute('creator', Value);
end;

function TXMLTextDBType.Get_StaticTextDB: IXMLStaticTextDBType;
begin
  Result := ChildNodes['StaticTextDB'] as IXMLStaticTextDBType;
end;

function TXMLTextDBType.Get_RandomTextDB: IXMLRandomTextDBType;
begin
  Result := ChildNodes['RandomTextDB'] as IXMLRandomTextDBType;
end;

{ TXMLStaticTextDBType }

procedure TXMLStaticTextDBType.AfterConstruction;
begin
  RegisterChildNode('StaticText', TXMLStaticTextType);
  ItemTag := 'StaticText';
  ItemInterface := IXMLStaticTextType;
  inherited;
end;

function TXMLStaticTextDBType.Get_StaticText(Index: Integer): IXMLStaticTextType;
begin
  Result := List[Index] as IXMLStaticTextType;
end;

function TXMLStaticTextDBType.Add: IXMLStaticTextType;
begin
  Result := AddItem(-1) as IXMLStaticTextType;
end;

function TXMLStaticTextDBType.Insert(const Index: Integer): IXMLStaticTextType;
begin
  Result := AddItem(Index) as IXMLStaticTextType;
end;

{ TXMLStaticTextType }

function TXMLStaticTextType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLStaticTextType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

{ TXMLRandomTextDBType }

procedure TXMLRandomTextDBType.AfterConstruction;
begin
  RegisterChildNode('RandomText', TXMLRandomTextType);
  ItemTag := 'RandomText';
  ItemInterface := IXMLRandomTextType;
  inherited;
end;

function TXMLRandomTextDBType.Get_RandomText(Index: Integer): IXMLRandomTextType;
begin
  Result := List[Index] as IXMLRandomTextType;
end;

function TXMLRandomTextDBType.Add: IXMLRandomTextType;
begin
  Result := AddItem(-1) as IXMLRandomTextType;
end;

function TXMLRandomTextDBType.Insert(const Index: Integer): IXMLRandomTextType;
begin
  Result := AddItem(Index) as IXMLRandomTextType;
end;

{ TXMLRandomTextType }

procedure TXMLRandomTextType.AfterConstruction;
begin
  ItemTag := 'RandomString';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLRandomTextType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLRandomTextType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

function TXMLRandomTextType.Get_RandomString(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLRandomTextType.Add(const RandomString: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := RandomString;
end;

function TXMLRandomTextType.Insert(const Index: Integer; const RandomString: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := RandomString;
end;

{ TXMLRandomTextTypeList }

function TXMLRandomTextTypeList.Add: IXMLRandomTextType;
begin
  Result := AddItem(-1) as IXMLRandomTextType;
end;

function TXMLRandomTextTypeList.Insert(const Index: Integer): IXMLRandomTextType;
begin
  Result := AddItem(Index) as IXMLRandomTextType;
end;
function TXMLRandomTextTypeList.Get_Item(Index: Integer): IXMLRandomTextType;
begin
  Result := List[Index] as IXMLRandomTextType;
end;

end. 