
{******************************************************}
{                                                      }
{                   XML Data Binding                   }
{                                                      }
{         Generated on: 9.11.2008 9:00:38              }
{       Generated from: L:\Music\Mixes\shoutcast.xml   }
{   Settings stored in: L:\Music\Mixes\shoutcast.xdb   }
{                                                      }
{******************************************************}

unit shoutcast;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLStationlistType = interface;
  IXMLTuneinType = interface;
  IXMLStationType = interface;
  IXMLStationTypeList = interface;

{ IXMLStationlistType }

  IXMLStationlistType = interface(IXMLNode)
    ['{CF90A465-D7C0-4A07-B681-BBD810856A24}']
    { Property Accessors }
    function Get_Tunein: IXMLTuneinType;
    function Get_Station: IXMLStationTypeList;
    { Methods & Properties }
    property Tunein: IXMLTuneinType read Get_Tunein;
    property Station: IXMLStationTypeList read Get_Station;
  end;

{ IXMLTuneinType }

  IXMLTuneinType = interface(IXMLNode)
    ['{EA3C2001-E565-47CD-8D37-D706E10A9A72}']
    { Property Accessors }
    function Get_Base: WideString;
    procedure Set_Base(Value: WideString);
    { Methods & Properties }
    property Base: WideString read Get_Base write Set_Base;
  end;

{ IXMLStationType }

  IXMLStationType = interface(IXMLNode)
    ['{510C7A65-E184-4EBB-A40B-8CA809EF6C6E}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Mt: WideString;
    function Get_Id: Integer;
    function Get_Br: Integer;
    function Get_Genre: WideString;
    function Get_Ct: WideString;
    function Get_Lc: Integer;
    procedure Set_Name(Value: WideString);
    procedure Set_Mt(Value: WideString);
    procedure Set_Id(Value: Integer);
    procedure Set_Br(Value: Integer);
    procedure Set_Genre(Value: WideString);
    procedure Set_Ct(Value: WideString);
    procedure Set_Lc(Value: Integer);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Mt: WideString read Get_Mt write Set_Mt;
    property Id: Integer read Get_Id write Set_Id;
    property Br: Integer read Get_Br write Set_Br;
    property Genre: WideString read Get_Genre write Set_Genre;
    property Ct: WideString read Get_Ct write Set_Ct;
    property Lc: Integer read Get_Lc write Set_Lc;
  end;

{ IXMLStationTypeList }

  IXMLStationTypeList = interface(IXMLNodeCollection)
    ['{4315219D-6CB6-4CE5-ADAC-6E9D2D268069}']
    { Methods & Properties }
    function Add: IXMLStationType;
    function Insert(const Index: Integer): IXMLStationType;
    function Get_Item(Index: Integer): IXMLStationType;
    property Items[Index: Integer]: IXMLStationType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLStationlistType = class;
  TXMLTuneinType = class;
  TXMLStationType = class;
  TXMLStationTypeList = class;

{ TXMLStationlistType }

  TXMLStationlistType = class(TXMLNode, IXMLStationlistType)
  private
    FStation: IXMLStationTypeList;
  protected
    { IXMLStationlistType }
    function Get_Tunein: IXMLTuneinType;
    function Get_Station: IXMLStationTypeList;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTuneinType }

  TXMLTuneinType = class(TXMLNode, IXMLTuneinType)
  protected
    { IXMLTuneinType }
    function Get_Base: WideString;
    procedure Set_Base(Value: WideString);
  end;

{ TXMLStationType }

  TXMLStationType = class(TXMLNode, IXMLStationType)
  protected
    { IXMLStationType }
    function Get_Name: WideString;
    function Get_Mt: WideString;
    function Get_Id: Integer;
    function Get_Br: Integer;
    function Get_Genre: WideString;
    function Get_Ct: WideString;
    function Get_Lc: Integer;
    procedure Set_Name(Value: WideString);
    procedure Set_Mt(Value: WideString);
    procedure Set_Id(Value: Integer);
    procedure Set_Br(Value: Integer);
    procedure Set_Genre(Value: WideString);
    procedure Set_Ct(Value: WideString);
    procedure Set_Lc(Value: Integer);
  end;

{ TXMLStationTypeList }

  TXMLStationTypeList = class(TXMLNodeCollection, IXMLStationTypeList)
  protected
    { IXMLStationTypeList }
    function Add: IXMLStationType;
    function Insert(const Index: Integer): IXMLStationType;
    function Get_Item(Index: Integer): IXMLStationType;
  end;

{ Global Functions }

function Getstationlist(Doc: IXMLDocument): IXMLStationlistType;
function Loadstationlist(const FileName: WideString): IXMLStationlistType;
function Newstationlist: IXMLStationlistType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function Getstationlist(Doc: IXMLDocument): IXMLStationlistType;
begin
  Result := Doc.GetDocBinding('stationlist', TXMLStationlistType, TargetNamespace) as IXMLStationlistType;
end;

function Loadstationlist(const FileName: WideString): IXMLStationlistType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('stationlist', TXMLStationlistType, TargetNamespace) as IXMLStationlistType;
end;

function Newstationlist: IXMLStationlistType;
begin
  Result := NewXMLDocument.GetDocBinding('stationlist', TXMLStationlistType, TargetNamespace) as IXMLStationlistType;
end;

{ TXMLStationlistType }

procedure TXMLStationlistType.AfterConstruction;
begin
  RegisterChildNode('tunein', TXMLTuneinType);
  RegisterChildNode('station', TXMLStationType);
  FStation := CreateCollection(TXMLStationTypeList, IXMLStationType, 'station') as IXMLStationTypeList;
  inherited;
end;

function TXMLStationlistType.Get_Tunein: IXMLTuneinType;
begin
  Result := ChildNodes['tunein'] as IXMLTuneinType;
end;

function TXMLStationlistType.Get_Station: IXMLStationTypeList;
begin
  Result := FStation;
end;

{ TXMLTuneinType }

function TXMLTuneinType.Get_Base: WideString;
begin
  Result := AttributeNodes['base'].Text;
end;

procedure TXMLTuneinType.Set_Base(Value: WideString);
begin
  SetAttribute('base', Value);
end;

{ TXMLStationType }

function TXMLStationType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLStationType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLStationType.Get_Mt: WideString;
begin
  Result := AttributeNodes['mt'].Text;
end;

procedure TXMLStationType.Set_Mt(Value: WideString);
begin
  SetAttribute('mt', Value);
end;

function TXMLStationType.Get_Id: Integer;
begin
  Result := AttributeNodes['id'].NodeValue;
end;

procedure TXMLStationType.Set_Id(Value: Integer);
begin
  SetAttribute('id', Value);
end;

function TXMLStationType.Get_Br: Integer;
begin
  Result := AttributeNodes['br'].NodeValue;
end;

procedure TXMLStationType.Set_Br(Value: Integer);
begin
  SetAttribute('br', Value);
end;

function TXMLStationType.Get_Genre: WideString;
begin
  Result := AttributeNodes['genre'].Text;
end;

procedure TXMLStationType.Set_Genre(Value: WideString);
begin
  SetAttribute('genre', Value);
end;

function TXMLStationType.Get_Ct: WideString;
begin
  Result := AttributeNodes['ct'].Text;
end;

procedure TXMLStationType.Set_Ct(Value: WideString);
begin
  SetAttribute('ct', Value);
end;

function TXMLStationType.Get_Lc: Integer;
begin
  Result := AttributeNodes['lc'].NodeValue;
end;

procedure TXMLStationType.Set_Lc(Value: Integer);
begin
  SetAttribute('lc', Value);
end;

{ TXMLStationTypeList }

function TXMLStationTypeList.Add: IXMLStationType;
begin
  Result := AddItem(-1) as IXMLStationType;
end;

function TXMLStationTypeList.Insert(const Index: Integer): IXMLStationType;
begin
  Result := AddItem(Index) as IXMLStationType;
end;
function TXMLStationTypeList.Get_Item(Index: Integer): IXMLStationType;
begin
  Result := List[Index] as IXMLStationType;
end;

end. 