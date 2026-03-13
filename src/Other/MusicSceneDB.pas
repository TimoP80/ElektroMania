
{******************************************************************************************}
{                                                                                          }
{                                     XML Data Binding                                     }
{                                                                                          }
{         Generated on: 11.3.2010 11:10:22                                                 }
{       Generated from: C:\CodeProjects\ElektroMania\data\Mods\base\XML\MusicSceneDB.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Mods\base\XML\MusicSceneDB.xdb   }
{                                                                                          }
{******************************************************************************************}

unit MusicSceneDB;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLMusicSceneDBType = interface;
  IXMLSceneReleaseType = interface;
  IXMLSceneReleaseTypeList = interface;
  IXMLFlagsType = interface;
  IXMLFileSystemType = interface;
  IXMLFSFileType = interface;
  IXMLID3TagType = interface;

{ IXMLMusicSceneDBType }

  IXMLMusicSceneDBType = interface(IXMLNodeCollection)
    ['{AB820772-82A9-4BC0-99F8-0773AC09EC2E}']
    { Property Accessors }
    function Get_SceneRelease(Index: Integer): IXMLSceneReleaseType;
    { Methods & Properties }
    function Add: IXMLSceneReleaseType;
    function Insert(const Index: Integer): IXMLSceneReleaseType;
    property SceneRelease[Index: Integer]: IXMLSceneReleaseType read Get_SceneRelease; default;
  end;

{ IXMLSceneReleaseType }

  IXMLSceneReleaseType = interface(IXMLNode)
    ['{2873EF14-9529-4F42-A1CC-0167396CBACE}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_ReleaseGroup: WideString;
    function Get_StoreDate: WideString;
    function Get_RipDate: WideString;
    function Get_Format: WideString;
    function Get_Bitrate: Integer;
    function Get_IsProperRelease: Boolean;
    function Get_ProperReleaseSource: WideString;
    function Get_Totalsize: Int64;
    function Get_Source: WideString;
    function Get_Flags: IXMLFlagsType;
    function Get_ReleaseSrc: WideString;
    function Get_FileSystem: IXMLFileSystemType;
    procedure Set_Name(Value: WideString);
    procedure Set_ReleaseGroup(Value: WideString);
    procedure Set_StoreDate(Value: WideString);
    procedure Set_RipDate(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Bitrate(Value: Integer);
    procedure Set_IsProperRelease(Value: Boolean);
    procedure Set_ProperReleaseSource(Value: WideString);
    procedure Set_Totalsize(Value: Int64);
    procedure Set_Source(Value: WideString);
    procedure Set_ReleaseSrc(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property ReleaseGroup: WideString read Get_ReleaseGroup write Set_ReleaseGroup;
    property StoreDate: WideString read Get_StoreDate write Set_StoreDate;
    property RipDate: WideString read Get_RipDate write Set_RipDate;
    property Format: WideString read Get_Format write Set_Format;
    property Bitrate: Integer read Get_Bitrate write Set_Bitrate;
    property IsProperRelease: Boolean read Get_IsProperRelease write Set_IsProperRelease;
    property ProperReleaseSource: WideString read Get_ProperReleaseSource write Set_ProperReleaseSource;
    property Totalsize: Int64 read Get_Totalsize write Set_Totalsize;
    property Source: WideString read Get_Source write Set_Source;
    property Flags: IXMLFlagsType read Get_Flags;
    property ReleaseSrc: WideString read Get_ReleaseSrc write Set_ReleaseSrc;
    property FileSystem: IXMLFileSystemType read Get_FileSystem;
  end;

{ IXMLSceneReleaseTypeList }

  IXMLSceneReleaseTypeList = interface(IXMLNodeCollection)
    ['{BDE359CA-2CED-48AD-A1D7-7B568500D0BC}']
    { Methods & Properties }
    function Add: IXMLSceneReleaseType;
    function Insert(const Index: Integer): IXMLSceneReleaseType;
    function Get_Item(Index: Integer): IXMLSceneReleaseType;
    property Items[Index: Integer]: IXMLSceneReleaseType read Get_Item; default;
  end;

{ IXMLFlagsType }

  IXMLFlagsType = interface(IXMLNode)
    ['{5A9D9AF4-5F9F-4EB9-9FB6-EB513F363CE5}']
    { Property Accessors }
    function Get_Promo: Boolean;
    function Get_Retail: Boolean;
    function Get_Bootleg: Boolean;
    function Get_Live: Boolean;
    function Get_Mixed: Boolean;
    function Get_SourceMixed: Boolean;
    function Get_EncodedAsVBR: Boolean;
    procedure Set_Promo(Value: Boolean);
    procedure Set_Retail(Value: Boolean);
    procedure Set_Bootleg(Value: Boolean);
    procedure Set_Live(Value: Boolean);
    procedure Set_Mixed(Value: Boolean);
    procedure Set_SourceMixed(Value: Boolean);
    procedure Set_EncodedAsVBR(Value: Boolean);
    { Methods & Properties }
    property Promo: Boolean read Get_Promo write Set_Promo;
    property Retail: Boolean read Get_Retail write Set_Retail;
    property Bootleg: Boolean read Get_Bootleg write Set_Bootleg;
    property Live: Boolean read Get_Live write Set_Live;
    property Mixed: Boolean read Get_Mixed write Set_Mixed;
    property SourceMixed: Boolean read Get_SourceMixed write Set_SourceMixed;
    property EncodedAsVBR: Boolean read Get_EncodedAsVBR write Set_EncodedAsVBR;
  end;

{ IXMLFileSystemType }

  IXMLFileSystemType = interface(IXMLNodeCollection)
    ['{3AC84EB5-06F2-4BF8-A263-E6457D7295D5}']
    { Property Accessors }
    function Get_FSFile(Index: Integer): IXMLFSFileType;
    { Methods & Properties }
    function Add: IXMLFSFileType;
    function Insert(const Index: Integer): IXMLFSFileType;
    property FSFile[Index: Integer]: IXMLFSFileType read Get_FSFile; default;
  end;

{ IXMLFSFileType }

  IXMLFSFileType = interface(IXMLNode)
    ['{8D42A003-A52F-42F5-9FEB-F8A87C8B692F}']
    { Property Accessors }
    function Get_Size: Int64;
    function Get_Contenttype: WideString;
    function Get_Name: WideString;
    function Get_Contents: WideString;
    function Get_ImageSrc: WideString;
    function Get_TrackHasSkips: Boolean;
    function Get_TrackSkipOffset: Integer;
    function Get_ID3Tag: IXMLID3TagType;
    procedure Set_Size(Value: Int64);
    procedure Set_Contenttype(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_Contents(Value: WideString);
    procedure Set_ImageSrc(Value: WideString);
    procedure Set_TrackHasSkips(Value: Boolean);
    procedure Set_TrackSkipOffset(Value: Integer);
    { Methods & Properties }
    property Size: Int64 read Get_Size write Set_Size;
    property Contenttype: WideString read Get_Contenttype write Set_Contenttype;
    property Name: WideString read Get_Name write Set_Name;
    property Contents: WideString read Get_Contents write Set_Contents;
    property ImageSrc: WideString read Get_ImageSrc write Set_ImageSrc;
    property TrackHasSkips: Boolean read Get_TrackHasSkips write Set_TrackHasSkips;
    property TrackSkipOffset: Integer read Get_TrackSkipOffset write Set_TrackSkipOffset;
    property ID3Tag: IXMLID3TagType read Get_ID3Tag;
  end;

{ IXMLID3TagType }

  IXMLID3TagType = interface(IXMLNode)
    ['{C7D2FF39-7721-4F89-9646-E95CD4659217}']
    { Property Accessors }
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Album: WideString;
    function Get_Length: Integer;
    function Get_Year: Integer;
    function Get_Bitrate: Integer;
    function Get_Genre: WideString;
    function Get_BPM: WideString;
    function Get_Encoder: WideString;
    function Get_Comment: WideString;
    function Get_Publisher: WideString;
    function Get_Tracknum: Integer;
    function Get_Discnum: Integer;
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Album(Value: WideString);
    procedure Set_Length(Value: Integer);
    procedure Set_Year(Value: Integer);
    procedure Set_Bitrate(Value: Integer);
    procedure Set_Genre(Value: WideString);
    procedure Set_BPM(Value: WideString);
    procedure Set_Encoder(Value: WideString);
    procedure Set_Comment(Value: WideString);
    procedure Set_Publisher(Value: WideString);
    procedure Set_Tracknum(Value: Integer);
    procedure Set_Discnum(Value: Integer);
    { Methods & Properties }
    property Artist: WideString read Get_Artist write Set_Artist;
    property Title: WideString read Get_Title write Set_Title;
    property Album: WideString read Get_Album write Set_Album;
    property Length: Integer read Get_Length write Set_Length;
    property Year: Integer read Get_Year write Set_Year;
    property Bitrate: Integer read Get_Bitrate write Set_Bitrate;
    property Genre: WideString read Get_Genre write Set_Genre;
    property BPM: WideString read Get_BPM write Set_BPM;
    property Encoder: WideString read Get_Encoder write Set_Encoder;
    property Comment: WideString read Get_Comment write Set_Comment;
    property Publisher: WideString read Get_Publisher write Set_Publisher;
    property Tracknum: Integer read Get_Tracknum write Set_Tracknum;
    property Discnum: Integer read Get_Discnum write Set_Discnum;
  end;

{ Forward Decls }

  TXMLMusicSceneDBType = class;
  TXMLSceneReleaseType = class;
  TXMLSceneReleaseTypeList = class;
  TXMLFlagsType = class;
  TXMLFileSystemType = class;
  TXMLFSFileType = class;
  TXMLID3TagType = class;

{ TXMLMusicSceneDBType }

  TXMLMusicSceneDBType = class(TXMLNodeCollection, IXMLMusicSceneDBType)
  protected
    { IXMLMusicSceneDBType }
    function Get_SceneRelease(Index: Integer): IXMLSceneReleaseType;
    function Add: IXMLSceneReleaseType;
    function Insert(const Index: Integer): IXMLSceneReleaseType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSceneReleaseType }

  TXMLSceneReleaseType = class(TXMLNode, IXMLSceneReleaseType)
  protected
    { IXMLSceneReleaseType }
    function Get_Name: WideString;
    function Get_ReleaseGroup: WideString;
    function Get_StoreDate: WideString;
    function Get_RipDate: WideString;
    function Get_Format: WideString;
    function Get_Bitrate: Integer;
    function Get_IsProperRelease: Boolean;
    function Get_ProperReleaseSource: WideString;
    function Get_Totalsize: Int64;
    function Get_Source: WideString;
    function Get_Flags: IXMLFlagsType;
    function Get_ReleaseSrc: WideString;
    function Get_FileSystem: IXMLFileSystemType;
    procedure Set_Name(Value: WideString);
    procedure Set_ReleaseGroup(Value: WideString);
    procedure Set_StoreDate(Value: WideString);
    procedure Set_RipDate(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Bitrate(Value: Integer);
    procedure Set_IsProperRelease(Value: Boolean);
    procedure Set_ProperReleaseSource(Value: WideString);
    procedure Set_Totalsize(Value: Int64);
    procedure Set_Source(Value: WideString);
    procedure Set_ReleaseSrc(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSceneReleaseTypeList }

  TXMLSceneReleaseTypeList = class(TXMLNodeCollection, IXMLSceneReleaseTypeList)
  protected
    { IXMLSceneReleaseTypeList }
    function Add: IXMLSceneReleaseType;
    function Insert(const Index: Integer): IXMLSceneReleaseType;
    function Get_Item(Index: Integer): IXMLSceneReleaseType;
  end;

{ TXMLFlagsType }

  TXMLFlagsType = class(TXMLNode, IXMLFlagsType)
  protected
    { IXMLFlagsType }
    function Get_Promo: Boolean;
    function Get_Retail: Boolean;
    function Get_Bootleg: Boolean;
    function Get_Live: Boolean;
    function Get_Mixed: Boolean;
    function Get_SourceMixed: Boolean;
    function Get_EncodedAsVBR: Boolean;
    procedure Set_Promo(Value: Boolean);
    procedure Set_Retail(Value: Boolean);
    procedure Set_Bootleg(Value: Boolean);
    procedure Set_Live(Value: Boolean);
    procedure Set_Mixed(Value: Boolean);
    procedure Set_SourceMixed(Value: Boolean);
    procedure Set_EncodedAsVBR(Value: Boolean);
  end;

{ TXMLFileSystemType }

  TXMLFileSystemType = class(TXMLNodeCollection, IXMLFileSystemType)
  protected
    { IXMLFileSystemType }
    function Get_FSFile(Index: Integer): IXMLFSFileType;
    function Add: IXMLFSFileType;
    function Insert(const Index: Integer): IXMLFSFileType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFSFileType }

  TXMLFSFileType = class(TXMLNode, IXMLFSFileType)
  protected
    { IXMLFSFileType }
    function Get_Size: Int64;
    function Get_Contenttype: WideString;
    function Get_Name: WideString;
    function Get_Contents: WideString;
    function Get_ImageSrc: WideString;
    function Get_TrackHasSkips: Boolean;
    function Get_TrackSkipOffset: Integer;
    function Get_ID3Tag: IXMLID3TagType;
    procedure Set_Size(Value: Int64);
    procedure Set_Contenttype(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_Contents(Value: WideString);
    procedure Set_ImageSrc(Value: WideString);
    procedure Set_TrackHasSkips(Value: Boolean);
    procedure Set_TrackSkipOffset(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLID3TagType }

  TXMLID3TagType = class(TXMLNode, IXMLID3TagType)
  protected
    { IXMLID3TagType }
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Album: WideString;
    function Get_Length: Integer;
    function Get_Year: Integer;
    function Get_Bitrate: Integer;
    function Get_Genre: WideString;
    function Get_BPM: WideString;
    function Get_Encoder: WideString;
    function Get_Comment: WideString;
    function Get_Publisher: WideString;
    function Get_Tracknum: Integer;
    function Get_Discnum: Integer;
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Album(Value: WideString);
    procedure Set_Length(Value: Integer);
    procedure Set_Year(Value: Integer);
    procedure Set_Bitrate(Value: Integer);
    procedure Set_Genre(Value: WideString);
    procedure Set_BPM(Value: WideString);
    procedure Set_Encoder(Value: WideString);
    procedure Set_Comment(Value: WideString);
    procedure Set_Publisher(Value: WideString);
    procedure Set_Tracknum(Value: Integer);
    procedure Set_Discnum(Value: Integer);
  end;

{ Global Functions }

function GetMusicSceneDB(Doc: IXMLDocument): IXMLMusicSceneDBType;
function LoadMusicSceneDB(const FileName: WideString): IXMLMusicSceneDBType;
function NewMusicSceneDB: IXMLMusicSceneDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetMusicSceneDB(Doc: IXMLDocument): IXMLMusicSceneDBType;
begin
  Result := Doc.GetDocBinding('MusicSceneDB', TXMLMusicSceneDBType, TargetNamespace) as IXMLMusicSceneDBType;
end;

function LoadMusicSceneDB(const FileName: WideString): IXMLMusicSceneDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('MusicSceneDB', TXMLMusicSceneDBType, TargetNamespace) as IXMLMusicSceneDBType;
end;

function NewMusicSceneDB: IXMLMusicSceneDBType;
begin
  Result := NewXMLDocument.GetDocBinding('MusicSceneDB', TXMLMusicSceneDBType, TargetNamespace) as IXMLMusicSceneDBType;
end;

{ TXMLMusicSceneDBType }

procedure TXMLMusicSceneDBType.AfterConstruction;
begin
  RegisterChildNode('SceneRelease', TXMLSceneReleaseType);
  ItemTag := 'SceneRelease';
  ItemInterface := IXMLSceneReleaseType;
  inherited;
end;

function TXMLMusicSceneDBType.Get_SceneRelease(Index: Integer): IXMLSceneReleaseType;
begin
  Result := List[Index] as IXMLSceneReleaseType;
end;

function TXMLMusicSceneDBType.Add: IXMLSceneReleaseType;
begin
  Result := AddItem(-1) as IXMLSceneReleaseType;
end;

function TXMLMusicSceneDBType.Insert(const Index: Integer): IXMLSceneReleaseType;
begin
  Result := AddItem(Index) as IXMLSceneReleaseType;
end;

{ TXMLSceneReleaseType }

procedure TXMLSceneReleaseType.AfterConstruction;
begin
  RegisterChildNode('Flags', TXMLFlagsType);
  RegisterChildNode('FileSystem', TXMLFileSystemType);
  inherited;
end;

function TXMLSceneReleaseType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLSceneReleaseType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_ReleaseGroup: WideString;
begin
  Result := ChildNodes['ReleaseGroup'].Text;
end;

procedure TXMLSceneReleaseType.Set_ReleaseGroup(Value: WideString);
begin
  ChildNodes['ReleaseGroup'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_StoreDate: WideString;
begin
  Result := ChildNodes['StoreDate'].Text;
end;

procedure TXMLSceneReleaseType.Set_StoreDate(Value: WideString);
begin
  ChildNodes['StoreDate'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_RipDate: WideString;
begin
  Result := ChildNodes['RipDate'].Text;
end;

procedure TXMLSceneReleaseType.Set_RipDate(Value: WideString);
begin
  ChildNodes['RipDate'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_Format: WideString;
begin
  Result := ChildNodes['Format'].Text;
end;

procedure TXMLSceneReleaseType.Set_Format(Value: WideString);
begin
  ChildNodes['Format'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_Bitrate: Integer;
begin
  Result := ChildNodes['Bitrate'].NodeValue;
end;

procedure TXMLSceneReleaseType.Set_Bitrate(Value: Integer);
begin
  ChildNodes['Bitrate'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_IsProperRelease: Boolean;
begin
  Result := ChildNodes['IsProperRelease'].NodeValue;
end;

procedure TXMLSceneReleaseType.Set_IsProperRelease(Value: Boolean);
begin
  ChildNodes['IsProperRelease'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_ProperReleaseSource: WideString;
begin
  Result := ChildNodes['ProperReleaseSource'].Text;
end;

procedure TXMLSceneReleaseType.Set_ProperReleaseSource(Value: WideString);
begin
  ChildNodes['ProperReleaseSource'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_Totalsize: Int64;
begin
  Result := ChildNodes['Totalsize'].NodeValue;
end;

procedure TXMLSceneReleaseType.Set_Totalsize(Value: Int64);
begin
  ChildNodes['Totalsize'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_Source: WideString;
begin
  Result := ChildNodes['Source'].Text;
end;

procedure TXMLSceneReleaseType.Set_Source(Value: WideString);
begin
  ChildNodes['Source'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_Flags: IXMLFlagsType;
begin
  Result := ChildNodes['Flags'] as IXMLFlagsType;
end;

function TXMLSceneReleaseType.Get_ReleaseSrc: WideString;
begin
  Result := ChildNodes['ReleaseSrc'].Text;
end;

procedure TXMLSceneReleaseType.Set_ReleaseSrc(Value: WideString);
begin
  ChildNodes['ReleaseSrc'].NodeValue := Value;
end;

function TXMLSceneReleaseType.Get_FileSystem: IXMLFileSystemType;
begin
  Result := ChildNodes['FileSystem'] as IXMLFileSystemType;
end;

{ TXMLSceneReleaseTypeList }

function TXMLSceneReleaseTypeList.Add: IXMLSceneReleaseType;
begin
  Result := AddItem(-1) as IXMLSceneReleaseType;
end;

function TXMLSceneReleaseTypeList.Insert(const Index: Integer): IXMLSceneReleaseType;
begin
  Result := AddItem(Index) as IXMLSceneReleaseType;
end;
function TXMLSceneReleaseTypeList.Get_Item(Index: Integer): IXMLSceneReleaseType;
begin
  Result := List[Index] as IXMLSceneReleaseType;
end;

{ TXMLFlagsType }

function TXMLFlagsType.Get_Promo: Boolean;
begin
  Result := ChildNodes['Promo'].NodeValue;
end;

procedure TXMLFlagsType.Set_Promo(Value: Boolean);
begin
  ChildNodes['Promo'].NodeValue := Value;
end;

function TXMLFlagsType.Get_Retail: Boolean;
begin
  Result := ChildNodes['Retail'].NodeValue;
end;

procedure TXMLFlagsType.Set_Retail(Value: Boolean);
begin
  ChildNodes['Retail'].NodeValue := Value;
end;

function TXMLFlagsType.Get_Bootleg: Boolean;
begin
  Result := ChildNodes['Bootleg'].NodeValue;
end;

procedure TXMLFlagsType.Set_Bootleg(Value: Boolean);
begin
  ChildNodes['Bootleg'].NodeValue := Value;
end;

function TXMLFlagsType.Get_Live: Boolean;
begin
  Result := ChildNodes['Live'].NodeValue;
end;

procedure TXMLFlagsType.Set_Live(Value: Boolean);
begin
  ChildNodes['Live'].NodeValue := Value;
end;

function TXMLFlagsType.Get_Mixed: Boolean;
begin
  Result := ChildNodes['Mixed'].NodeValue;
end;

procedure TXMLFlagsType.Set_Mixed(Value: Boolean);
begin
  ChildNodes['Mixed'].NodeValue := Value;
end;

function TXMLFlagsType.Get_SourceMixed: Boolean;
begin
  Result := ChildNodes['SourceMixed'].NodeValue;
end;

procedure TXMLFlagsType.Set_SourceMixed(Value: Boolean);
begin
  ChildNodes['SourceMixed'].NodeValue := Value;
end;

function TXMLFlagsType.Get_EncodedAsVBR: Boolean;
begin
  Result := ChildNodes['EncodedAsVBR'].NodeValue;
end;

procedure TXMLFlagsType.Set_EncodedAsVBR(Value: Boolean);
begin
  ChildNodes['EncodedAsVBR'].NodeValue := Value;
end;

{ TXMLFileSystemType }

procedure TXMLFileSystemType.AfterConstruction;
begin
  RegisterChildNode('FSFile', TXMLFSFileType);
  ItemTag := 'FSFile';
  ItemInterface := IXMLFSFileType;
  inherited;
end;

function TXMLFileSystemType.Get_FSFile(Index: Integer): IXMLFSFileType;
begin
  Result := List[Index] as IXMLFSFileType;
end;

function TXMLFileSystemType.Add: IXMLFSFileType;
begin                                                               
  Result := AddItem(-1) as IXMLFSFileType;
end;

function TXMLFileSystemType.Insert(const Index: Integer): IXMLFSFileType;
begin
  Result := AddItem(Index) as IXMLFSFileType;
end;

{ TXMLFSFileType }

procedure TXMLFSFileType.AfterConstruction;
begin
  RegisterChildNode('ID3Tag', TXMLID3TagType);
  inherited;
end;

function TXMLFSFileType.Get_Size: Int64;
begin
  Result := AttributeNodes['size'].NodeValue;
end;

procedure TXMLFSFileType.Set_Size(Value: Int64);
begin
  SetAttribute('size', Value);
end;

function TXMLFSFileType.Get_Contenttype: WideString;
begin
  Result := AttributeNodes['content-type'].Text;
end;

procedure TXMLFSFileType.Set_Contenttype(Value: WideString);
begin
  SetAttribute('content-type', Value);
end;

function TXMLFSFileType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLFSFileType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLFSFileType.Get_Contents: WideString;
begin
  Result := ChildNodes['Contents'].Text;
end;

procedure TXMLFSFileType.Set_Contents(Value: WideString);
begin
  ChildNodes['Contents'].NodeValue := Value;
end;

function TXMLFSFileType.Get_ImageSrc: WideString;
begin
  Result := ChildNodes['ImageSrc'].Text;
end;

procedure TXMLFSFileType.Set_ImageSrc(Value: WideString);
begin
  ChildNodes['ImageSrc'].NodeValue := Value;
end;

function TXMLFSFileType.Get_TrackHasSkips: Boolean;
begin
  Result := ChildNodes['TrackHasSkips'].NodeValue;
end;

procedure TXMLFSFileType.Set_TrackHasSkips(Value: Boolean);
begin
  ChildNodes['TrackHasSkips'].NodeValue := Value;
end;

function TXMLFSFileType.Get_TrackSkipOffset: Integer;
begin
  Result := ChildNodes['TrackSkipOffset'].NodeValue;
end;

procedure TXMLFSFileType.Set_TrackSkipOffset(Value: Integer);
begin
  ChildNodes['TrackSkipOffset'].NodeValue := Value;
end;

function TXMLFSFileType.Get_ID3Tag: IXMLID3TagType;
begin
  Result := ChildNodes['ID3Tag'] as IXMLID3TagType;
end;

{ TXMLID3TagType }

function TXMLID3TagType.Get_Artist: WideString;
begin
  Result := ChildNodes['Artist'].Text;
end;

procedure TXMLID3TagType.Set_Artist(Value: WideString);
begin
  ChildNodes['Artist'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Title: WideString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLID3TagType.Set_Title(Value: WideString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Album: WideString;
begin
  Result := ChildNodes['Album'].Text;
end;

procedure TXMLID3TagType.Set_Album(Value: WideString);
begin
  ChildNodes['Album'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Length: Integer;
begin
  Result := ChildNodes['Length'].NodeValue;
end;

procedure TXMLID3TagType.Set_Length(Value: Integer);
begin
  ChildNodes['Length'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Year: Integer;
begin
  Result := ChildNodes['Year'].NodeValue;
end;

procedure TXMLID3TagType.Set_Year(Value: Integer);
begin
  ChildNodes['Year'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Bitrate: Integer;
begin
  Result := ChildNodes['Bitrate'].NodeValue;
end;

procedure TXMLID3TagType.Set_Bitrate(Value: Integer);
begin
  ChildNodes['Bitrate'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Genre: WideString;
begin
  Result := ChildNodes['Genre'].Text;
end;

procedure TXMLID3TagType.Set_Genre(Value: WideString);
begin
  ChildNodes['Genre'].NodeValue := Value;
end;

function TXMLID3TagType.Get_BPM: WideString;
begin
  Result := ChildNodes['BPM'].Text;
end;

procedure TXMLID3TagType.Set_BPM(Value: WideString);
begin
  ChildNodes['BPM'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Encoder: WideString;
begin
  Result := ChildNodes['Encoder'].Text;
end;

procedure TXMLID3TagType.Set_Encoder(Value: WideString);
begin
  ChildNodes['Encoder'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Comment: WideString;
begin
  Result := ChildNodes['Comment'].Text;
end;

procedure TXMLID3TagType.Set_Comment(Value: WideString);
begin
  ChildNodes['Comment'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Publisher: WideString;
begin
  Result := ChildNodes['Publisher'].Text;
end;

procedure TXMLID3TagType.Set_Publisher(Value: WideString);
begin
  ChildNodes['Publisher'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Tracknum: Integer;
begin
  Result := ChildNodes['Tracknum'].NodeValue;
end;

procedure TXMLID3TagType.Set_Tracknum(Value: Integer);
begin
  ChildNodes['Tracknum'].NodeValue := Value;
end;

function TXMLID3TagType.Get_Discnum: Integer;
begin
  Result := ChildNodes['Discnum'].NodeValue;
end;

procedure TXMLID3TagType.Set_Discnum(Value: Integer);
begin
  ChildNodes['Discnum'].NodeValue := Value;
end;

end. 