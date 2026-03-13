
{*************************************************************************************}
{                                                                                     }
{                                  XML Data Binding                                   }
{                                                                                     }
{         Generated on: 7.9.2007 16:45:20                                             }
{       Generated from: C:\CodeProjects\SuperstarDJ\data\XML\artistnames_random.xml   }
{   Settings stored in: C:\CodeProjects\SuperstarDJ\data\XML\artistnames_random.xdb   }
{                                                                                     }
{*************************************************************************************}

unit artistnames_random;

interface

uses xmldom, XMLDoc, XMLIntf;

type

{ Forward Decls }

  IXMLRandomArtistNamesType = interface;
  IXMLNameGroupType = interface;
  IXMLNameGroupTypeList = interface;
  IXMLNameType = interface;

{ IXMLRandomArtistNamesType }

  IXMLRandomArtistNamesType = interface(IXMLNodeCollection)
    ['{F26B8102-4E8F-44FF-887E-E3F841738CC5}']
    { Property Accessors }
    function Get_NameGroup(Index: Integer): IXMLNameGroupType;
    { Methods & Properties }
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
    property NameGroup[Index: Integer]: IXMLNameGroupType read Get_NameGroup; default;
  end;

{ IXMLNameGroupType }

  IXMLNameGroupType = interface(IXMLNodeCollection)
    ['{88B99A9D-841A-4273-89C1-5057B3852B53}']
    { Property Accessors }
    function Get_Genre: WideString;
    function Get_Name(Index: Integer): IXMLNameType;
    procedure Set_Genre(Value: WideString);
    { Methods & Properties }
    function Add: IXMLNameType;
    function Insert(const Index: Integer): IXMLNameType;
    property Genre: WideString read Get_Genre write Set_Genre;
    property Name[Index: Integer]: IXMLNameType read Get_Name; default;
  end;

{ IXMLNameGroupTypeList }

  IXMLNameGroupTypeList = interface(IXMLNodeCollection)
    ['{84485419-B292-48C9-8EF4-BF4F3D0014AD}']
    { Methods & Properties }
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
    function Get_Item(Index: Integer): IXMLNameGroupType;
    property Items[Index: Integer]: IXMLNameGroupType read Get_Item; default;
  end;

{ IXMLNameType }

  IXMLNameType = interface(IXMLNode)
    ['{9EA4B13B-373E-4731-8F2C-AC53DD97338B}']
    { Property Accessors }
    function Get_Gender_restriction: WideString;
    function Get_Subgenre_restrict: Integer;
    function Get_Subgenre: WideString;
    function Get_Country_restrict: Integer;
    function Get_Country: WideString;
    procedure Set_Gender_restriction(Value: WideString);
    procedure Set_Subgenre_restrict(Value: Integer);
    procedure Set_Subgenre(Value: WideString);
    procedure Set_Country_restrict(Value: Integer);
    procedure Set_Country(Value: WideString);
    { Methods & Properties }
    property Gender_restriction: WideString read Get_Gender_restriction write Set_Gender_restriction;
    property Subgenre_restrict: Integer read Get_Subgenre_restrict write Set_Subgenre_restrict;
    property Subgenre: WideString read Get_Subgenre write Set_Subgenre;
    property Country_restrict: Integer read Get_Country_restrict write Set_Country_restrict;
    property Country: WideString read Get_Country write Set_Country;
  end;

{ Forward Decls }

  TXMLRandomArtistNamesType = class;
  TXMLNameGroupType = class;
  TXMLNameGroupTypeList = class;
  TXMLNameType = class;

{ TXMLRandomArtistNamesType }

  TXMLRandomArtistNamesType = class(TXMLNodeCollection, IXMLRandomArtistNamesType)
  protected
    { IXMLRandomArtistNamesType }
    function Get_NameGroup(Index: Integer): IXMLNameGroupType;
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNameGroupType }

  TXMLNameGroupType = class(TXMLNodeCollection, IXMLNameGroupType)
  protected
    { IXMLNameGroupType }
    function Get_Genre: WideString;
    function Get_Name(Index: Integer): IXMLNameType;
    procedure Set_Genre(Value: WideString);
    function Add: IXMLNameType;
    function Insert(const Index: Integer): IXMLNameType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNameGroupTypeList }

  TXMLNameGroupTypeList = class(TXMLNodeCollection, IXMLNameGroupTypeList)
  protected
    { IXMLNameGroupTypeList }
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
    function Get_Item(Index: Integer): IXMLNameGroupType;
  end;

{ TXMLNameType }

  TXMLNameType = class(TXMLNode, IXMLNameType)
  protected
    { IXMLNameType }
    function Get_Gender_restriction: WideString;
    function Get_Subgenre_restrict: Integer;
    function Get_Subgenre: WideString;
    function Get_Country_restrict: Integer;
    function Get_Country: WideString;
    procedure Set_Gender_restriction(Value: WideString);
    procedure Set_Subgenre_restrict(Value: Integer);
    procedure Set_Subgenre(Value: WideString);
    procedure Set_Country_restrict(Value: Integer);
    procedure Set_Country(Value: WideString);
  end;

{ Global Functions }

function GetRandomArtistNames(Doc: IXMLDocument): IXMLRandomArtistNamesType;
function LoadRandomArtistNames(const FileName: WideString): IXMLRandomArtistNamesType;
function NewRandomArtistNames: IXMLRandomArtistNamesType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetRandomArtistNames(Doc: IXMLDocument): IXMLRandomArtistNamesType;
begin
  Result := Doc.GetDocBinding('RandomArtistNames', TXMLRandomArtistNamesType, TargetNamespace) as IXMLRandomArtistNamesType;
end;

function LoadRandomArtistNames(const FileName: WideString): IXMLRandomArtistNamesType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('RandomArtistNames', TXMLRandomArtistNamesType, TargetNamespace) as IXMLRandomArtistNamesType;
end;

function NewRandomArtistNames: IXMLRandomArtistNamesType;
begin
  Result := NewXMLDocument.GetDocBinding('RandomArtistNames', TXMLRandomArtistNamesType, TargetNamespace) as IXMLRandomArtistNamesType;
end;

{ TXMLRandomArtistNamesType }

procedure TXMLRandomArtistNamesType.AfterConstruction;
begin
  RegisterChildNode('NameGroup', TXMLNameGroupType);
  ItemTag := 'NameGroup';
  ItemInterface := IXMLNameGroupType;
  inherited;
end;

function TXMLRandomArtistNamesType.Get_NameGroup(Index: Integer): IXMLNameGroupType;
begin
  Result := List[Index] as IXMLNameGroupType;
end;

function TXMLRandomArtistNamesType.Add: IXMLNameGroupType;
begin
  Result := AddItem(-1) as IXMLNameGroupType;
end;

function TXMLRandomArtistNamesType.Insert(const Index: Integer): IXMLNameGroupType;
begin
  Result := AddItem(Index) as IXMLNameGroupType;
end;

{ TXMLNameGroupType }

procedure TXMLNameGroupType.AfterConstruction;
begin
  RegisterChildNode('name', TXMLNameType);
  ItemTag := 'name';
  ItemInterface := IXMLNameType;
  inherited;
end;

function TXMLNameGroupType.Get_Genre: WideString;
begin
  Result := AttributeNodes['genre'].Text;
end;

procedure TXMLNameGroupType.Set_Genre(Value: WideString);
begin
  SetAttribute('genre', Value);
end;

function TXMLNameGroupType.Get_Name(Index: Integer): IXMLNameType;
begin
  Result := List[Index] as IXMLNameType;
end;

function TXMLNameGroupType.Add: IXMLNameType;
begin
  Result := AddItem(-1) as IXMLNameType;
end;

function TXMLNameGroupType.Insert(const Index: Integer): IXMLNameType;
begin
  Result := AddItem(Index) as IXMLNameType;
end;

{ TXMLNameGroupTypeList }

function TXMLNameGroupTypeList.Add: IXMLNameGroupType;
begin
  Result := AddItem(-1) as IXMLNameGroupType;
end;

function TXMLNameGroupTypeList.Insert(const Index: Integer): IXMLNameGroupType;
begin
  Result := AddItem(Index) as IXMLNameGroupType;
end;
function TXMLNameGroupTypeList.Get_Item(Index: Integer): IXMLNameGroupType;
begin
  Result := List[Index] as IXMLNameGroupType;
end;

{ TXMLNameType }

function TXMLNameType.Get_Gender_restriction: WideString;
begin
  Result := AttributeNodes['gender_restriction'].Text;
end;

procedure TXMLNameType.Set_Gender_restriction(Value: WideString);
begin
  SetAttribute('gender_restriction', Value);
end;

function TXMLNameType.Get_Subgenre_restrict: Integer;
begin
  Result := AttributeNodes['subgenre_restrict'].NodeValue;
end;

procedure TXMLNameType.Set_Subgenre_restrict(Value: Integer);
begin
  SetAttribute('subgenre_restrict', Value);
end;

function TXMLNameType.Get_Subgenre: WideString;
begin
  Result := AttributeNodes['subgenre'].Text;
end;

procedure TXMLNameType.Set_Subgenre(Value: WideString);
begin
  SetAttribute('subgenre', Value);
end;

function TXMLNameType.Get_Country_restrict: Integer;
begin
  Result := AttributeNodes['country_restrict'].NodeValue;
end;

procedure TXMLNameType.Set_Country_restrict(Value: Integer);
begin
  SetAttribute('country_restrict', Value);
end;

function TXMLNameType.Get_Country: WideString;
begin
  Result := AttributeNodes['country'].Text;
end;

procedure TXMLNameType.Set_Country(Value: WideString);
begin
  SetAttribute('country', Value);
end;

end. 