
{********************************************************************************************}
{                                                                                            }
{                                      XML Data Binding                                      }
{                                                                                            }
{         Generated on: 10.5.2008 22:25:57                                                   }
{       Generated from: C:\CodeProjects\ElektroMania\src\devdata\XDB\MusicReleaseTypes.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\src\devdata\XDB\MusicReleaseTypes.xdb   }
{                                                                                            }
{********************************************************************************************}

unit MusicReleaseTypes;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLReleaseFormatsType = interface;
  IXMLReleaseFormatType = interface;
  IXMLDigitalFormatDataType = interface;
  IXMLExtensionType = interface;
  IXMLBitrateType = interface;
  IXMLSubtypesType = interface;
  IXMLSubtypeType = interface;

{ IXMLReleaseFormatsType }

  IXMLReleaseFormatsType = interface(IXMLNodeCollection)
    ['{C1D2B2AD-34FA-47C7-962E-A4A3C49D9F8F}']
    { Property Accessors }
    function Get_ReleaseFormat(Index: Integer): IXMLReleaseFormatType;
    { Methods & Properties }
    function Add: IXMLReleaseFormatType;
    function Insert(const Index: Integer): IXMLReleaseFormatType;
    property ReleaseFormat[Index: Integer]: IXMLReleaseFormatType read Get_ReleaseFormat; default;
  end;

{ IXMLReleaseFormatType }

  IXMLReleaseFormatType = interface(IXMLNode)
    ['{DD9AA01C-51BB-4CBF-AF66-694E292D438F}']
    { Property Accessors }
    function Get_InternalType: WideString;
    function Get_DisplayName: WideString;
    function Get_BecomesAvailable: Integer;
    function Get_DigitalFormatData: IXMLDigitalFormatDataType;
    function Get_Subtypes: IXMLSubtypesType;
    procedure Set_InternalType(Value: WideString);
    procedure Set_DisplayName(Value: WideString);
    procedure Set_BecomesAvailable(Value: Integer);
    { Methods & Properties }
    property InternalType: WideString read Get_InternalType write Set_InternalType;
    property DisplayName: WideString read Get_DisplayName write Set_DisplayName;
    property BecomesAvailable: Integer read Get_BecomesAvailable write Set_BecomesAvailable;
    property DigitalFormatData: IXMLDigitalFormatDataType read Get_DigitalFormatData;
    property Subtypes: IXMLSubtypesType read Get_Subtypes;
  end;

{ IXMLDigitalFormatDataType }

  IXMLDigitalFormatDataType = interface(IXMLNodeCollection)
    ['{45F25E26-5608-4355-A8F5-96EB1D246C6F}']
    { Property Accessors }
    function Get_Extension(Index: Integer): IXMLExtensionType;
    { Methods & Properties }
    function Add: IXMLExtensionType;
    function Insert(const Index: Integer): IXMLExtensionType;
    property Extension[Index: Integer]: IXMLExtensionType read Get_Extension; default;
  end;

{ IXMLExtensionType }

  IXMLExtensionType = interface(IXMLNodeCollection)
    ['{00256BFD-D2E8-4265-A1D6-EF1436B19FAA}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Formatdesc: WideString;
    function Get_Bitrate(Index: Integer): IXMLBitrateType;
    procedure Set_Name(Value: WideString);
    procedure Set_Formatdesc(Value: WideString);
    { Methods & Properties }
    function Add: IXMLBitrateType;
    function Insert(const Index: Integer): IXMLBitrateType;
    property Name: WideString read Get_Name write Set_Name;
    property Formatdesc: WideString read Get_Formatdesc write Set_Formatdesc;
    property Bitrate[Index: Integer]: IXMLBitrateType read Get_Bitrate; default;
  end;

{ IXMLBitrateType }

  IXMLBitrateType = interface(IXMLNode)
    ['{DB30F286-029E-4DB5-BC5B-29FE825332EB}']
    { Property Accessors }
    function Get_Bitdepth: Integer;
    function Get_Samplerate: Integer;
    function Get_Amount: Integer;
    function Get_Sizepersecond: Integer;
    procedure Set_Bitdepth(Value: Integer);
    procedure Set_Samplerate(Value: Integer);
    procedure Set_Amount(Value: Integer);
    procedure Set_Sizepersecond(Value: Integer);
    { Methods & Properties }
    property Bitdepth: Integer read Get_Bitdepth write Set_Bitdepth;
    property Samplerate: Integer read Get_Samplerate write Set_Samplerate;
    property Amount: Integer read Get_Amount write Set_Amount;
    property Sizepersecond: Integer read Get_Sizepersecond write Set_Sizepersecond;
  end;

{ IXMLSubtypesType }

  IXMLSubtypesType = interface(IXMLNodeCollection)
    ['{84ECE9D9-BB25-4B4A-9D90-4A46A4EBBE3A}']
    { Property Accessors }
    function Get_Subtype(Index: Integer): IXMLSubtypeType;
    { Methods & Properties }
    function Add: IXMLSubtypeType;
    function Insert(const Index: Integer): IXMLSubtypeType;
    property Subtype[Index: Integer]: IXMLSubtypeType read Get_Subtype; default;
  end;

{ IXMLSubtypeType }

  IXMLSubtypeType = interface(IXMLNode)
    ['{81703170-3E0A-4964-A31E-AAB2E8CA6842}']
    { Property Accessors }
    function Get_Digitalfiles: Boolean;
    function Get_Compilation: Boolean;
    function Get_Maxdiscdurationsecs: Integer;
    function Get_Maxtracksperdisc: Integer;
    function Get_Sides: Integer;
    function Get_Maxdiscs: Integer;
    function Get_Isvinyl: Boolean;
    procedure Set_Digitalfiles(Value: Boolean);
    procedure Set_Compilation(Value: Boolean);
    procedure Set_Maxdiscdurationsecs(Value: Integer);
    procedure Set_Maxtracksperdisc(Value: Integer);
    procedure Set_Sides(Value: Integer);
    procedure Set_Maxdiscs(Value: Integer);
    procedure Set_Isvinyl(Value: Boolean);
    { Methods & Properties }
    property Digitalfiles: Boolean read Get_Digitalfiles write Set_Digitalfiles;
    property Compilation: Boolean read Get_Compilation write Set_Compilation;
    property Maxdiscdurationsecs: Integer read Get_Maxdiscdurationsecs write Set_Maxdiscdurationsecs;
    property Maxtracksperdisc: Integer read Get_Maxtracksperdisc write Set_Maxtracksperdisc;
    property Sides: Integer read Get_Sides write Set_Sides;
    property Maxdiscs: Integer read Get_Maxdiscs write Set_Maxdiscs;
    property Isvinyl: Boolean read Get_Isvinyl write Set_Isvinyl;
  end;

{ Forward Decls }

  TXMLReleaseFormatsType = class;
  TXMLReleaseFormatType = class;
  TXMLDigitalFormatDataType = class;
  TXMLExtensionType = class;
  TXMLBitrateType = class;
  TXMLSubtypesType = class;
  TXMLSubtypeType = class;

{ TXMLReleaseFormatsType }

  TXMLReleaseFormatsType = class(TXMLNodeCollection, IXMLReleaseFormatsType)
  protected
    { IXMLReleaseFormatsType }
    function Get_ReleaseFormat(Index: Integer): IXMLReleaseFormatType;
    function Add: IXMLReleaseFormatType;
    function Insert(const Index: Integer): IXMLReleaseFormatType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseFormatType }

  TXMLReleaseFormatType = class(TXMLNode, IXMLReleaseFormatType)
  protected
    { IXMLReleaseFormatType }
    function Get_InternalType: WideString;
    function Get_DisplayName: WideString;
    function Get_BecomesAvailable: Integer;
    function Get_DigitalFormatData: IXMLDigitalFormatDataType;
    function Get_Subtypes: IXMLSubtypesType;
    procedure Set_InternalType(Value: WideString);
    procedure Set_DisplayName(Value: WideString);
    procedure Set_BecomesAvailable(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDigitalFormatDataType }

  TXMLDigitalFormatDataType = class(TXMLNodeCollection, IXMLDigitalFormatDataType)
  protected
    { IXMLDigitalFormatDataType }
    function Get_Extension(Index: Integer): IXMLExtensionType;
    function Add: IXMLExtensionType;
    function Insert(const Index: Integer): IXMLExtensionType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLExtensionType }

  TXMLExtensionType = class(TXMLNodeCollection, IXMLExtensionType)
  protected
    { IXMLExtensionType }
    function Get_Name: WideString;
    function Get_Formatdesc: WideString;
    function Get_Bitrate(Index: Integer): IXMLBitrateType;
    procedure Set_Name(Value: WideString);
    procedure Set_Formatdesc(Value: WideString);
    function Add: IXMLBitrateType;
    function Insert(const Index: Integer): IXMLBitrateType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLBitrateType }

  TXMLBitrateType = class(TXMLNode, IXMLBitrateType)
  protected
    { IXMLBitrateType }
    function Get_Bitdepth: Integer;
    function Get_Samplerate: Integer;
    function Get_Amount: Integer;
    function Get_Sizepersecond: Integer;
    procedure Set_Bitdepth(Value: Integer);
    procedure Set_Samplerate(Value: Integer);
    procedure Set_Amount(Value: Integer);
    procedure Set_Sizepersecond(Value: Integer);
  end;

{ TXMLSubtypesType }

  TXMLSubtypesType = class(TXMLNodeCollection, IXMLSubtypesType)
  protected
    { IXMLSubtypesType }
    function Get_Subtype(Index: Integer): IXMLSubtypeType;
    function Add: IXMLSubtypeType;
    function Insert(const Index: Integer): IXMLSubtypeType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSubtypeType }

  TXMLSubtypeType = class(TXMLNode, IXMLSubtypeType)
  protected
    { IXMLSubtypeType }
    function Get_Digitalfiles: Boolean;
    function Get_Compilation: Boolean;
    function Get_Maxdiscdurationsecs: Integer;
    function Get_Maxtracksperdisc: Integer;
    function Get_Sides: Integer;
    function Get_Maxdiscs: Integer;
    function Get_Isvinyl: Boolean;
    procedure Set_Digitalfiles(Value: Boolean);
    procedure Set_Compilation(Value: Boolean);
    procedure Set_Maxdiscdurationsecs(Value: Integer);
    procedure Set_Maxtracksperdisc(Value: Integer);
    procedure Set_Sides(Value: Integer);
    procedure Set_Maxdiscs(Value: Integer);
    procedure Set_Isvinyl(Value: Boolean);
  end;

{ Global Functions }

function GetReleaseFormats(Doc: IXMLDocument): IXMLReleaseFormatsType;
function LoadReleaseFormats(const FileName: WideString): IXMLReleaseFormatsType;
function NewReleaseFormats: IXMLReleaseFormatsType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetReleaseFormats(Doc: IXMLDocument): IXMLReleaseFormatsType;
begin
  Result := Doc.GetDocBinding('ReleaseFormats', TXMLReleaseFormatsType, TargetNamespace) as IXMLReleaseFormatsType;
end;

function LoadReleaseFormats(const FileName: WideString): IXMLReleaseFormatsType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ReleaseFormats', TXMLReleaseFormatsType, TargetNamespace) as IXMLReleaseFormatsType;
end;

function NewReleaseFormats: IXMLReleaseFormatsType;
begin
  Result := NewXMLDocument.GetDocBinding('ReleaseFormats', TXMLReleaseFormatsType, TargetNamespace) as IXMLReleaseFormatsType;
end;

{ TXMLReleaseFormatsType }

procedure TXMLReleaseFormatsType.AfterConstruction;
begin
  RegisterChildNode('ReleaseFormat', TXMLReleaseFormatType);
  ItemTag := 'ReleaseFormat';
  ItemInterface := IXMLReleaseFormatType;
  inherited;
end;

function TXMLReleaseFormatsType.Get_ReleaseFormat(Index: Integer): IXMLReleaseFormatType;
begin
  Result := List[Index] as IXMLReleaseFormatType;
end;

function TXMLReleaseFormatsType.Add: IXMLReleaseFormatType;
begin
  Result := AddItem(-1) as IXMLReleaseFormatType;
end;

function TXMLReleaseFormatsType.Insert(const Index: Integer): IXMLReleaseFormatType;
begin
  Result := AddItem(Index) as IXMLReleaseFormatType;
end;

{ TXMLReleaseFormatType }

procedure TXMLReleaseFormatType.AfterConstruction;
begin
  RegisterChildNode('DigitalFormatData', TXMLDigitalFormatDataType);
  RegisterChildNode('Subtypes', TXMLSubtypesType);
  inherited;
end;

function TXMLReleaseFormatType.Get_InternalType: WideString;
begin
  Result := ChildNodes['InternalType'].Text;
end;

procedure TXMLReleaseFormatType.Set_InternalType(Value: WideString);
begin
  ChildNodes['InternalType'].NodeValue := Value;
end;

function TXMLReleaseFormatType.Get_DisplayName: WideString;
begin
  Result := ChildNodes['DisplayName'].Text;
end;

procedure TXMLReleaseFormatType.Set_DisplayName(Value: WideString);
begin
  ChildNodes['DisplayName'].NodeValue := Value;
end;

function TXMLReleaseFormatType.Get_BecomesAvailable: Integer;
begin
  Result := ChildNodes['BecomesAvailable'].NodeValue;
end;

procedure TXMLReleaseFormatType.Set_BecomesAvailable(Value: Integer);
begin
  ChildNodes['BecomesAvailable'].NodeValue := Value;
end;

function TXMLReleaseFormatType.Get_DigitalFormatData: IXMLDigitalFormatDataType;
begin
  Result := ChildNodes['DigitalFormatData'] as IXMLDigitalFormatDataType;
end;

function TXMLReleaseFormatType.Get_Subtypes: IXMLSubtypesType;
begin
  Result := ChildNodes['Subtypes'] as IXMLSubtypesType;
end;

{ TXMLDigitalFormatDataType }

procedure TXMLDigitalFormatDataType.AfterConstruction;
begin
  RegisterChildNode('Extension', TXMLExtensionType);
  ItemTag := 'Extension';
  ItemInterface := IXMLExtensionType;
  inherited;
end;

function TXMLDigitalFormatDataType.Get_Extension(Index: Integer): IXMLExtensionType;
begin
  Result := List[Index] as IXMLExtensionType;
end;

function TXMLDigitalFormatDataType.Add: IXMLExtensionType;
begin
  Result := AddItem(-1) as IXMLExtensionType;
end;

function TXMLDigitalFormatDataType.Insert(const Index: Integer): IXMLExtensionType;
begin
  Result := AddItem(Index) as IXMLExtensionType;
end;

{ TXMLExtensionType }

procedure TXMLExtensionType.AfterConstruction;
begin
  RegisterChildNode('Bitrate', TXMLBitrateType);
  ItemTag := 'Bitrate';
  ItemInterface := IXMLBitrateType;
  inherited;
end;

function TXMLExtensionType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLExtensionType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLExtensionType.Get_Formatdesc: WideString;
begin
  Result := AttributeNodes['formatdesc'].Text;
end;

procedure TXMLExtensionType.Set_Formatdesc(Value: WideString);
begin
  SetAttribute('formatdesc', Value);
end;

function TXMLExtensionType.Get_Bitrate(Index: Integer): IXMLBitrateType;
begin
  Result := List[Index] as IXMLBitrateType;
end;

function TXMLExtensionType.Add: IXMLBitrateType;
begin
  Result := AddItem(-1) as IXMLBitrateType;
end;

function TXMLExtensionType.Insert(const Index: Integer): IXMLBitrateType;
begin
  Result := AddItem(Index) as IXMLBitrateType;
end;

{ TXMLBitrateType }

function TXMLBitrateType.Get_Bitdepth: Integer;
begin
  Result := AttributeNodes['bitdepth'].NodeValue;
end;

procedure TXMLBitrateType.Set_Bitdepth(Value: Integer);
begin
  SetAttribute('bitdepth', Value);
end;

function TXMLBitrateType.Get_Samplerate: Integer;
begin
  Result := AttributeNodes['samplerate'].NodeValue;
end;

procedure TXMLBitrateType.Set_Samplerate(Value: Integer);
begin
  SetAttribute('samplerate', Value);
end;

function TXMLBitrateType.Get_Amount: Integer;
begin
  Result := AttributeNodes['amount'].NodeValue;
end;

procedure TXMLBitrateType.Set_Amount(Value: Integer);
begin
  SetAttribute('amount', Value);
end;

function TXMLBitrateType.Get_Sizepersecond: Integer;
begin
  Result := AttributeNodes['sizepersecond'].NodeValue;
end;

procedure TXMLBitrateType.Set_Sizepersecond(Value: Integer);
begin
  SetAttribute('sizepersecond', Value);
end;

{ TXMLSubtypesType }

procedure TXMLSubtypesType.AfterConstruction;
begin
  RegisterChildNode('Subtype', TXMLSubtypeType);
  ItemTag := 'Subtype';
  ItemInterface := IXMLSubtypeType;
  inherited;
end;

function TXMLSubtypesType.Get_Subtype(Index: Integer): IXMLSubtypeType;
begin
  Result := List[Index] as IXMLSubtypeType;
end;

function TXMLSubtypesType.Add: IXMLSubtypeType;
begin
  Result := AddItem(-1) as IXMLSubtypeType;
end;

function TXMLSubtypesType.Insert(const Index: Integer): IXMLSubtypeType;
begin
  Result := AddItem(Index) as IXMLSubtypeType;
end;

{ TXMLSubtypeType }

function TXMLSubtypeType.Get_Digitalfiles: Boolean;
begin
  Result := AttributeNodes['digitalfiles'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Digitalfiles(Value: Boolean);
begin
  SetAttribute('digitalfiles', Value);
end;

function TXMLSubtypeType.Get_Compilation: Boolean;
begin
  Result := AttributeNodes['compilation'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Compilation(Value: Boolean);
begin
  SetAttribute('compilation', Value);
end;

function TXMLSubtypeType.Get_Maxdiscdurationsecs: Integer;
begin
  Result := AttributeNodes['maxdiscdurationsecs'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Maxdiscdurationsecs(Value: Integer);
begin
  SetAttribute('maxdiscdurationsecs', Value);
end;

function TXMLSubtypeType.Get_Maxtracksperdisc: Integer;
begin
  Result := AttributeNodes['maxtracksperdisc'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Maxtracksperdisc(Value: Integer);
begin
  SetAttribute('maxtracksperdisc', Value);
end;

function TXMLSubtypeType.Get_Sides: Integer;
begin
  Result := AttributeNodes['sides'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Sides(Value: Integer);
begin
  SetAttribute('sides', Value);
end;

function TXMLSubtypeType.Get_Maxdiscs: Integer;
begin
  Result := AttributeNodes['maxdiscs'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Maxdiscs(Value: Integer);
begin
  SetAttribute('maxdiscs', Value);
end;

function TXMLSubtypeType.Get_Isvinyl: Boolean;
begin
  Result := AttributeNodes['isvinyl'].NodeValue;
end;

procedure TXMLSubtypeType.Set_Isvinyl(Value: Boolean);
begin
  SetAttribute('isvinyl', Value);
end;

end. 