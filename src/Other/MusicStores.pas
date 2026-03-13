
{************************************************************************************************}
{                                                                                                }
{                                        XML Data Binding                                        }
{                                                                                                }
{         Generated on: 13.7.2010 12:54:25                                                       }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\MusicShops\MusicStores.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\MusicShops\MusicStores.xdb   }
{                                                                                                }
{************************************************************************************************}

unit MusicStores;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLMusicStoresDBType = interface;
  IXMLStoreType = interface;
  IXMLDigitalFormatsType = interface;
  IXMLFormatType = interface;
  IXMLFoundersType = interface;
  IXMLAcceptGenresType = interface;
  IXMLMusicStockListType = interface;
  IXMLReleaseIDType = interface;

{ IXMLMusicStoresDBType }

  IXMLMusicStoresDBType = interface(IXMLNodeCollection)
    ['{01222F36-E6E9-498F-953C-FB7444104DA0}']
    { Property Accessors }
    function Get_Store(Index: Integer): IXMLStoreType;
    { Methods & Properties }
    function Add: IXMLStoreType;
    function Insert(const Index: Integer): IXMLStoreType;
    property Store[Index: Integer]: IXMLStoreType read Get_Store; default;
  end;

{ IXMLStoreType }

  IXMLStoreType = interface(IXMLNode)
    ['{9F97C4E1-596E-4C39-AFE4-3AFE6A502F63}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_MediaType: WideString;
    function Get_AllowAllGenres: Boolean;
    function Get_GenreFixed: Boolean;
    function Get_Established: WideString;
    function Get_DigitalFormats: IXMLDigitalFormatsType;
    function Get_Founders: IXMLFoundersType;
    function Get_AcceptGenres: IXMLAcceptGenresType;
    function Get_MSG_Established: WideString;
    function Get_MSG_OrderReceipt: WideString;
    function Get_MSG_NewsLetter: WideString;
    function Get_AboutUs: WideString;
    function Get_PhysicalCopyPriceMod: Extended;
    function Get_MaxShippingDays: Integer;
    function Get_PhysicalCopyShippingCost: Extended;
    function Get_MusicStockList: IXMLMusicStockListType;
    procedure Set_Name(Value: WideString);
    procedure Set_MediaType(Value: WideString);
    procedure Set_AllowAllGenres(Value: Boolean);
    procedure Set_GenreFixed(Value: Boolean);
    procedure Set_Established(Value: WideString);
    procedure Set_MSG_Established(Value: WideString);
    procedure Set_MSG_OrderReceipt(Value: WideString);
    procedure Set_MSG_NewsLetter(Value: WideString);
    procedure Set_AboutUs(Value: WideString);
    procedure Set_PhysicalCopyPriceMod(Value: Extended);
    procedure Set_MaxShippingDays(Value: Integer);
    procedure Set_PhysicalCopyShippingCost(Value: Extended);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property MediaType: WideString read Get_MediaType write Set_MediaType;
    property AllowAllGenres: Boolean read Get_AllowAllGenres write Set_AllowAllGenres;
    property GenreFixed: Boolean read Get_GenreFixed write Set_GenreFixed;
    property Established: WideString read Get_Established write Set_Established;
    property DigitalFormats: IXMLDigitalFormatsType read Get_DigitalFormats;
    property Founders: IXMLFoundersType read Get_Founders;
    property AcceptGenres: IXMLAcceptGenresType read Get_AcceptGenres;
    property MSG_Established: WideString read Get_MSG_Established write Set_MSG_Established;
    property MSG_OrderReceipt: WideString read Get_MSG_OrderReceipt write Set_MSG_OrderReceipt;
    property MSG_NewsLetter: WideString read Get_MSG_NewsLetter write Set_MSG_NewsLetter;
    property AboutUs: WideString read Get_AboutUs write Set_AboutUs;
    property PhysicalCopyPriceMod: Extended read Get_PhysicalCopyPriceMod write Set_PhysicalCopyPriceMod;
    property MaxShippingDays: Integer read Get_MaxShippingDays write Set_MaxShippingDays;
    property PhysicalCopyShippingCost: Extended read Get_PhysicalCopyShippingCost write Set_PhysicalCopyShippingCost;
    property MusicStockList: IXMLMusicStockListType read Get_MusicStockList;
  end;

{ IXMLDigitalFormatsType }

  IXMLDigitalFormatsType = interface(IXMLNodeCollection)
    ['{0FF6E9B9-417D-42D9-B892-10C23AD09379}']
    { Property Accessors }
    function Get_Format(Index: Integer): IXMLFormatType;
    { Methods & Properties }
    function Add: IXMLFormatType;
    function Insert(const Index: Integer): IXMLFormatType;
    property Format[Index: Integer]: IXMLFormatType read Get_Format; default;
  end;

{ IXMLFormatType }

  IXMLFormatType = interface(IXMLNode)
    ['{5046A275-7D5A-46DA-98F9-E1C10DA2C478}']
    { Property Accessors }
    function Get_Pricepertrack: Extended;
    procedure Set_Pricepertrack(Value: Extended);
    { Methods & Properties }
    property Pricepertrack: Extended read Get_Pricepertrack write Set_Pricepertrack;
  end;

{ IXMLFoundersType }

  IXMLFoundersType = interface(IXMLNodeCollection)
    ['{66A43B1D-1A02-4D01-A889-7622FB26F0A4}']
    { Property Accessors }
    function Get_Person(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Person: WideString): IXMLNode;
    function Insert(const Index: Integer; const Person: WideString): IXMLNode;
    property Person[Index: Integer]: WideString read Get_Person; default;
  end;

{ IXMLAcceptGenresType }

  IXMLAcceptGenresType = interface(IXMLNodeCollection)
    ['{23493B7D-B052-4F9D-BA92-357F075BC12D}']
    { Property Accessors }
    function Get_Accept(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Accept: WideString): IXMLNode;
    function Insert(const Index: Integer; const Accept: WideString): IXMLNode;
    property Accept[Index: Integer]: WideString read Get_Accept; default;
  end;

{ IXMLMusicStockListType }

  IXMLMusicStockListType = interface(IXMLNodeCollection)
    ['{DF9D052A-58E2-4B0A-8497-658ACBD389AB}']
    { Property Accessors }
    function Get_ReleaseID(Index: Integer): IXMLReleaseIDType;
    { Methods & Properties }
    function Add: IXMLReleaseIDType;
    function Insert(const Index: Integer): IXMLReleaseIDType;
    property ReleaseID[Index: Integer]: IXMLReleaseIDType read Get_ReleaseID; default;
  end;

{ IXMLReleaseIDType }

  IXMLReleaseIDType = interface(IXMLNode)
    ['{DAA06765-510E-4F5A-A936-AE045E0C56A2}']
    { Property Accessors }
    function Get_PhysicalCopies: Integer;
    function Get_NextRestockDate: WideString;
    function Get_PhysicalCopyPrice: Extended;
    procedure Set_PhysicalCopies(Value: Integer);
    procedure Set_NextRestockDate(Value: WideString);
    procedure Set_PhysicalCopyPrice(Value: Extended);
    { Methods & Properties }
    property PhysicalCopies: Integer read Get_PhysicalCopies write Set_PhysicalCopies;
    property NextRestockDate: WideString read Get_NextRestockDate write Set_NextRestockDate;
    property PhysicalCopyPrice: Extended read Get_PhysicalCopyPrice write Set_PhysicalCopyPrice;
  end;

{ Forward Decls }

  TXMLMusicStoresDBType = class;
  TXMLStoreType = class;
  TXMLDigitalFormatsType = class;
  TXMLFormatType = class;
  TXMLFoundersType = class;
  TXMLAcceptGenresType = class;
  TXMLMusicStockListType = class;
  TXMLReleaseIDType = class;

{ TXMLMusicStoresDBType }

  TXMLMusicStoresDBType = class(TXMLNodeCollection, IXMLMusicStoresDBType)
  protected
    { IXMLMusicStoresDBType }
    function Get_Store(Index: Integer): IXMLStoreType;
    function Add: IXMLStoreType;
    function Insert(const Index: Integer): IXMLStoreType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLStoreType }

  TXMLStoreType = class(TXMLNode, IXMLStoreType)
  protected
    { IXMLStoreType }
    function Get_Name: WideString;
    function Get_MediaType: WideString;
    function Get_AllowAllGenres: Boolean;
    function Get_GenreFixed: Boolean;
    function Get_Established: WideString;
    function Get_DigitalFormats: IXMLDigitalFormatsType;
    function Get_Founders: IXMLFoundersType;
    function Get_AcceptGenres: IXMLAcceptGenresType;
    function Get_MSG_Established: WideString;
    function Get_MSG_OrderReceipt: WideString;
    function Get_MSG_NewsLetter: WideString;
    function Get_AboutUs: WideString;
    function Get_PhysicalCopyPriceMod: Extended;
    function Get_MaxShippingDays: Integer;
    function Get_PhysicalCopyShippingCost: Extended;
    function Get_MusicStockList: IXMLMusicStockListType;
    procedure Set_Name(Value: WideString);
    procedure Set_MediaType(Value: WideString);
    procedure Set_AllowAllGenres(Value: Boolean);
    procedure Set_GenreFixed(Value: Boolean);
    procedure Set_Established(Value: WideString);
    procedure Set_MSG_Established(Value: WideString);
    procedure Set_MSG_OrderReceipt(Value: WideString);
    procedure Set_MSG_NewsLetter(Value: WideString);
    procedure Set_AboutUs(Value: WideString);
    procedure Set_PhysicalCopyPriceMod(Value: Extended);
    procedure Set_MaxShippingDays(Value: Integer);
    procedure Set_PhysicalCopyShippingCost(Value: Extended);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDigitalFormatsType }

  TXMLDigitalFormatsType = class(TXMLNodeCollection, IXMLDigitalFormatsType)
  protected
    { IXMLDigitalFormatsType }
    function Get_Format(Index: Integer): IXMLFormatType;
    function Add: IXMLFormatType;
    function Insert(const Index: Integer): IXMLFormatType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFormatType }

  TXMLFormatType = class(TXMLNode, IXMLFormatType)
  protected
    { IXMLFormatType }
    function Get_Pricepertrack: Extended;
    procedure Set_Pricepertrack(Value: Extended);
  end;

{ TXMLFoundersType }

  TXMLFoundersType = class(TXMLNodeCollection, IXMLFoundersType)
  protected
    { IXMLFoundersType }
    function Get_Person(Index: Integer): WideString;
    function Add(const Person: WideString): IXMLNode;
    function Insert(const Index: Integer; const Person: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAcceptGenresType }

  TXMLAcceptGenresType = class(TXMLNodeCollection, IXMLAcceptGenresType)
  protected
    { IXMLAcceptGenresType }
    function Get_Accept(Index: Integer): WideString;
    function Add(const Accept: WideString): IXMLNode;
    function Insert(const Index: Integer; const Accept: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMusicStockListType }

  TXMLMusicStockListType = class(TXMLNodeCollection, IXMLMusicStockListType)
  protected
    { IXMLMusicStockListType }
    function Get_ReleaseID(Index: Integer): IXMLReleaseIDType;
    function Add: IXMLReleaseIDType;
    function Insert(const Index: Integer): IXMLReleaseIDType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseIDType }

  TXMLReleaseIDType = class(TXMLNode, IXMLReleaseIDType)
  protected
    { IXMLReleaseIDType }
    function Get_PhysicalCopies: Integer;
    function Get_NextRestockDate: WideString;
    function Get_PhysicalCopyPrice: Extended;
    procedure Set_PhysicalCopies(Value: Integer);
    procedure Set_NextRestockDate(Value: WideString);
    procedure Set_PhysicalCopyPrice(Value: Extended);
  end;

{ Global Functions }

function GetMusicStoresDB(Doc: IXMLDocument): IXMLMusicStoresDBType;
function LoadMusicStoresDB(const FileName: WideString): IXMLMusicStoresDBType;
function NewMusicStoresDB: IXMLMusicStoresDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetMusicStoresDB(Doc: IXMLDocument): IXMLMusicStoresDBType;
begin
  Result := Doc.GetDocBinding('MusicStoresDB', TXMLMusicStoresDBType, TargetNamespace) as IXMLMusicStoresDBType;
end;

function LoadMusicStoresDB(const FileName: WideString): IXMLMusicStoresDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('MusicStoresDB', TXMLMusicStoresDBType, TargetNamespace) as IXMLMusicStoresDBType;
end;

function NewMusicStoresDB: IXMLMusicStoresDBType;
begin
  Result := NewXMLDocument.GetDocBinding('MusicStoresDB', TXMLMusicStoresDBType, TargetNamespace) as IXMLMusicStoresDBType;
end;

{ TXMLMusicStoresDBType }

procedure TXMLMusicStoresDBType.AfterConstruction;
begin
  RegisterChildNode('Store', TXMLStoreType);
  ItemTag := 'Store';
  ItemInterface := IXMLStoreType;
  inherited;
end;

function TXMLMusicStoresDBType.Get_Store(Index: Integer): IXMLStoreType;
begin
  Result := List[Index] as IXMLStoreType;
end;

function TXMLMusicStoresDBType.Add: IXMLStoreType;
begin
  Result := AddItem(-1) as IXMLStoreType;
end;

function TXMLMusicStoresDBType.Insert(const Index: Integer): IXMLStoreType;
begin
  Result := AddItem(Index) as IXMLStoreType;
end;

{ TXMLStoreType }

procedure TXMLStoreType.AfterConstruction;
begin
  RegisterChildNode('DigitalFormats', TXMLDigitalFormatsType);
  RegisterChildNode('Founders', TXMLFoundersType);
  RegisterChildNode('AcceptGenres', TXMLAcceptGenresType);
  RegisterChildNode('MusicStockList', TXMLMusicStockListType);
  inherited;
end;

function TXMLStoreType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLStoreType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLStoreType.Get_MediaType: WideString;
begin
  Result := ChildNodes['MediaType'].Text;
end;

procedure TXMLStoreType.Set_MediaType(Value: WideString);
begin
  ChildNodes['MediaType'].NodeValue := Value;
end;

function TXMLStoreType.Get_AllowAllGenres: Boolean;
begin
  Result := ChildNodes['AllowAllGenres'].NodeValue;
end;

procedure TXMLStoreType.Set_AllowAllGenres(Value: Boolean);
begin
  ChildNodes['AllowAllGenres'].NodeValue := Value;
end;

function TXMLStoreType.Get_GenreFixed: Boolean;
begin
  Result := ChildNodes['GenreFixed'].NodeValue;
end;

procedure TXMLStoreType.Set_GenreFixed(Value: Boolean);
begin
  ChildNodes['GenreFixed'].NodeValue := Value;
end;

function TXMLStoreType.Get_Established: WideString;
begin
  Result := ChildNodes['Established'].Text;
end;

procedure TXMLStoreType.Set_Established(Value: WideString);
begin
  ChildNodes['Established'].NodeValue := Value;
end;

function TXMLStoreType.Get_DigitalFormats: IXMLDigitalFormatsType;
begin
  Result := ChildNodes['DigitalFormats'] as IXMLDigitalFormatsType;
end;

function TXMLStoreType.Get_Founders: IXMLFoundersType;
begin
  Result := ChildNodes['Founders'] as IXMLFoundersType;
end;

function TXMLStoreType.Get_AcceptGenres: IXMLAcceptGenresType;
begin
  Result := ChildNodes['AcceptGenres'] as IXMLAcceptGenresType;
end;

function TXMLStoreType.Get_MSG_Established: WideString;
begin
  Result := ChildNodes['MSG_Established'].Text;
end;

procedure TXMLStoreType.Set_MSG_Established(Value: WideString);
begin
  ChildNodes['MSG_Established'].NodeValue := Value;
end;

function TXMLStoreType.Get_MSG_OrderReceipt: WideString;
begin
  Result := ChildNodes['MSG_OrderReceipt'].Text;
end;

procedure TXMLStoreType.Set_MSG_OrderReceipt(Value: WideString);
begin
  ChildNodes['MSG_OrderReceipt'].NodeValue := Value;
end;

function TXMLStoreType.Get_MSG_NewsLetter: WideString;
begin
  Result := ChildNodes['MSG_NewsLetter'].Text;
end;

procedure TXMLStoreType.Set_MSG_NewsLetter(Value: WideString);
begin
  ChildNodes['MSG_NewsLetter'].NodeValue := Value;
end;

function TXMLStoreType.Get_AboutUs: WideString;
begin
  Result := ChildNodes['AboutUs'].Text;
end;

procedure TXMLStoreType.Set_AboutUs(Value: WideString);
begin
  ChildNodes['AboutUs'].NodeValue := Value;
end;

function TXMLStoreType.Get_PhysicalCopyPriceMod: Extended;
begin
Result := ChildNodes['PhysicalCopyPriceMod'].NodeValue;
end;

procedure TXMLStoreType.Set_PhysicalCopyPriceMod(Value: Extended);
begin
  ChildNodes['PhysicalCopyPriceMod'].NodeValue := Value;
end;

function TXMLStoreType.Get_MaxShippingDays: Integer;
begin
  Result := ChildNodes['MaxShippingDays'].NodeValue;
end;

procedure TXMLStoreType.Set_MaxShippingDays(Value: Integer);
begin
  ChildNodes['MaxShippingDays'].NodeValue := Value;
end;

function TXMLStoreType.Get_PhysicalCopyShippingCost: Extended;
begin
  Result := ChildNodes['PhysicalCopyShippingCost'].NodeValue;
end;

procedure TXMLStoreType.Set_PhysicalCopyShippingCost(Value: Extended);
begin
  ChildNodes['PhysicalCopyShippingCost'].NodeValue := Value;
end;

function TXMLStoreType.Get_MusicStockList: IXMLMusicStockListType;
begin
  Result := ChildNodes['MusicStockList'] as IXMLMusicStockListType;
end;

{ TXMLDigitalFormatsType }

procedure TXMLDigitalFormatsType.AfterConstruction;
begin
  RegisterChildNode('Format', TXMLFormatType);
  ItemTag := 'Format';
  ItemInterface := IXMLFormatType;
  inherited;
end;

function TXMLDigitalFormatsType.Get_Format(Index: Integer): IXMLFormatType;
begin
  Result := List[Index] as IXMLFormatType;
end;

function TXMLDigitalFormatsType.Add: IXMLFormatType;
begin
  Result := AddItem(-1) as IXMLFormatType;
end;

function TXMLDigitalFormatsType.Insert(const Index: Integer): IXMLFormatType;
begin
  Result := AddItem(Index) as IXMLFormatType;
end;

{ TXMLFormatType }

function TXMLFormatType.Get_Pricepertrack: Extended;
begin
  Result := AttributeNodes['pricepertrack'].NodeValue;
end;

procedure TXMLFormatType.Set_Pricepertrack(Value: Extended);
begin
  SetAttribute('pricepertrack', Value);
end;

{ TXMLFoundersType }

procedure TXMLFoundersType.AfterConstruction;
begin
  ItemTag := 'Person';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLFoundersType.Get_Person(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLFoundersType.Add(const Person: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Person;
end;

function TXMLFoundersType.Insert(const Index: Integer; const Person: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Person;
end;

{ TXMLAcceptGenresType }

procedure TXMLAcceptGenresType.AfterConstruction;
begin
  ItemTag := 'Accept';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLAcceptGenresType.Get_Accept(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLAcceptGenresType.Add(const Accept: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Accept;
end;

function TXMLAcceptGenresType.Insert(const Index: Integer; const Accept: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Accept;
end;

{ TXMLMusicStockListType }

procedure TXMLMusicStockListType.AfterConstruction;
begin
  RegisterChildNode('ReleaseID', TXMLReleaseIDType);
  ItemTag := 'ReleaseID';
  ItemInterface := IXMLReleaseIDType;
  inherited;
end;

function TXMLMusicStockListType.Get_ReleaseID(Index: Integer): IXMLReleaseIDType;
begin
  Result := List[Index] as IXMLReleaseIDType;
end;

function TXMLMusicStockListType.Add: IXMLReleaseIDType;
begin
  Result := AddItem(-1) as IXMLReleaseIDType;
end;

function TXMLMusicStockListType.Insert(const Index: Integer): IXMLReleaseIDType;
begin
  Result := AddItem(Index) as IXMLReleaseIDType;
end;

{ TXMLReleaseIDType }

function TXMLReleaseIDType.Get_PhysicalCopies: Integer;
begin
  Result := AttributeNodes['PhysicalCopies'].NodeValue;
end;

procedure TXMLReleaseIDType.Set_PhysicalCopies(Value: Integer);
begin
  SetAttribute('PhysicalCopies', Value);
end;

function TXMLReleaseIDType.Get_NextRestockDate: WideString;
begin
  Result := AttributeNodes['NextRestockDate'].Text;
end;

procedure TXMLReleaseIDType.Set_NextRestockDate(Value: WideString);
begin
  SetAttribute('NextRestockDate', Value);
end;

function TXMLReleaseIDType.Get_PhysicalCopyPrice: Extended;
begin
  Result := AttributeNodes['PhysicalCopyPrice'].NodeValue;
end;

procedure TXMLReleaseIDType.Set_PhysicalCopyPrice(Value: Extended);
begin
  SetAttribute('PhysicalCopyPrice', Value);
end;

end. 