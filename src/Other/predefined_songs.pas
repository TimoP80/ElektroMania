
{*******************************************************************************************}
{                                                                                           }
{                                     XML Data Binding                                      }
{                                                                                           }
{         Generated on: 22.6.2015 16:10:01                                                  }
{       Generated from: C:\CodeProjects\ElektroMania\src\devdata\XDB\predefined_songs.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\src\devdata\XDB\predefined_songs.xdb   }
{                                                                                           }
{*******************************************************************************************}

unit predefined_songs;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLPreDefSongsType = interface;
  IXMLSongType = interface;
  IXMLSongTypeList = interface;
  IXMLCoProducersType = interface;
  IXMLAuthorCommentsType = interface;
  IXMLCommentType = interface;
  IXMLGearUsedType = interface;
  IXMLSongWritersType = interface;
  IXMLSongAttributesType = interface;

{ IXMLPreDefSongsType }

  IXMLPreDefSongsType = interface(IXMLNodeCollection)
    ['{2DDC005A-3C4E-492C-AB7C-CA9E7605FD7D}']
    { Property Accessors }
    function Get_Song(Index: Integer): IXMLSongType;
    { Methods & Properties }
    function Add: IXMLSongType;
    function Insert(const Index: Integer): IXMLSongType;
    property Song[Index: Integer]: IXMLSongType read Get_Song; default;
  end;

{ IXMLSongType }

  IXMLSongType = interface(IXMLNode)
    ['{20782190-7BB6-4B8B-931B-874AB0E9DD04}']
    { Property Accessors }
    function Get_RemixFlag: Boolean;
    function Get_SongUsesAlias: Boolean;
    function Get_HasVocals: Boolean;
    function Get_SongHasCollaborators: Boolean;
    function Get_SongRemixAlias: WideString;
    function Get_CoProducers: IXMLCoProducersType;
    function Get_Artist: WideString;
    function Get_SongUID: WideString;
    function Get_ReleaseUID: WideString;
    function Get_SongAlias: WideString;
    function Get_VersionName: WideString;
    function Get_Genre: WideString;
    function Get_DisplayedArtist: WideString;
    function Get_SubGenre: WideString;
    function Get_AuthorComments: IXMLAuthorCommentsType;
    function Get_Status: WideString;
    function Get_Progress: Integer;
    function Get_Name: WideString;
    function Get_Length: Integer;
    function Get_BPM: Integer;
    function Get_ComposeYear: Integer;
    function Get_GearUsed: IXMLGearUsedType;
    function Get_SongWriters: IXMLSongWritersType;
    function Get_SongAttributes: IXMLSongAttributesType;
    function Get_Remixer: WideString;
    function Get_SongQuality: Integer;
    function Get_Originality: Integer;
    function Get_VocalQuality: Integer;
    function Get_Melody: Integer;
    function Get_Variation: Integer;
    function Get_RecordQuality: Integer;
    function Get_TrackVocalist: WideString;
    procedure Set_RemixFlag(Value: Boolean);
    procedure Set_SongUsesAlias(Value: Boolean);
    procedure Set_HasVocals(Value: Boolean);
    procedure Set_SongHasCollaborators(Value: Boolean);
    procedure Set_SongRemixAlias(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_SongUID(Value: WideString);
    procedure Set_ReleaseUID(Value: WideString);
    procedure Set_SongAlias(Value: WideString);
    procedure Set_VersionName(Value: WideString);
    procedure Set_Genre(Value: WideString);
    procedure Set_DisplayedArtist(Value: WideString);
    procedure Set_SubGenre(Value: WideString);
    procedure Set_Status(Value: WideString);
    procedure Set_Progress(Value: Integer);
    procedure Set_Name(Value: WideString);
    procedure Set_Length(Value: Integer);
    procedure Set_BPM(Value: Integer);
    procedure Set_ComposeYear(Value: Integer);
    procedure Set_Remixer(Value: WideString);
    procedure Set_SongQuality(Value: Integer);
    procedure Set_Originality(Value: Integer);
    procedure Set_VocalQuality(Value: Integer);
    procedure Set_Melody(Value: Integer);
    procedure Set_Variation(Value: Integer);
    procedure Set_RecordQuality(Value: Integer);
    procedure Set_TrackVocalist(Value: WideString);
    { Methods & Properties }
    property RemixFlag: Boolean read Get_RemixFlag write Set_RemixFlag;
    property SongUsesAlias: Boolean read Get_SongUsesAlias write Set_SongUsesAlias;
    property HasVocals: Boolean read Get_HasVocals write Set_HasVocals;
    property SongHasCollaborators: Boolean read Get_SongHasCollaborators write Set_SongHasCollaborators;
    property SongRemixAlias: WideString read Get_SongRemixAlias write Set_SongRemixAlias;
    property CoProducers: IXMLCoProducersType read Get_CoProducers;
    property Artist: WideString read Get_Artist write Set_Artist;
    property SongUID: WideString read Get_SongUID write Set_SongUID;
    property ReleaseUID: WideString read Get_ReleaseUID write Set_ReleaseUID;
    property SongAlias: WideString read Get_SongAlias write Set_SongAlias;
    property VersionName: WideString read Get_VersionName write Set_VersionName;
    property Genre: WideString read Get_Genre write Set_Genre;
    property DisplayedArtist: WideString read Get_DisplayedArtist write Set_DisplayedArtist;
    property SubGenre: WideString read Get_SubGenre write Set_SubGenre;
    property AuthorComments: IXMLAuthorCommentsType read Get_AuthorComments;
    property Status: WideString read Get_Status write Set_Status;
    property Progress: Integer read Get_Progress write Set_Progress;
    property Name: WideString read Get_Name write Set_Name;
    property Length: Integer read Get_Length write Set_Length;
    property BPM: Integer read Get_BPM write Set_BPM;
    property ComposeYear: Integer read Get_ComposeYear write Set_ComposeYear;
    property GearUsed: IXMLGearUsedType read Get_GearUsed;
    property SongWriters: IXMLSongWritersType read Get_SongWriters;
    property SongAttributes: IXMLSongAttributesType read Get_SongAttributes;
    property Remixer: WideString read Get_Remixer write Set_Remixer;
    property SongQuality: Integer read Get_SongQuality write Set_SongQuality;
    property Originality: Integer read Get_Originality write Set_Originality;
    property VocalQuality: Integer read Get_VocalQuality write Set_VocalQuality;
    property Melody: Integer read Get_Melody write Set_Melody;
    property Variation: Integer read Get_Variation write Set_Variation;
    property RecordQuality: Integer read Get_RecordQuality write Set_RecordQuality;
    property TrackVocalist: WideString read Get_TrackVocalist write Set_TrackVocalist;
  end;

{ IXMLSongTypeList }

  IXMLSongTypeList = interface(IXMLNodeCollection)
    ['{06473308-2AEB-4956-9E0B-E82FF63159EE}']
    { Methods & Properties }
    function Add: IXMLSongType;
    function Insert(const Index: Integer): IXMLSongType;
    function Get_Item(Index: Integer): IXMLSongType;
    property Items[Index: Integer]: IXMLSongType read Get_Item; default;
  end;

{ IXMLCoProducersType }

  IXMLCoProducersType = interface(IXMLNodeCollection)
    ['{6AF49FEA-FAFB-4160-BC1A-24F5D0354237}']
    { Property Accessors }
    function Get_Producer(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Producer: WideString): IXMLNode;
    function Insert(const Index: Integer; const Producer: WideString): IXMLNode;
    property Producer[Index: Integer]: WideString read Get_Producer; default;
  end;

{ IXMLAuthorCommentsType }

  IXMLAuthorCommentsType = interface(IXMLNodeCollection)
    ['{7EB18E99-C916-4153-8D77-5720D12D5512}']
    { Property Accessors }
    function Get_Comment(Index: Integer): IXMLCommentType;
    { Methods & Properties }
    function Add: IXMLCommentType;
    function Insert(const Index: Integer): IXMLCommentType;
    property Comment[Index: Integer]: IXMLCommentType read Get_Comment; default;
  end;

{ IXMLCommentType }

  IXMLCommentType = interface(IXMLNode)
    ['{D69FCFD8-0055-4362-A6E7-6919E5811CA3}']
    { Property Accessors }
    function Get_Speaker: Integer;
    procedure Set_Speaker(Value: Integer);
    { Methods & Properties }
    property Speaker: Integer read Get_Speaker write Set_Speaker;
  end;

{ IXMLGearUsedType }

  IXMLGearUsedType = interface(IXMLNodeCollection)
    ['{C91BB92E-7044-426E-B5EC-0DF23777955B}']
    { Property Accessors }
    function Get_SongGearItem(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const SongGearItem: WideString): IXMLNode;
    function Insert(const Index: Integer; const SongGearItem: WideString): IXMLNode;
    property SongGearItem[Index: Integer]: WideString read Get_SongGearItem; default;
  end;

{ IXMLSongWritersType }

  IXMLSongWritersType = interface(IXMLNodeCollection)
    ['{8CC5364A-0587-48E9-B0A6-E88CE627BEF9}']
    { Property Accessors }
    function Get_SongWriter(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const SongWriter: WideString): IXMLNode;
    function Insert(const Index: Integer; const SongWriter: WideString): IXMLNode;
    property SongWriter[Index: Integer]: WideString read Get_SongWriter; default;
  end;

{ IXMLSongAttributesType }

  IXMLSongAttributesType = interface(IXMLNodeCollection)
    ['{301D63ED-C5F2-47FC-9A81-B70AB1682C07}']
    { Property Accessors }
    function Get_Attribute(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Attribute: WideString): IXMLNode;
    function Insert(const Index: Integer; const Attribute: WideString): IXMLNode;
    property Attribute[Index: Integer]: WideString read Get_Attribute; default;
  end;

{ Forward Decls }

  TXMLPreDefSongsType = class;
  TXMLSongType = class;
  TXMLSongTypeList = class;
  TXMLCoProducersType = class;
  TXMLAuthorCommentsType = class;
  TXMLCommentType = class;
  TXMLGearUsedType = class;
  TXMLSongWritersType = class;
  TXMLSongAttributesType = class;

{ TXMLPreDefSongsType }

  TXMLPreDefSongsType = class(TXMLNodeCollection, IXMLPreDefSongsType)
  protected
    { IXMLPreDefSongsType }
    function Get_Song(Index: Integer): IXMLSongType;
    function Add: IXMLSongType;
    function Insert(const Index: Integer): IXMLSongType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongType }

  TXMLSongType = class(TXMLNode, IXMLSongType)
  protected
    { IXMLSongType }
    function Get_RemixFlag: Boolean;
    function Get_SongUsesAlias: Boolean;
    function Get_HasVocals: Boolean;
    function Get_SongHasCollaborators: Boolean;
    function Get_SongRemixAlias: WideString;
    function Get_CoProducers: IXMLCoProducersType;
    function Get_Artist: WideString;
    function Get_SongUID: WideString;
    function Get_ReleaseUID: WideString;
    function Get_SongAlias: WideString;
    function Get_VersionName: WideString;
    function Get_Genre: WideString;
    function Get_DisplayedArtist: WideString;
    function Get_SubGenre: WideString;
    function Get_AuthorComments: IXMLAuthorCommentsType;
    function Get_Status: WideString;
    function Get_Progress: Integer;
    function Get_Name: WideString;
    function Get_Length: Integer;
    function Get_BPM: Integer;
    function Get_ComposeYear: Integer;
    function Get_GearUsed: IXMLGearUsedType;
    function Get_SongWriters: IXMLSongWritersType;
    function Get_SongAttributes: IXMLSongAttributesType;
    function Get_Remixer: WideString;
    function Get_SongQuality: Integer;
    function Get_Originality: Integer;
    function Get_VocalQuality: Integer;
    function Get_Melody: Integer;
    function Get_Variation: Integer;
    function Get_RecordQuality: Integer;
    function Get_TrackVocalist: WideString;
    procedure Set_RemixFlag(Value: Boolean);
    procedure Set_SongUsesAlias(Value: Boolean);
    procedure Set_HasVocals(Value: Boolean);
    procedure Set_SongHasCollaborators(Value: Boolean);
    procedure Set_SongRemixAlias(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_SongUID(Value: WideString);
    procedure Set_ReleaseUID(Value: WideString);
    procedure Set_SongAlias(Value: WideString);
    procedure Set_VersionName(Value: WideString);
    procedure Set_Genre(Value: WideString);
    procedure Set_DisplayedArtist(Value: WideString);
    procedure Set_SubGenre(Value: WideString);
    procedure Set_Status(Value: WideString);
    procedure Set_Progress(Value: Integer);
    procedure Set_Name(Value: WideString);
    procedure Set_Length(Value: Integer);
    procedure Set_BPM(Value: Integer);
    procedure Set_ComposeYear(Value: Integer);
    procedure Set_Remixer(Value: WideString);
    procedure Set_SongQuality(Value: Integer);
    procedure Set_Originality(Value: Integer);
    procedure Set_VocalQuality(Value: Integer);
    procedure Set_Melody(Value: Integer);
    procedure Set_Variation(Value: Integer);
    procedure Set_RecordQuality(Value: Integer);
    procedure Set_TrackVocalist(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongTypeList }

  TXMLSongTypeList = class(TXMLNodeCollection, IXMLSongTypeList)
  protected
    { IXMLSongTypeList }
    function Add: IXMLSongType;
    function Insert(const Index: Integer): IXMLSongType;
    function Get_Item(Index: Integer): IXMLSongType;
  end;

{ TXMLCoProducersType }

  TXMLCoProducersType = class(TXMLNodeCollection, IXMLCoProducersType)
  protected
    { IXMLCoProducersType }
    function Get_Producer(Index: Integer): WideString;
    function Add(const Producer: WideString): IXMLNode;
    function Insert(const Index: Integer; const Producer: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAuthorCommentsType }

  TXMLAuthorCommentsType = class(TXMLNodeCollection, IXMLAuthorCommentsType)
  protected
    { IXMLAuthorCommentsType }
    function Get_Comment(Index: Integer): IXMLCommentType;
    function Add: IXMLCommentType;
    function Insert(const Index: Integer): IXMLCommentType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCommentType }

  TXMLCommentType = class(TXMLNode, IXMLCommentType)
  protected
    { IXMLCommentType }
    function Get_Speaker: Integer;
    procedure Set_Speaker(Value: Integer);
  end;

{ TXMLGearUsedType }

  TXMLGearUsedType = class(TXMLNodeCollection, IXMLGearUsedType)
  protected
    { IXMLGearUsedType }
    function Get_SongGearItem(Index: Integer): WideString;
    function Add(const SongGearItem: WideString): IXMLNode;
    function Insert(const Index: Integer; const SongGearItem: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongWritersType }

  TXMLSongWritersType = class(TXMLNodeCollection, IXMLSongWritersType)
  protected
    { IXMLSongWritersType }
    function Get_SongWriter(Index: Integer): WideString;
    function Add(const SongWriter: WideString): IXMLNode;
    function Insert(const Index: Integer; const SongWriter: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongAttributesType }

  TXMLSongAttributesType = class(TXMLNodeCollection, IXMLSongAttributesType)
  protected
    { IXMLSongAttributesType }
    function Get_Attribute(Index: Integer): WideString;
    function Add(const Attribute: WideString): IXMLNode;
    function Insert(const Index: Integer; const Attribute: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetPreDefSongs(Doc: IXMLDocument): IXMLPreDefSongsType;
function LoadPreDefSongs(const FileName: WideString): IXMLPreDefSongsType;
function NewPreDefSongs: IXMLPreDefSongsType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetPreDefSongs(Doc: IXMLDocument): IXMLPreDefSongsType;
begin
  Result := Doc.GetDocBinding('PreDefSongs', TXMLPreDefSongsType, TargetNamespace) as IXMLPreDefSongsType;
end;

function LoadPreDefSongs(const FileName: WideString): IXMLPreDefSongsType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('PreDefSongs', TXMLPreDefSongsType, TargetNamespace) as IXMLPreDefSongsType;
end;

function NewPreDefSongs: IXMLPreDefSongsType;
begin
  Result := NewXMLDocument.GetDocBinding('PreDefSongs', TXMLPreDefSongsType, TargetNamespace) as IXMLPreDefSongsType;
end;

{ TXMLPreDefSongsType }

procedure TXMLPreDefSongsType.AfterConstruction;
begin
  RegisterChildNode('Song', TXMLSongType);
  ItemTag := 'Song';
  ItemInterface := IXMLSongType;
  inherited;
end;

function TXMLPreDefSongsType.Get_Song(Index: Integer): IXMLSongType;
begin
  Result := List[Index] as IXMLSongType;
end;

function TXMLPreDefSongsType.Add: IXMLSongType;
begin
  Result := AddItem(-1) as IXMLSongType;
end;

function TXMLPreDefSongsType.Insert(const Index: Integer): IXMLSongType;
begin
  Result := AddItem(Index) as IXMLSongType;
end;

{ TXMLSongType }

procedure TXMLSongType.AfterConstruction;
begin
  RegisterChildNode('CoProducers', TXMLCoProducersType);
  RegisterChildNode('AuthorComments', TXMLAuthorCommentsType);
  RegisterChildNode('GearUsed', TXMLGearUsedType);
  RegisterChildNode('SongWriters', TXMLSongWritersType);
  RegisterChildNode('SongAttributes', TXMLSongAttributesType);
  inherited;
end;

function TXMLSongType.Get_RemixFlag: Boolean;
begin
  Result := ChildNodes['RemixFlag'].NodeValue;
end;

procedure TXMLSongType.Set_RemixFlag(Value: Boolean);
begin
  ChildNodes['RemixFlag'].NodeValue := Value;
end;

function TXMLSongType.Get_SongUsesAlias: Boolean;
begin
  Result := ChildNodes['SongUsesAlias'].NodeValue;
end;

procedure TXMLSongType.Set_SongUsesAlias(Value: Boolean);
begin
  ChildNodes['SongUsesAlias'].NodeValue := Value;
end;

function TXMLSongType.Get_HasVocals: Boolean;
begin
  Result := ChildNodes['HasVocals'].NodeValue;
end;

procedure TXMLSongType.Set_HasVocals(Value: Boolean);
begin
  ChildNodes['HasVocals'].NodeValue := Value;
end;

function TXMLSongType.Get_SongHasCollaborators: Boolean;
begin
  Result := ChildNodes['SongHasCollaborators'].NodeValue;
end;

procedure TXMLSongType.Set_SongHasCollaborators(Value: Boolean);
begin
  ChildNodes['SongHasCollaborators'].NodeValue := Value;
end;

function TXMLSongType.Get_SongRemixAlias: WideString;
begin
  Result := ChildNodes['SongRemixAlias'].Text;
end;

procedure TXMLSongType.Set_SongRemixAlias(Value: WideString);
begin
  ChildNodes['SongRemixAlias'].NodeValue := Value;
end;

function TXMLSongType.Get_CoProducers: IXMLCoProducersType;
begin
  Result := ChildNodes['CoProducers'] as IXMLCoProducersType;
end;

function TXMLSongType.Get_Artist: WideString;
begin
  Result := ChildNodes['Artist'].Text;
end;

procedure TXMLSongType.Set_Artist(Value: WideString);
begin
  ChildNodes['Artist'].NodeValue := Value;
end;

function TXMLSongType.Get_SongUID: WideString;
begin
  Result := ChildNodes['SongUID'].Text;
end;

procedure TXMLSongType.Set_SongUID(Value: WideString);
begin
  ChildNodes['SongUID'].NodeValue := Value;
end;

function TXMLSongType.Get_ReleaseUID: WideString;
begin
  Result := ChildNodes['ReleaseUID'].Text;
end;

procedure TXMLSongType.Set_ReleaseUID(Value: WideString);
begin
  ChildNodes['ReleaseUID'].NodeValue := Value;
end;

function TXMLSongType.Get_SongAlias: WideString;
begin
  Result := ChildNodes['SongAlias'].Text;
end;

procedure TXMLSongType.Set_SongAlias(Value: WideString);
begin
  ChildNodes['SongAlias'].NodeValue := Value;
end;

function TXMLSongType.Get_VersionName: WideString;
begin
  Result := ChildNodes['VersionName'].Text;
end;

procedure TXMLSongType.Set_VersionName(Value: WideString);
begin
  ChildNodes['VersionName'].NodeValue := Value;
end;

function TXMLSongType.Get_Genre: WideString;
begin
  Result := ChildNodes['Genre'].Text;
end;

procedure TXMLSongType.Set_Genre(Value: WideString);
begin
  ChildNodes['Genre'].NodeValue := Value;
end;

function TXMLSongType.Get_DisplayedArtist: WideString;
begin
  Result := ChildNodes['DisplayedArtist'].Text;
end;

procedure TXMLSongType.Set_DisplayedArtist(Value: WideString);
begin
  ChildNodes['DisplayedArtist'].NodeValue := Value;
end;

function TXMLSongType.Get_SubGenre: WideString;
begin
  Result := ChildNodes['SubGenre'].Text;
end;

procedure TXMLSongType.Set_SubGenre(Value: WideString);
begin
  ChildNodes['SubGenre'].NodeValue := Value;
end;

function TXMLSongType.Get_AuthorComments: IXMLAuthorCommentsType;
begin
  Result := ChildNodes['AuthorComments'] as IXMLAuthorCommentsType;
end;

function TXMLSongType.Get_Status: WideString;
begin
  Result := ChildNodes['Status'].Text;
end;

procedure TXMLSongType.Set_Status(Value: WideString);
begin
  ChildNodes['Status'].NodeValue := Value;
end;

function TXMLSongType.Get_Progress: Integer;
begin
  Result := ChildNodes['Progress'].NodeValue;
end;

procedure TXMLSongType.Set_Progress(Value: Integer);
begin
  ChildNodes['Progress'].NodeValue := Value;
end;

function TXMLSongType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLSongType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLSongType.Get_Length: Integer;
begin
  Result := ChildNodes['Length'].NodeValue;
end;

procedure TXMLSongType.Set_Length(Value: Integer);
begin
  ChildNodes['Length'].NodeValue := Value;
end;

function TXMLSongType.Get_BPM: Integer;
begin
  Result := ChildNodes['BPM'].NodeValue;
end;

procedure TXMLSongType.Set_BPM(Value: Integer);
begin
  ChildNodes['BPM'].NodeValue := Value;
end;

function TXMLSongType.Get_ComposeYear: Integer;
begin
  Result := ChildNodes['ComposeYear'].NodeValue;
end;

procedure TXMLSongType.Set_ComposeYear(Value: Integer);
begin
  ChildNodes['ComposeYear'].NodeValue := Value;
end;

function TXMLSongType.Get_GearUsed: IXMLGearUsedType;
begin
  Result := ChildNodes['GearUsed'] as IXMLGearUsedType;
end;

function TXMLSongType.Get_SongWriters: IXMLSongWritersType;
begin
  Result := ChildNodes['SongWriters'] as IXMLSongWritersType;
end;

function TXMLSongType.Get_SongAttributes: IXMLSongAttributesType;
begin
  Result := ChildNodes['SongAttributes'] as IXMLSongAttributesType;
end;

function TXMLSongType.Get_Remixer: WideString;
begin
  Result := ChildNodes['Remixer'].Text;
end;

procedure TXMLSongType.Set_Remixer(Value: WideString);
begin
  ChildNodes['Remixer'].NodeValue := Value;
end;

function TXMLSongType.Get_SongQuality: Integer;
begin
  Result := ChildNodes['SongQuality'].NodeValue;
end;

procedure TXMLSongType.Set_SongQuality(Value: Integer);
begin
  ChildNodes['SongQuality'].NodeValue := Value;
end;

function TXMLSongType.Get_Originality: Integer;
begin
  Result := ChildNodes['Originality'].NodeValue;
end;

procedure TXMLSongType.Set_Originality(Value: Integer);
begin
  ChildNodes['Originality'].NodeValue := Value;
end;

function TXMLSongType.Get_VocalQuality: Integer;
begin
  Result := ChildNodes['VocalQuality'].NodeValue;
end;

procedure TXMLSongType.Set_VocalQuality(Value: Integer);
begin
  ChildNodes['VocalQuality'].NodeValue := Value;
end;

function TXMLSongType.Get_Melody: Integer;
begin
  Result := ChildNodes['Melody'].NodeValue;
end;

procedure TXMLSongType.Set_Melody(Value: Integer);
begin
  ChildNodes['Melody'].NodeValue := Value;
end;

function TXMLSongType.Get_Variation: Integer;
begin
  Result := ChildNodes['Variation'].NodeValue;
end;

procedure TXMLSongType.Set_Variation(Value: Integer);
begin
  ChildNodes['Variation'].NodeValue := Value;
end;

function TXMLSongType.Get_RecordQuality: Integer;
begin
  Result := ChildNodes['RecordQuality'].NodeValue;
end;

procedure TXMLSongType.Set_RecordQuality(Value: Integer);
begin
  ChildNodes['RecordQuality'].NodeValue := Value;
end;

function TXMLSongType.Get_TrackVocalist: WideString;
begin
  Result := ChildNodes['TrackVocalist'].Text;
end;

procedure TXMLSongType.Set_TrackVocalist(Value: WideString);
begin
  ChildNodes['TrackVocalist'].NodeValue := Value;
end;

{ TXMLSongTypeList }

function TXMLSongTypeList.Add: IXMLSongType;
begin
  Result := AddItem(-1) as IXMLSongType;
end;

function TXMLSongTypeList.Insert(const Index: Integer): IXMLSongType;
begin
  Result := AddItem(Index) as IXMLSongType;
end;
function TXMLSongTypeList.Get_Item(Index: Integer): IXMLSongType;
begin
  Result := List[Index] as IXMLSongType;
end;

{ TXMLCoProducersType }

procedure TXMLCoProducersType.AfterConstruction;
begin
  ItemTag := 'Producer';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLCoProducersType.Get_Producer(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLCoProducersType.Add(const Producer: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Producer;
end;

function TXMLCoProducersType.Insert(const Index: Integer; const Producer: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Producer;
end;

{ TXMLAuthorCommentsType }

procedure TXMLAuthorCommentsType.AfterConstruction;
begin
  RegisterChildNode('Comment', TXMLCommentType);
  ItemTag := 'Comment';
  ItemInterface := IXMLCommentType;
  inherited;
end;

function TXMLAuthorCommentsType.Get_Comment(Index: Integer): IXMLCommentType;
begin
  Result := List[Index] as IXMLCommentType;
end;

function TXMLAuthorCommentsType.Add: IXMLCommentType;
begin
  Result := AddItem(-1) as IXMLCommentType;
end;

function TXMLAuthorCommentsType.Insert(const Index: Integer): IXMLCommentType;
begin
  Result := AddItem(Index) as IXMLCommentType;
end;

{ TXMLCommentType }

function TXMLCommentType.Get_Speaker: Integer;
begin
  Result := AttributeNodes['speaker'].NodeValue;
end;

procedure TXMLCommentType.Set_Speaker(Value: Integer);
begin
  SetAttribute('speaker', Value);
end;

{ TXMLGearUsedType }

procedure TXMLGearUsedType.AfterConstruction;
begin
  ItemTag := 'SongGearItem';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLGearUsedType.Get_SongGearItem(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLGearUsedType.Add(const SongGearItem: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := SongGearItem;
end;

function TXMLGearUsedType.Insert(const Index: Integer; const SongGearItem: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := SongGearItem;
end;

{ TXMLSongWritersType }

procedure TXMLSongWritersType.AfterConstruction;
begin
  ItemTag := 'SongWriter';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLSongWritersType.Get_SongWriter(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLSongWritersType.Add(const SongWriter: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := SongWriter;
end;

function TXMLSongWritersType.Insert(const Index: Integer; const SongWriter: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := SongWriter;
end;

{ TXMLSongAttributesType }

procedure TXMLSongAttributesType.AfterConstruction;
begin
  ItemTag := 'Attribute';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLSongAttributesType.Get_Attribute(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLSongAttributesType.Add(const Attribute: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Attribute;
end;

function TXMLSongAttributesType.Insert(const Index: Integer; const Attribute: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Attribute;
end;

end.