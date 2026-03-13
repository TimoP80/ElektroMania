
{********************************************************************************************************}
{                                                                                                        }
{                                            XML Data Binding                                            }
{                                                                                                        }
{         Generated on: 7.3.2010 21:18:05                                                                }
{       Generated from: C:\CodeProjects\ElektroMania\data\Mods\base\XML\ReleaseGeneratorStructures.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Mods\base\XML\ReleaseGeneratorStructures.xdb   }
{                                                                                                        }
{********************************************************************************************************}

unit ReleaseGeneratorStructures;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLStructureDBType = interface;
  IXMLMainGenreSectionType = interface;
  IXMLMainGenreSectionTypeList = interface;
  IXMLSubGenreSectionType = interface;
  IXMLReleaseTemplateType = interface;
  IXMLTracksType = interface;
  IXMLRGDiscType = interface;
  IXMLRGDiscTypeList = interface;
  IXMLAddTrackType = interface;

{ IXMLStructureDBType }

  IXMLStructureDBType = interface(IXMLNodeCollection)
    ['{30B91478-3D56-4013-8D56-24566D2ED5D0}']
    { Property Accessors }
    function Get_MainGenreSection(Index: Integer): IXMLMainGenreSectionType;
    { Methods & Properties }
    function Add: IXMLMainGenreSectionType;
    function Insert(const Index: Integer): IXMLMainGenreSectionType;
    property MainGenreSection[Index: Integer]: IXMLMainGenreSectionType read Get_MainGenreSection; default;
  end;

{ IXMLMainGenreSectionType }

  IXMLMainGenreSectionType = interface(IXMLNodeCollection)
    ['{95443DD8-6CB1-434E-9F4E-B59C1A06581F}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_SubGenreSection(Index: Integer): IXMLSubGenreSectionType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    function Add: IXMLSubGenreSectionType;
    function Insert(const Index: Integer): IXMLSubGenreSectionType;
    property Name: WideString read Get_Name write Set_Name;
    property SubGenreSection[Index: Integer]: IXMLSubGenreSectionType read Get_SubGenreSection; default;
  end;

{ IXMLMainGenreSectionTypeList }

  IXMLMainGenreSectionTypeList = interface(IXMLNodeCollection)
    ['{6B8EC68E-0810-40E3-8878-2D42B77400EB}']
    { Methods & Properties }
    function Add: IXMLMainGenreSectionType;
    function Insert(const Index: Integer): IXMLMainGenreSectionType;
    function Get_Item(Index: Integer): IXMLMainGenreSectionType;
    property Items[Index: Integer]: IXMLMainGenreSectionType read Get_Item; default;
  end;

{ IXMLSubGenreSectionType }

  IXMLSubGenreSectionType = interface(IXMLNodeCollection)
    ['{956BA442-88BC-4E89-9217-FDB1F507D8C8}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_ReleaseTemplate(Index: Integer): IXMLReleaseTemplateType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    function Add: IXMLReleaseTemplateType;
    function Insert(const Index: Integer): IXMLReleaseTemplateType;
    property Name: WideString read Get_Name write Set_Name;
    property ReleaseTemplate[Index: Integer]: IXMLReleaseTemplateType read Get_ReleaseTemplate; default;
  end;

{ IXMLReleaseTemplateType }

  IXMLReleaseTemplateType = interface(IXMLNode)
    ['{D6BBF340-299C-42FC-AF14-5201FBF932F2}']
    { Property Accessors }
    function Get_Description: WideString;
    function Get_VersionParamAppend: Boolean;
    function Get_VocalsOnlyFlag: Boolean;
    function Get_Main: WideString;
    function Get_Sub: WideString;
    function Get_NameString: WideString;
    function Get_Tracks: IXMLTracksType;
    procedure Set_Description(Value: WideString);
    procedure Set_VersionParamAppend(Value: Boolean);
    procedure Set_VocalsOnlyFlag(Value: Boolean);
    procedure Set_Main(Value: WideString);
    procedure Set_Sub(Value: WideString);
    procedure Set_NameString(Value: WideString);
    { Methods & Properties }
    property Description: WideString read Get_Description write Set_Description;
    property VersionParamAppend: Boolean read Get_VersionParamAppend write Set_VersionParamAppend;
    property VocalsOnlyFlag: Boolean read Get_VocalsOnlyFlag write Set_VocalsOnlyFlag;
    property Main: WideString read Get_Main write Set_Main;
    property Sub: WideString read Get_Sub write Set_Sub;
    property NameString: WideString read Get_NameString write Set_NameString;
    property Tracks: IXMLTracksType read Get_Tracks;
  end;

{ IXMLTracksType }

  IXMLTracksType = interface(IXMLNodeCollection)
    ['{07EB8548-6234-481A-B4BD-E2776EEB4EA6}']
    { Property Accessors }
    function Get_RGDisc(Index: Integer): IXMLRGDiscType;
    { Methods & Properties }
    function Add: IXMLRGDiscType;
    function Insert(const Index: Integer): IXMLRGDiscType;
    property RGDisc[Index: Integer]: IXMLRGDiscType read Get_RGDisc; default;
  end;

{ IXMLRGDiscType }

  IXMLRGDiscType = interface(IXMLNodeCollection)
    ['{54358C09-A1EC-40AD-9004-A39336D59A98}']
    { Property Accessors }
    function Get_DigitallyMixed: Boolean;
    function Get_AddTrack(Index: Integer): IXMLAddTrackType;
    procedure Set_DigitallyMixed(Value: Boolean);
    { Methods & Properties }
    function Add: IXMLAddTrackType;
    function Insert(const Index: Integer): IXMLAddTrackType;
    property DigitallyMixed: Boolean read Get_DigitallyMixed write Set_DigitallyMixed;
    property AddTrack[Index: Integer]: IXMLAddTrackType read Get_AddTrack; default;
  end;

{ IXMLRGDiscTypeList }

  IXMLRGDiscTypeList = interface(IXMLNodeCollection)
    ['{59E14030-50D1-4BFC-A0BC-7B32B22214F7}']
    { Methods & Properties }
    function Add: IXMLRGDiscType;
    function Insert(const Index: Integer): IXMLRGDiscType;
    function Get_Item(Index: Integer): IXMLRGDiscType;
    property Items[Index: Integer]: IXMLRGDiscType read Get_Item; default;
  end;

{ IXMLAddTrackType }

  IXMLAddTrackType = interface(IXMLNode)
    ['{9349C57C-6D45-401F-A364-BFAB9B30AF70}']
    { Property Accessors }
    function Get_Versionname: WideString;
    function Get_Generate: WideString;
    function Get_Tracksrc: Integer;
    function Get_Discsrc: Integer;
    procedure Set_Versionname(Value: WideString);
    procedure Set_Generate(Value: WideString);
    procedure Set_Tracksrc(Value: Integer);
    procedure Set_Discsrc(Value: Integer);
    { Methods & Properties }
    property Versionname: WideString read Get_Versionname write Set_Versionname;
    property Generate: WideString read Get_Generate write Set_Generate;
    property Tracksrc: Integer read Get_Tracksrc write Set_Tracksrc;
    property Discsrc: Integer read Get_Discsrc write Set_Discsrc;
  end;

{ Forward Decls }

  TXMLStructureDBType = class;
  TXMLMainGenreSectionType = class;
  TXMLMainGenreSectionTypeList = class;
  TXMLSubGenreSectionType = class;
  TXMLReleaseTemplateType = class;
  TXMLTracksType = class;
  TXMLRGDiscType = class;
  TXMLRGDiscTypeList = class;
  TXMLAddTrackType = class;

{ TXMLStructureDBType }

  TXMLStructureDBType = class(TXMLNodeCollection, IXMLStructureDBType)
  protected
    { IXMLStructureDBType }
    function Get_MainGenreSection(Index: Integer): IXMLMainGenreSectionType;
    function Add: IXMLMainGenreSectionType;
    function Insert(const Index: Integer): IXMLMainGenreSectionType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMainGenreSectionType }

  TXMLMainGenreSectionType = class(TXMLNodeCollection, IXMLMainGenreSectionType)
  protected
    { IXMLMainGenreSectionType }
    function Get_Name: WideString;
    function Get_SubGenreSection(Index: Integer): IXMLSubGenreSectionType;
    procedure Set_Name(Value: WideString);
    function Add: IXMLSubGenreSectionType;
    function Insert(const Index: Integer): IXMLSubGenreSectionType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMainGenreSectionTypeList }

  TXMLMainGenreSectionTypeList = class(TXMLNodeCollection, IXMLMainGenreSectionTypeList)
  protected
    { IXMLMainGenreSectionTypeList }
    function Add: IXMLMainGenreSectionType;
    function Insert(const Index: Integer): IXMLMainGenreSectionType;
    function Get_Item(Index: Integer): IXMLMainGenreSectionType;
  end;

{ TXMLSubGenreSectionType }

  TXMLSubGenreSectionType = class(TXMLNodeCollection, IXMLSubGenreSectionType)
  protected
    { IXMLSubGenreSectionType }
    function Get_Name: WideString;
    function Get_ReleaseTemplate(Index: Integer): IXMLReleaseTemplateType;
    procedure Set_Name(Value: WideString);
    function Add: IXMLReleaseTemplateType;
    function Insert(const Index: Integer): IXMLReleaseTemplateType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseTemplateType }

  TXMLReleaseTemplateType = class(TXMLNode, IXMLReleaseTemplateType)
  protected
    { IXMLReleaseTemplateType }
    function Get_Description: WideString;
    function Get_VersionParamAppend: Boolean;
    function Get_VocalsOnlyFlag: Boolean;
    function Get_Main: WideString;
    function Get_Sub: WideString;
    function Get_NameString: WideString;
    function Get_Tracks: IXMLTracksType;
    procedure Set_Description(Value: WideString);
    procedure Set_VersionParamAppend(Value: Boolean);
    procedure Set_VocalsOnlyFlag(Value: Boolean);
    procedure Set_Main(Value: WideString);
    procedure Set_Sub(Value: WideString);
    procedure Set_NameString(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTracksType }

  TXMLTracksType = class(TXMLNodeCollection, IXMLTracksType)
  protected
    { IXMLTracksType }
    function Get_RGDisc(Index: Integer): IXMLRGDiscType;
    function Add: IXMLRGDiscType;
    function Insert(const Index: Integer): IXMLRGDiscType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRGDiscType }

  TXMLRGDiscType = class(TXMLNodeCollection, IXMLRGDiscType)
  protected
    { IXMLRGDiscType }
    function Get_DigitallyMixed: Boolean;
    function Get_AddTrack(Index: Integer): IXMLAddTrackType;
    procedure Set_DigitallyMixed(Value: Boolean);
    function Add: IXMLAddTrackType;
    function Insert(const Index: Integer): IXMLAddTrackType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRGDiscTypeList }

  TXMLRGDiscTypeList = class(TXMLNodeCollection, IXMLRGDiscTypeList)
  protected
    { IXMLRGDiscTypeList }
    function Add: IXMLRGDiscType;
    function Insert(const Index: Integer): IXMLRGDiscType;
    function Get_Item(Index: Integer): IXMLRGDiscType;
  end;

{ TXMLAddTrackType }

  TXMLAddTrackType = class(TXMLNode, IXMLAddTrackType)
  protected
    { IXMLAddTrackType }
    function Get_Versionname: WideString;
    function Get_Generate: WideString;
    function Get_Tracksrc: Integer;
    function Get_Discsrc: Integer;
    procedure Set_Versionname(Value: WideString);
    procedure Set_Generate(Value: WideString);
    procedure Set_Tracksrc(Value: Integer);
    procedure Set_Discsrc(Value: Integer);
  end;

{ Global Functions }

function GetStructureDB(Doc: IXMLDocument): IXMLStructureDBType;
function LoadStructureDB(const FileName: WideString): IXMLStructureDBType;
function NewStructureDB: IXMLStructureDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetStructureDB(Doc: IXMLDocument): IXMLStructureDBType;
begin
  Result := Doc.GetDocBinding('StructureDB', TXMLStructureDBType, TargetNamespace) as IXMLStructureDBType;
end;

function LoadStructureDB(const FileName: WideString): IXMLStructureDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('StructureDB', TXMLStructureDBType, TargetNamespace) as IXMLStructureDBType;
end;

function NewStructureDB: IXMLStructureDBType;
begin
  Result := NewXMLDocument.GetDocBinding('StructureDB', TXMLStructureDBType, TargetNamespace) as IXMLStructureDBType;
end;

{ TXMLStructureDBType }

procedure TXMLStructureDBType.AfterConstruction;
begin
  RegisterChildNode('MainGenreSection', TXMLMainGenreSectionType);
  ItemTag := 'MainGenreSection';
  ItemInterface := IXMLMainGenreSectionType;
  inherited;
end;

function TXMLStructureDBType.Get_MainGenreSection(Index: Integer): IXMLMainGenreSectionType;
begin
  Result := List[Index] as IXMLMainGenreSectionType;
end;

function TXMLStructureDBType.Add: IXMLMainGenreSectionType;
begin
  Result := AddItem(-1) as IXMLMainGenreSectionType;
end;

function TXMLStructureDBType.Insert(const Index: Integer): IXMLMainGenreSectionType;
begin
  Result := AddItem(Index) as IXMLMainGenreSectionType;
end;

{ TXMLMainGenreSectionType }

procedure TXMLMainGenreSectionType.AfterConstruction;
begin
  RegisterChildNode('SubGenreSection', TXMLSubGenreSectionType);
  ItemTag := 'SubGenreSection';
  ItemInterface := IXMLSubGenreSectionType;
  inherited;
end;

function TXMLMainGenreSectionType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLMainGenreSectionType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLMainGenreSectionType.Get_SubGenreSection(Index: Integer): IXMLSubGenreSectionType;
begin
  Result := List[Index] as IXMLSubGenreSectionType;
end;

function TXMLMainGenreSectionType.Add: IXMLSubGenreSectionType;
begin
  Result := AddItem(-1) as IXMLSubGenreSectionType;
end;

function TXMLMainGenreSectionType.Insert(const Index: Integer): IXMLSubGenreSectionType;
begin
  Result := AddItem(Index) as IXMLSubGenreSectionType;
end;

{ TXMLMainGenreSectionTypeList }

function TXMLMainGenreSectionTypeList.Add: IXMLMainGenreSectionType;
begin
  Result := AddItem(-1) as IXMLMainGenreSectionType;
end;

function TXMLMainGenreSectionTypeList.Insert(const Index: Integer): IXMLMainGenreSectionType;
begin
  Result := AddItem(Index) as IXMLMainGenreSectionType;
end;
function TXMLMainGenreSectionTypeList.Get_Item(Index: Integer): IXMLMainGenreSectionType;
begin
  Result := List[Index] as IXMLMainGenreSectionType;
end;

{ TXMLSubGenreSectionType }

procedure TXMLSubGenreSectionType.AfterConstruction;
begin
  RegisterChildNode('ReleaseTemplate', TXMLReleaseTemplateType);
  ItemTag := 'ReleaseTemplate';
  ItemInterface := IXMLReleaseTemplateType;
  inherited;
end;

function TXMLSubGenreSectionType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLSubGenreSectionType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLSubGenreSectionType.Get_ReleaseTemplate(Index: Integer): IXMLReleaseTemplateType;
begin
  Result := List[Index] as IXMLReleaseTemplateType;
end;

function TXMLSubGenreSectionType.Add: IXMLReleaseTemplateType;
begin
  Result := AddItem(-1) as IXMLReleaseTemplateType;
end;

function TXMLSubGenreSectionType.Insert(const Index: Integer): IXMLReleaseTemplateType;
begin
  Result := AddItem(Index) as IXMLReleaseTemplateType;
end;

{ TXMLReleaseTemplateType }

procedure TXMLReleaseTemplateType.AfterConstruction;
begin
  RegisterChildNode('Tracks', TXMLTracksType);
  inherited;
end;

function TXMLReleaseTemplateType.Get_Description: WideString;
begin
  Result := AttributeNodes['description'].Text;
end;

procedure TXMLReleaseTemplateType.Set_Description(Value: WideString);
begin
  SetAttribute('description', Value);
end;

function TXMLReleaseTemplateType.Get_VersionParamAppend: Boolean;
begin
  Result := AttributeNodes['VersionParamAppend'].NodeValue;
end;

procedure TXMLReleaseTemplateType.Set_VersionParamAppend(Value: Boolean);
begin
  SetAttribute('VersionParamAppend', Value);
end;

function TXMLReleaseTemplateType.Get_VocalsOnlyFlag: Boolean;
begin
  Result := AttributeNodes['VocalsOnlyFlag'].NodeValue;
end;

procedure TXMLReleaseTemplateType.Set_VocalsOnlyFlag(Value: Boolean);
begin
  SetAttribute('VocalsOnlyFlag', Value);
end;

function TXMLReleaseTemplateType.Get_Main: WideString;
begin
  Result := AttributeNodes['main'].Text;
end;

procedure TXMLReleaseTemplateType.Set_Main(Value: WideString);
begin
  SetAttribute('main', Value);
end;

function TXMLReleaseTemplateType.Get_Sub: WideString;
begin
  Result := AttributeNodes['sub'].Text;
end;

procedure TXMLReleaseTemplateType.Set_Sub(Value: WideString);
begin
  SetAttribute('sub', Value);
end;

function TXMLReleaseTemplateType.Get_NameString: WideString;
begin
  Result := ChildNodes['NameString'].Text;
end;

procedure TXMLReleaseTemplateType.Set_NameString(Value: WideString);
begin
  ChildNodes['NameString'].NodeValue := Value;
end;

function TXMLReleaseTemplateType.Get_Tracks: IXMLTracksType;
begin
  Result := ChildNodes['Tracks'] as IXMLTracksType;
end;

{ TXMLTracksType }

procedure TXMLTracksType.AfterConstruction;
begin
  RegisterChildNode('RGDisc', TXMLRGDiscType);
  ItemTag := 'RGDisc';
  ItemInterface := IXMLRGDiscType;
  inherited;
end;

function TXMLTracksType.Get_RGDisc(Index: Integer): IXMLRGDiscType;
begin
  Result := List[Index] as IXMLRGDiscType;
end;

function TXMLTracksType.Add: IXMLRGDiscType;
begin
  Result := AddItem(-1) as IXMLRGDiscType;
end;

function TXMLTracksType.Insert(const Index: Integer): IXMLRGDiscType;
begin
  Result := AddItem(Index) as IXMLRGDiscType;
end;

{ TXMLRGDiscType }

procedure TXMLRGDiscType.AfterConstruction;
begin
  RegisterChildNode('AddTrack', TXMLAddTrackType);
  ItemTag := 'AddTrack';
  ItemInterface := IXMLAddTrackType;
  inherited;
end;

function TXMLRGDiscType.Get_DigitallyMixed: Boolean;
begin
  Result := AttributeNodes['DigitallyMixed'].NodeValue;
end;

procedure TXMLRGDiscType.Set_DigitallyMixed(Value: Boolean);
begin
  SetAttribute('DigitallyMixed', Value);
end;

function TXMLRGDiscType.Get_AddTrack(Index: Integer): IXMLAddTrackType;
begin
  Result := List[Index] as IXMLAddTrackType;
end;

function TXMLRGDiscType.Add: IXMLAddTrackType;
begin
  Result := AddItem(-1) as IXMLAddTrackType;
end;

function TXMLRGDiscType.Insert(const Index: Integer): IXMLAddTrackType;
begin
  Result := AddItem(Index) as IXMLAddTrackType;
end;

{ TXMLRGDiscTypeList }

function TXMLRGDiscTypeList.Add: IXMLRGDiscType;
begin
  Result := AddItem(-1) as IXMLRGDiscType;
end;

function TXMLRGDiscTypeList.Insert(const Index: Integer): IXMLRGDiscType;
begin
  Result := AddItem(Index) as IXMLRGDiscType;
end;
function TXMLRGDiscTypeList.Get_Item(Index: Integer): IXMLRGDiscType;
begin
  Result := List[Index] as IXMLRGDiscType;
end;

{ TXMLAddTrackType }

function TXMLAddTrackType.Get_Versionname: WideString;
begin
  Result := AttributeNodes['versionname'].Text;
end;

procedure TXMLAddTrackType.Set_Versionname(Value: WideString);
begin
  SetAttribute('versionname', Value);
end;

function TXMLAddTrackType.Get_Generate: WideString;
begin
  Result := AttributeNodes['generate'].Text;
end;

procedure TXMLAddTrackType.Set_Generate(Value: WideString);
begin
  SetAttribute('generate', Value);
end;

function TXMLAddTrackType.Get_Tracksrc: Integer;
begin
  Result := AttributeNodes['tracksrc'].NodeValue;
end;

procedure TXMLAddTrackType.Set_Tracksrc(Value: Integer);
begin
  SetAttribute('tracksrc', Value);
end;

function TXMLAddTrackType.Get_Discsrc: Integer;
begin
  Result := AttributeNodes['discsrc'].NodeValue;
end;

procedure TXMLAddTrackType.Set_Discsrc(Value: Integer);
begin
  SetAttribute('discsrc', Value);
end;

end. 