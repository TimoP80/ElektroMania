
{*****************************************************************************}
{                                                                             }
{                              XML Data Binding                               }
{                                                                             }
{         Generated on: 10.5.2008 1:56:44                                     }
{       Generated from: C:\CodeProjects\ElektroMania\data\XML\countries.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\XML\countries.xdb   }
{                                                                             }
{*****************************************************************************}

unit countries;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLCountriesType = interface;
  IXMLCountryType = interface;
  IXMLCityType = interface;

{ IXMLCountriesType }

  IXMLCountriesType = interface(IXMLNodeCollection)
    ['{4D9414BA-0256-4BCB-82B6-6B55135AA91C}']
    { Property Accessors }
    function Get_Country(Index: Integer): IXMLCountryType;
    { Methods & Properties }
    function Add: IXMLCountryType;
    function Insert(const Index: Integer): IXMLCountryType;
    property Country[Index: Integer]: IXMLCountryType read Get_Country; default;
  end;

{ IXMLCountryType }

  IXMLCountryType = interface(IXMLNodeCollection)
    ['{41B9D2CA-A927-49C6-AA73-8E83A75FD676}']
    { Property Accessors }
    function Get_Total_population: Int64;
    function Get_Shortcode: WideString;
    function Get_Name: WideString;
    function Get_Lastnamesid: WideString;
    function Get_Countryid: WideString;
    function Get_Has_states: Integer;
    function Get_City(Index: Integer): IXMLCityType;
    procedure Set_Total_population(Value: Int64);
    procedure Set_Shortcode(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_Lastnamesid(Value: WideString);
    procedure Set_Countryid(Value: WideString);
    procedure Set_Has_states(Value: Integer);
    { Methods & Properties }
    function Add: IXMLCityType;
    function Insert(const Index: Integer): IXMLCityType;
    property Total_population: Int64 read Get_Total_population write Set_Total_population;
    property Shortcode: WideString read Get_Shortcode write Set_Shortcode;
    property Name: WideString read Get_Name write Set_Name;
    property Lastnamesid: WideString read Get_Lastnamesid write Set_Lastnamesid;
    property Countryid: WideString read Get_Countryid write Set_Countryid;
    property Has_states: Integer read Get_Has_states write Set_Has_states;
    property City[Index: Integer]: IXMLCityType read Get_City; default;
  end;

{ IXMLCityType }

  IXMLCityType = interface(IXMLNode)
    ['{E6B323B3-072B-47A8-B967-8FD1296EA5E2}']
    { Property Accessors }
    function Get_State: WideString;
    function Get_Id: WideString;
    function Get_Population: Integer;
    procedure Set_State(Value: WideString);
    procedure Set_Id(Value: WideString);
    procedure Set_Population(Value: Integer);
    { Methods & Properties }
    property State: WideString read Get_State write Set_State;
    property Id: WideString read Get_Id write Set_Id;
    property Population: Integer read Get_Population write Set_Population;
  end;

{ Forward Decls }

  TXMLCountriesType = class;
  TXMLCountryType = class;
  TXMLCityType = class;

{ TXMLCountriesType }

  TXMLCountriesType = class(TXMLNodeCollection, IXMLCountriesType)
  protected
    { IXMLCountriesType }
    function Get_Country(Index: Integer): IXMLCountryType;
    function Add: IXMLCountryType;
    function Insert(const Index: Integer): IXMLCountryType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCountryType }

  TXMLCountryType = class(TXMLNodeCollection, IXMLCountryType)
  protected
    { IXMLCountryType }
    function Get_Total_population: Int64;
    function Get_Shortcode: WideString;
    function Get_Name: WideString;
    function Get_Lastnamesid: WideString;
    function Get_Countryid: WideString;
    function Get_Has_states: Integer;
    function Get_City(Index: Integer): IXMLCityType;
    procedure Set_Total_population(Value: Int64);
    procedure Set_Shortcode(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_Lastnamesid(Value: WideString);
    procedure Set_Countryid(Value: WideString);
    procedure Set_Has_states(Value: Integer);
    function Add: IXMLCityType;
    function Insert(const Index: Integer): IXMLCityType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCityType }

  TXMLCityType = class(TXMLNode, IXMLCityType)
  protected
    { IXMLCityType }
    function Get_State: WideString;
    function Get_Id: WideString;
    function Get_Population: Integer;
    procedure Set_State(Value: WideString);
    procedure Set_Id(Value: WideString);
    procedure Set_Population(Value: Integer);
  end;

{ Global Functions }

function GetCountries(Doc: IXMLDocument): IXMLCountriesType;
function LoadCountries(const FileName: WideString): IXMLCountriesType;
function NewCountries: IXMLCountriesType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetCountries(Doc: IXMLDocument): IXMLCountriesType;
begin
  Result := Doc.GetDocBinding('Countries', TXMLCountriesType, TargetNamespace) as IXMLCountriesType;
end;

function LoadCountries(const FileName: WideString): IXMLCountriesType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('Countries', TXMLCountriesType, TargetNamespace) as IXMLCountriesType;
end;

function NewCountries: IXMLCountriesType;
begin
  Result := NewXMLDocument.GetDocBinding('Countries', TXMLCountriesType, TargetNamespace) as IXMLCountriesType;
end;

{ TXMLCountriesType }

procedure TXMLCountriesType.AfterConstruction;
begin
  RegisterChildNode('Country', TXMLCountryType);
  ItemTag := 'Country';
  ItemInterface := IXMLCountryType;
  inherited;
end;

function TXMLCountriesType.Get_Country(Index: Integer): IXMLCountryType;
begin
  Result := List[Index] as IXMLCountryType;
end;

function TXMLCountriesType.Add: IXMLCountryType;
begin
  Result := AddItem(-1) as IXMLCountryType;
end;

function TXMLCountriesType.Insert(const Index: Integer): IXMLCountryType;
begin
  Result := AddItem(Index) as IXMLCountryType;
end;

{ TXMLCountryType }

procedure TXMLCountryType.AfterConstruction;
begin
  RegisterChildNode('City', TXMLCityType);
  ItemTag := 'City';
  ItemInterface := IXMLCityType;
  inherited;
end;

function TXMLCountryType.Get_Total_population: Int64;
begin
  Result := AttributeNodes['total_population'].NodeValue;
end;

procedure TXMLCountryType.Set_Total_population(Value: Int64);
begin
  SetAttribute('total_population', Value);
end;

function TXMLCountryType.Get_Shortcode: WideString;
begin
  Result := AttributeNodes['shortcode'].Text;
end;

procedure TXMLCountryType.Set_Shortcode(Value: WideString);
begin
  SetAttribute('shortcode', Value);
end;

function TXMLCountryType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLCountryType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLCountryType.Get_Lastnamesid: WideString;
begin
  Result := AttributeNodes['lastnamesid'].Text;
end;

procedure TXMLCountryType.Set_Lastnamesid(Value: WideString);
begin
  SetAttribute('lastnamesid', Value);
end;

function TXMLCountryType.Get_Countryid: WideString;
begin
  Result := AttributeNodes['countryid'].Text;
end;

procedure TXMLCountryType.Set_Countryid(Value: WideString);
begin
  SetAttribute('countryid', Value);
end;

function TXMLCountryType.Get_Has_states: Integer;
begin
  Result := AttributeNodes['has_states'].NodeValue;
end;

procedure TXMLCountryType.Set_Has_states(Value: Integer);
begin
  SetAttribute('has_states', Value);
end;

function TXMLCountryType.Get_City(Index: Integer): IXMLCityType;
begin
  Result := List[Index] as IXMLCityType;
end;

function TXMLCountryType.Add: IXMLCityType;
begin
  Result := AddItem(-1) as IXMLCityType;
end;

function TXMLCountryType.Insert(const Index: Integer): IXMLCityType;
begin
  Result := AddItem(Index) as IXMLCityType;
end;

{ TXMLCityType }

function TXMLCityType.Get_State: WideString;
begin
  Result := AttributeNodes['state'].Text;
end;

procedure TXMLCityType.Set_State(Value: WideString);
begin
  SetAttribute('state', Value);
end;

function TXMLCityType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLCityType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

function TXMLCityType.Get_Population: Integer;
begin
  Result := AttributeNodes['population'].NodeValue;
end;

procedure TXMLCityType.Set_Population(Value: Integer);
begin
  SetAttribute('population', Value);
end;

end. 