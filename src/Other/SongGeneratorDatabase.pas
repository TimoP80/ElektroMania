
{****************************************************************************************}
{                                                                                        }
{                                    XML Data Binding                                    }
{                                                                                        }
{         Generated on: 13.9.2007 21:37:22                                               }
{       Generated from: C:\CodeProjects\SuperstarDJ\data\XML\SongGeneratorDatabase.xml   }
{   Settings stored in: C:\CodeProjects\SuperstarDJ\data\XML\SongGeneratorDatabase.xdb   }
{                                                                                        }
{****************************************************************************************}

unit SongGeneratorDatabase;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLSongDataBaseType = interface;
  IXMLGenreType = interface;
  IXMLGenreTypeList = interface;
  IXMLSubGenresType = interface;
  IXMLSubGenreType = interface;
  IXMLRecordInfoTextType = interface;
  IXMLVA_EntriesType = interface;
  IXMLCompilationNamesType = interface;
  IXMLNameGroupType = interface;
  IXMLNameType = interface;
  IXMLRandomReleaseCountType = interface;
  IXMLRecordLabelsType = interface;
  IXMLLabel_nameType = interface;
  IXMLMixArtistType = interface;
  IXMLMixArtistTypeList = interface;
  IXMLArtistNamesType = interface;
  IXMLSongNamesType = interface;
  IXMLGlobalRecordLabelsType = interface;
  IXMLGRecordLabelType = interface;
  IXMLReleaseType = interface;
  IXMLReleaseTypeList = interface;
  IXMLTrackVersionType = interface;

{ IXMLSongDataBaseType }

  IXMLSongDataBaseType = interface(IXMLNode)
    ['{53906313-A678-4C4E-BA25-E88EBB6F65DF}']
    { Property Accessors }
    function Get_Genre: IXMLGenreTypeList;
    function Get_ReleaseType: IXMLReleaseTypeList;
    { Methods & Properties }
    property Genre: IXMLGenreTypeList read Get_Genre;
    property ReleaseType: IXMLReleaseTypeList read Get_ReleaseType;
  end;

{ IXMLGenreType }

  IXMLGenreType = interface(IXMLNode)
    ['{5A57BCBC-EFE5-45F9-BE53-D817B6DF4F71}']
    { Property Accessors }
    function Get_Displayname: WideString;
    function Get_LengthBase: Integer;
    function Get_RandomModifier: Integer;
    function Get_Descriptivename: WideString;
    function Get_Nonremix_append_string: WideString;
    function Get_SubGenres: IXMLSubGenresType;
    function Get_RecordInfoText: IXMLRecordInfoTextType;
    function Get_CompilationNames: IXMLCompilationNamesType;
    function Get_ArtistNames: IXMLArtistNamesType;
    function Get_SongNames: IXMLSongNamesType;
    function Get_SubGenreArtistOverrides: WideString;
    function Get_GlobalRecordLabels: IXMLGlobalRecordLabelsType;
    function Get_SubGenreSongNameOverrides: WideString;
    procedure Set_Displayname(Value: WideString);
    procedure Set_LengthBase(Value: Integer);
    procedure Set_RandomModifier(Value: Integer);
    procedure Set_Descriptivename(Value: WideString);
    procedure Set_Nonremix_append_string(Value: WideString);
    procedure Set_SubGenreArtistOverrides(Value: WideString);
    procedure Set_SubGenreSongNameOverrides(Value: WideString);
    { Methods & Properties }
    property Displayname: WideString read Get_Displayname write Set_Displayname;
    property LengthBase: Integer read Get_LengthBase write Set_LengthBase;
    property RandomModifier: Integer read Get_RandomModifier write Set_RandomModifier;
    property Descriptivename: WideString read Get_Descriptivename write Set_Descriptivename;
    property Nonremix_append_string: WideString read Get_Nonremix_append_string write Set_Nonremix_append_string;
    property SubGenres: IXMLSubGenresType read Get_SubGenres;
    property RecordInfoText: IXMLRecordInfoTextType read Get_RecordInfoText;
    property CompilationNames: IXMLCompilationNamesType read Get_CompilationNames;
    property ArtistNames: IXMLArtistNamesType read Get_ArtistNames;
    property SongNames: IXMLSongNamesType read Get_SongNames;
    property SubGenreArtistOverrides: WideString read Get_SubGenreArtistOverrides write Set_SubGenreArtistOverrides;
    property GlobalRecordLabels: IXMLGlobalRecordLabelsType read Get_GlobalRecordLabels;
    property SubGenreSongNameOverrides: WideString read Get_SubGenreSongNameOverrides write Set_SubGenreSongNameOverrides;
  end;

{ IXMLGenreTypeList }

  IXMLGenreTypeList = interface(IXMLNodeCollection)
    ['{BAA7C27E-B7CD-488F-A452-CF3A712AA440}']
    { Methods & Properties }
    function Add: IXMLGenreType;
    function Insert(const Index: Integer): IXMLGenreType;
    function Get_Item(Index: Integer): IXMLGenreType;
    property Items[Index: Integer]: IXMLGenreType read Get_Item; default;
  end;

{ IXMLSubGenresType }

  IXMLSubGenresType = interface(IXMLNodeCollection)
    ['{6BADA3A6-6BF9-49C9-9F94-784675C5D3EE}']
    { Property Accessors }
    function Get_SubGenre(Index: Integer): IXMLSubGenreType;
    { Methods & Properties }
    function Add: IXMLSubGenreType;
    function Insert(const Index: Integer): IXMLSubGenreType;
    property SubGenre[Index: Integer]: IXMLSubGenreType read Get_SubGenre; default;
  end;

{ IXMLSubGenreType }

  IXMLSubGenreType = interface(IXMLNode)
    ['{6D097BC5-45C2-4BF9-B885-BD398465BF1E}']
    { Property Accessors }
    function Get_Min_bpm: Integer;
    function Get_Bpm_random_mod: Integer;
    function Get_Override_length: Integer;
    function Get_Length_base_override: Integer;
    function Get_Length_mod_override: Integer;
    function Get_Font: WideString;
    procedure Set_Min_bpm(Value: Integer);
    procedure Set_Bpm_random_mod(Value: Integer);
    procedure Set_Override_length(Value: Integer);
    procedure Set_Length_base_override(Value: Integer);
    procedure Set_Length_mod_override(Value: Integer);
    procedure Set_Font(Value: WideString);
    { Methods & Properties }
    property Min_bpm: Integer read Get_Min_bpm write Set_Min_bpm;
    property Bpm_random_mod: Integer read Get_Bpm_random_mod write Set_Bpm_random_mod;
    property Override_length: Integer read Get_Override_length write Set_Override_length;
    property Length_base_override: Integer read Get_Length_base_override write Set_Length_base_override;
    property Length_mod_override: Integer read Get_Length_mod_override write Set_Length_mod_override;
    property Font: WideString read Get_Font write Set_Font;
  end;

{ IXMLRecordInfoTextType }

  IXMLRecordInfoTextType = interface(IXMLNode)
    ['{7B3E8960-102F-4743-920D-EE08487E70FC}']
    { Property Accessors }
    function Get_VA_Entries: IXMLVA_EntriesType;
    function Get_SingleRel_Entries: WideString;
    procedure Set_SingleRel_Entries(Value: WideString);
    { Methods & Properties }
    property VA_Entries: IXMLVA_EntriesType read Get_VA_Entries;
    property SingleRel_Entries: WideString read Get_SingleRel_Entries write Set_SingleRel_Entries;
  end;

{ IXMLVA_EntriesType }

  IXMLVA_EntriesType = interface(IXMLNode)
    ['{6C235DEB-F4F3-4808-B563-8C10540A127F}']
    { Property Accessors }
    function Get_Text: WideString;
    procedure Set_Text(Value: WideString);
    { Methods & Properties }
    property Text: WideString read Get_Text write Set_Text;
  end;

{ IXMLCompilationNamesType }

  IXMLCompilationNamesType = interface(IXMLNodeCollection)
    ['{0F9FF526-27BB-4B28-BC3E-A44E16C7D712}']
    { Property Accessors }
    function Get_NameGroup(Index: Integer): IXMLNameGroupType;
    { Methods & Properties }
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
    property NameGroup[Index: Integer]: IXMLNameGroupType read Get_NameGroup; default;
  end;

{ IXMLNameGroupType }

  IXMLNameGroupType = interface(IXMLNode)
    ['{75CCE79B-B02A-4624-B275-F20839D5A9ED}']
    { Property Accessors }
    function Get_FixSubGenre: WideString;
    function Get_FixedSubGenreIndex: Integer;
    function Get_MinimumYear: Integer;
    function Get_MaximumYear: Integer;
    function Get_Flags: WideString;
    function Get_MinimumCDCount: Integer;
    function Get_MaximumCDCount: Integer;
    function Get_Name: IXMLNameType;
    function Get_RandomReleaseCount: IXMLRandomReleaseCountType;
    function Get_RecordLabels: IXMLRecordLabelsType;
    function Get_ArtistNameOverrides: WideString;
    function Get_MixArtist: IXMLMixArtistTypeList;
    procedure Set_FixSubGenre(Value: WideString);
    procedure Set_FixedSubGenreIndex(Value: Integer);
    procedure Set_MinimumYear(Value: Integer);
    procedure Set_MaximumYear(Value: Integer);
    procedure Set_Flags(Value: WideString);
    procedure Set_MinimumCDCount(Value: Integer);
    procedure Set_MaximumCDCount(Value: Integer);
    procedure Set_ArtistNameOverrides(Value: WideString);
    { Methods & Properties }
    property FixSubGenre: WideString read Get_FixSubGenre write Set_FixSubGenre;
    property FixedSubGenreIndex: Integer read Get_FixedSubGenreIndex write Set_FixedSubGenreIndex;
    property MinimumYear: Integer read Get_MinimumYear write Set_MinimumYear;
    property MaximumYear: Integer read Get_MaximumYear write Set_MaximumYear;
    property Flags: WideString read Get_Flags write Set_Flags;
    property MinimumCDCount: Integer read Get_MinimumCDCount write Set_MinimumCDCount;
    property MaximumCDCount: Integer read Get_MaximumCDCount write Set_MaximumCDCount;
    property Name: IXMLNameType read Get_Name;
    property RandomReleaseCount: IXMLRandomReleaseCountType read Get_RandomReleaseCount;
    property RecordLabels: IXMLRecordLabelsType read Get_RecordLabels;
    property ArtistNameOverrides: WideString read Get_ArtistNameOverrides write Set_ArtistNameOverrides;
    property MixArtist: IXMLMixArtistTypeList read Get_MixArtist;
  end;

{ IXMLNameType }

  IXMLNameType = interface(IXMLNode)
    ['{617DC1AC-A359-4655-83B0-D50FF7DA9452}']
    { Property Accessors }
    function Get_Volumeprefix: WideString;
    function Get_Counttype: WideString;
    procedure Set_Volumeprefix(Value: WideString);
    procedure Set_Counttype(Value: WideString);
    { Methods & Properties }
    property Volumeprefix: WideString read Get_Volumeprefix write Set_Volumeprefix;
    property Counttype: WideString read Get_Counttype write Set_Counttype;
  end;

{ IXMLRandomReleaseCountType }

  IXMLRandomReleaseCountType = interface(IXMLNode)
    ['{03F24726-BBFF-4CF3-8A40-FBAAE5498033}']
    { Property Accessors }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
    { Methods & Properties }
    property Min: Integer read Get_Min write Set_Min;
    property Max: Integer read Get_Max write Set_Max;
  end;

{ IXMLRecordLabelsType }

  IXMLRecordLabelsType = interface(IXMLNodeCollection)
    ['{D2FD221F-717C-4265-A9F5-E24E5F7C2389}']
    { Property Accessors }
    function Get_Label_name(Index: Integer): IXMLLabel_nameType;
    { Methods & Properties }
    function Add: IXMLLabel_nameType;
    function Insert(const Index: Integer): IXMLLabel_nameType;
    property Label_name[Index: Integer]: IXMLLabel_nameType read Get_Label_name; default;
  end;

{ IXMLLabel_nameType }

  IXMLLabel_nameType = interface(IXMLNode)
    ['{F0AE8C71-F53B-45BB-BF46-10EF2518A530}']
    { Property Accessors }
    function Get_Rel_id_template: WideString;
    procedure Set_Rel_id_template(Value: WideString);
    { Methods & Properties }
    property Rel_id_template: WideString read Get_Rel_id_template write Set_Rel_id_template;
  end;

{ IXMLMixArtistType }

  IXMLMixArtistType = interface(IXMLNode)
    ['{C9A6A367-F6A3-4E21-B324-A179A535CD23}']
    { Property Accessors }
    function Get_Type_: WideString;
    procedure Set_Type_(Value: WideString);
    { Methods & Properties }
    property Type_: WideString read Get_Type_ write Set_Type_;
  end;

{ IXMLMixArtistTypeList }

  IXMLMixArtistTypeList = interface(IXMLNodeCollection)
    ['{A57A67CF-CCB3-4B74-8763-86FFFCCB47B8}']
    { Methods & Properties }
    function Add: IXMLMixArtistType;
    function Insert(const Index: Integer): IXMLMixArtistType;
    function Get_Item(Index: Integer): IXMLMixArtistType;
    property Items[Index: Integer]: IXMLMixArtistType read Get_Item; default;
  end;

{ IXMLArtistNamesType }

  IXMLArtistNamesType = interface(IXMLNodeCollection)
    ['{6016E21B-33EE-4281-9694-EB8CC9FD8E99}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLSongNamesType }

  IXMLSongNamesType = interface(IXMLNodeCollection)
    ['{1B2BC032-0360-4B0C-B021-8F6D632CE103}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLGlobalRecordLabelsType }

  IXMLGlobalRecordLabelsType = interface(IXMLNodeCollection)
    ['{845ACB9A-069E-40F6-B03B-4474A0364DF8}']
    { Property Accessors }
    function Get_GRecordLabel(Index: Integer): IXMLGRecordLabelType;
    { Methods & Properties }
    function Add: IXMLGRecordLabelType;
    function Insert(const Index: Integer): IXMLGRecordLabelType;
    property GRecordLabel[Index: Integer]: IXMLGRecordLabelType read Get_GRecordLabel; default;
  end;

{ IXMLGRecordLabelType }

  IXMLGRecordLabelType = interface(IXMLNode)
    ['{AA29BB68-3860-4386-B450-6986BFE1503A}']
    { Property Accessors }
    function Get_Rel_id_template: WideString;
    procedure Set_Rel_id_template(Value: WideString);
    { Methods & Properties }
    property Rel_id_template: WideString read Get_Rel_id_template write Set_Rel_id_template;
  end;

{ IXMLReleaseType }

  IXMLReleaseType = interface(IXMLNodeCollection)
    ['{D8F86F59-8C3D-4A7A-8C23-77866DB343EC}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Displayname: WideString;
    function Get_SourceTag: WideString;
    function Get_TotalMaxLength: Integer;
    function Get_AllowRandomArtists: Integer;
    function Get_TrackFormatting: WideString;
    function Get_Remixes: Integer;
    function Get_TrackVersion(Index: Integer): IXMLTrackVersionType;
    procedure Set_Name(Value: WideString);
    procedure Set_Displayname(Value: WideString);
    procedure Set_SourceTag(Value: WideString);
    procedure Set_TotalMaxLength(Value: Integer);
    procedure Set_AllowRandomArtists(Value: Integer);
    procedure Set_TrackFormatting(Value: WideString);
    procedure Set_Remixes(Value: Integer);
    { Methods & Properties }
    function Add: IXMLTrackVersionType;
    function Insert(const Index: Integer): IXMLTrackVersionType;
    property Name: WideString read Get_Name write Set_Name;
    property Displayname: WideString read Get_Displayname write Set_Displayname;
    property SourceTag: WideString read Get_SourceTag write Set_SourceTag;
    property TotalMaxLength: Integer read Get_TotalMaxLength write Set_TotalMaxLength;
    property AllowRandomArtists: Integer read Get_AllowRandomArtists write Set_AllowRandomArtists;
    property TrackFormatting: WideString read Get_TrackFormatting write Set_TrackFormatting;
    property Remixes: Integer read Get_Remixes write Set_Remixes;
    property TrackVersion[Index: Integer]: IXMLTrackVersionType read Get_TrackVersion; default;
  end;

{ IXMLReleaseTypeList }

  IXMLReleaseTypeList = interface(IXMLNodeCollection)
    ['{FCE97484-7DA6-4328-8651-B6F67E0309A2}']
    { Methods & Properties }
    function Add: IXMLReleaseType;
    function Insert(const Index: Integer): IXMLReleaseType;
    function Get_Item(Index: Integer): IXMLReleaseType;
    property Items[Index: Integer]: IXMLReleaseType read Get_Item; default;
  end;

{ IXMLTrackVersionType }

  IXMLTrackVersionType = interface(IXMLNodeCollection)
    ['{703C9D11-C897-477F-9943-71D03B20A444}']
    { Property Accessors }
    function Get_TrackNum: Integer;
    function Get_Lengthmin: Integer;
    function Get_Lengthmod: Integer;
    function Get_RandomTrackname: WideString;
    function Get_Type_(Index: Integer): WideString;
    procedure Set_TrackNum(Value: Integer);
    procedure Set_Lengthmin(Value: Integer);
    procedure Set_Lengthmod(Value: Integer);
    procedure Set_RandomTrackname(Value: WideString);
    { Methods & Properties }
    function Add(const Type_: WideString): IXMLNode;
    function Insert(const Index: Integer; const Type_: WideString): IXMLNode;
    property TrackNum: Integer read Get_TrackNum write Set_TrackNum;
    property Lengthmin: Integer read Get_Lengthmin write Set_Lengthmin;
    property Lengthmod: Integer read Get_Lengthmod write Set_Lengthmod;
    property RandomTrackname: WideString read Get_RandomTrackname write Set_RandomTrackname;
    property Type_[Index: Integer]: WideString read Get_Type_; default;
  end;

{ Forward Decls }

  TXMLSongDataBaseType = class;
  TXMLGenreType = class;
  TXMLGenreTypeList = class;
  TXMLSubGenresType = class;
  TXMLSubGenreType = class;
  TXMLRecordInfoTextType = class;
  TXMLVA_EntriesType = class;
  TXMLCompilationNamesType = class;
  TXMLNameGroupType = class;
  TXMLNameType = class;
  TXMLRandomReleaseCountType = class;
  TXMLRecordLabelsType = class;
  TXMLLabel_nameType = class;
  TXMLMixArtistType = class;
  TXMLMixArtistTypeList = class;
  TXMLArtistNamesType = class;
  TXMLSongNamesType = class;
  TXMLGlobalRecordLabelsType = class;
  TXMLGRecordLabelType = class;
  TXMLReleaseType = class;
  TXMLReleaseTypeList = class;
  TXMLTrackVersionType = class;

{ TXMLSongDataBaseType }

  TXMLSongDataBaseType = class(TXMLNode, IXMLSongDataBaseType)
  private
    FGenre: IXMLGenreTypeList;
    FReleaseType: IXMLReleaseTypeList;
  protected
    { IXMLSongDataBaseType }
    function Get_Genre: IXMLGenreTypeList;
    function Get_ReleaseType: IXMLReleaseTypeList;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGenreType }

  TXMLGenreType = class(TXMLNode, IXMLGenreType)
  protected
    { IXMLGenreType }
    function Get_Displayname: WideString;
    function Get_LengthBase: Integer;
    function Get_RandomModifier: Integer;
    function Get_Descriptivename: WideString;
    function Get_Nonremix_append_string: WideString;
    function Get_SubGenres: IXMLSubGenresType;
    function Get_RecordInfoText: IXMLRecordInfoTextType;
    function Get_CompilationNames: IXMLCompilationNamesType;
    function Get_ArtistNames: IXMLArtistNamesType;
    function Get_SongNames: IXMLSongNamesType;
    function Get_SubGenreArtistOverrides: WideString;
    function Get_GlobalRecordLabels: IXMLGlobalRecordLabelsType;
    function Get_SubGenreSongNameOverrides: WideString;
    procedure Set_Displayname(Value: WideString);
    procedure Set_LengthBase(Value: Integer);
    procedure Set_RandomModifier(Value: Integer);
    procedure Set_Descriptivename(Value: WideString);
    procedure Set_Nonremix_append_string(Value: WideString);
    procedure Set_SubGenreArtistOverrides(Value: WideString);
    procedure Set_SubGenreSongNameOverrides(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGenreTypeList }

  TXMLGenreTypeList = class(TXMLNodeCollection, IXMLGenreTypeList)
  protected
    { IXMLGenreTypeList }
    function Add: IXMLGenreType;
    function Insert(const Index: Integer): IXMLGenreType;
    function Get_Item(Index: Integer): IXMLGenreType;
  end;

{ TXMLSubGenresType }

  TXMLSubGenresType = class(TXMLNodeCollection, IXMLSubGenresType)
  protected
    { IXMLSubGenresType }
    function Get_SubGenre(Index: Integer): IXMLSubGenreType;
    function Add: IXMLSubGenreType;
    function Insert(const Index: Integer): IXMLSubGenreType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSubGenreType }

  TXMLSubGenreType = class(TXMLNode, IXMLSubGenreType)
  protected
    { IXMLSubGenreType }
    function Get_Min_bpm: Integer;
    function Get_Bpm_random_mod: Integer;
    function Get_Override_length: Integer;
    function Get_Length_base_override: Integer;
    function Get_Length_mod_override: Integer;
    function Get_Font: WideString;
    procedure Set_Min_bpm(Value: Integer);
    procedure Set_Bpm_random_mod(Value: Integer);
    procedure Set_Override_length(Value: Integer);
    procedure Set_Length_base_override(Value: Integer);
    procedure Set_Length_mod_override(Value: Integer);
    procedure Set_Font(Value: WideString);
  end;

{ TXMLRecordInfoTextType }

  TXMLRecordInfoTextType = class(TXMLNode, IXMLRecordInfoTextType)
  protected
    { IXMLRecordInfoTextType }
    function Get_VA_Entries: IXMLVA_EntriesType;
    function Get_SingleRel_Entries: WideString;
    procedure Set_SingleRel_Entries(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLVA_EntriesType }

  TXMLVA_EntriesType = class(TXMLNode, IXMLVA_EntriesType)
  protected
    { IXMLVA_EntriesType }
    function Get_Text: WideString;
    procedure Set_Text(Value: WideString);
  end;

{ TXMLCompilationNamesType }

  TXMLCompilationNamesType = class(TXMLNodeCollection, IXMLCompilationNamesType)
  protected
    { IXMLCompilationNamesType }
    function Get_NameGroup(Index: Integer): IXMLNameGroupType;
    function Add: IXMLNameGroupType;
    function Insert(const Index: Integer): IXMLNameGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNameGroupType }

  TXMLNameGroupType = class(TXMLNode, IXMLNameGroupType)
  private
    FMixArtist: IXMLMixArtistTypeList;
  protected
    { IXMLNameGroupType }
    function Get_FixSubGenre: WideString;
    function Get_FixedSubGenreIndex: Integer;
    function Get_MinimumYear: Integer;
    function Get_MaximumYear: Integer;
    function Get_Flags: WideString;
    function Get_MinimumCDCount: Integer;
    function Get_MaximumCDCount: Integer;
    function Get_Name: IXMLNameType;
    function Get_RandomReleaseCount: IXMLRandomReleaseCountType;
    function Get_RecordLabels: IXMLRecordLabelsType;
    function Get_ArtistNameOverrides: WideString;
    function Get_MixArtist: IXMLMixArtistTypeList;
    procedure Set_FixSubGenre(Value: WideString);
    procedure Set_FixedSubGenreIndex(Value: Integer);
    procedure Set_MinimumYear(Value: Integer);
    procedure Set_MaximumYear(Value: Integer);
    procedure Set_Flags(Value: WideString);
    procedure Set_MinimumCDCount(Value: Integer);
    procedure Set_MaximumCDCount(Value: Integer);
    procedure Set_ArtistNameOverrides(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNameType }

  TXMLNameType = class(TXMLNode, IXMLNameType)
  protected
    { IXMLNameType }
    function Get_Volumeprefix: WideString;
    function Get_Counttype: WideString;
    procedure Set_Volumeprefix(Value: WideString);
    procedure Set_Counttype(Value: WideString);
  end;

{ TXMLRandomReleaseCountType }

  TXMLRandomReleaseCountType = class(TXMLNode, IXMLRandomReleaseCountType)
  protected
    { IXMLRandomReleaseCountType }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
  end;

{ TXMLRecordLabelsType }

  TXMLRecordLabelsType = class(TXMLNodeCollection, IXMLRecordLabelsType)
  protected
    { IXMLRecordLabelsType }
    function Get_Label_name(Index: Integer): IXMLLabel_nameType;
    function Add: IXMLLabel_nameType;
    function Insert(const Index: Integer): IXMLLabel_nameType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLabel_nameType }

  TXMLLabel_nameType = class(TXMLNode, IXMLLabel_nameType)
  protected
    { IXMLLabel_nameType }
    function Get_Rel_id_template: WideString;
    procedure Set_Rel_id_template(Value: WideString);
  end;

{ TXMLMixArtistType }

  TXMLMixArtistType = class(TXMLNode, IXMLMixArtistType)
  protected
    { IXMLMixArtistType }
    function Get_Type_: WideString;
    procedure Set_Type_(Value: WideString);
  end;

{ TXMLMixArtistTypeList }

  TXMLMixArtistTypeList = class(TXMLNodeCollection, IXMLMixArtistTypeList)
  protected
    { IXMLMixArtistTypeList }
    function Add: IXMLMixArtistType;
    function Insert(const Index: Integer): IXMLMixArtistType;
    function Get_Item(Index: Integer): IXMLMixArtistType;
  end;

{ TXMLArtistNamesType }

  TXMLArtistNamesType = class(TXMLNodeCollection, IXMLArtistNamesType)
  protected
    { IXMLArtistNamesType }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongNamesType }

  TXMLSongNamesType = class(TXMLNodeCollection, IXMLSongNamesType)
  protected
    { IXMLSongNamesType }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGlobalRecordLabelsType }

  TXMLGlobalRecordLabelsType = class(TXMLNodeCollection, IXMLGlobalRecordLabelsType)
  protected
    { IXMLGlobalRecordLabelsType }
    function Get_GRecordLabel(Index: Integer): IXMLGRecordLabelType;
    function Add: IXMLGRecordLabelType;
    function Insert(const Index: Integer): IXMLGRecordLabelType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGRecordLabelType }

  TXMLGRecordLabelType = class(TXMLNode, IXMLGRecordLabelType)
  protected
    { IXMLGRecordLabelType }
    function Get_Rel_id_template: WideString;
    procedure Set_Rel_id_template(Value: WideString);
  end;

{ TXMLReleaseType }

  TXMLReleaseType = class(TXMLNodeCollection, IXMLReleaseType)
  protected
    { IXMLReleaseType }
    function Get_Name: WideString;
    function Get_Displayname: WideString;
    function Get_SourceTag: WideString;
    function Get_TotalMaxLength: Integer;
    function Get_AllowRandomArtists: Integer;
    function Get_TrackFormatting: WideString;
    function Get_Remixes: Integer;
    function Get_TrackVersion(Index: Integer): IXMLTrackVersionType;
    procedure Set_Name(Value: WideString);
    procedure Set_Displayname(Value: WideString);
    procedure Set_SourceTag(Value: WideString);
    procedure Set_TotalMaxLength(Value: Integer);
    procedure Set_AllowRandomArtists(Value: Integer);
    procedure Set_TrackFormatting(Value: WideString);
    procedure Set_Remixes(Value: Integer);
    function Add: IXMLTrackVersionType;
    function Insert(const Index: Integer): IXMLTrackVersionType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseTypeList }

  TXMLReleaseTypeList = class(TXMLNodeCollection, IXMLReleaseTypeList)
  protected
    { IXMLReleaseTypeList }
    function Add: IXMLReleaseType;
    function Insert(const Index: Integer): IXMLReleaseType;
    function Get_Item(Index: Integer): IXMLReleaseType;
  end;

{ TXMLTrackVersionType }

  TXMLTrackVersionType = class(TXMLNodeCollection, IXMLTrackVersionType)
  protected
    { IXMLTrackVersionType }
    function Get_TrackNum: Integer;
    function Get_Lengthmin: Integer;
    function Get_Lengthmod: Integer;
    function Get_RandomTrackname: WideString;
    function Get_Type_(Index: Integer): WideString;
    procedure Set_TrackNum(Value: Integer);
    procedure Set_Lengthmin(Value: Integer);
    procedure Set_Lengthmod(Value: Integer);
    procedure Set_RandomTrackname(Value: WideString);
    function Add(const Type_: WideString): IXMLNode;
    function Insert(const Index: Integer; const Type_: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetSongDataBase(Doc: IXMLDocument): IXMLSongDataBaseType;
function LoadSongDataBase(const FileName: WideString): IXMLSongDataBaseType;
function NewSongDataBase: IXMLSongDataBaseType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetSongDataBase(Doc: IXMLDocument): IXMLSongDataBaseType;
begin
  Result := Doc.GetDocBinding('SongDataBase', TXMLSongDataBaseType, TargetNamespace) as IXMLSongDataBaseType;
end;

function LoadSongDataBase(const FileName: WideString): IXMLSongDataBaseType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('SongDataBase', TXMLSongDataBaseType, TargetNamespace) as IXMLSongDataBaseType;
end;

function NewSongDataBase: IXMLSongDataBaseType;
begin
  Result := NewXMLDocument.GetDocBinding('SongDataBase', TXMLSongDataBaseType, TargetNamespace) as IXMLSongDataBaseType;
end;

{ TXMLSongDataBaseType }

procedure TXMLSongDataBaseType.AfterConstruction;
begin
  RegisterChildNode('Genre', TXMLGenreType);
  RegisterChildNode('ReleaseType', TXMLReleaseType);
  FGenre := CreateCollection(TXMLGenreTypeList, IXMLGenreType, 'Genre') as IXMLGenreTypeList;
  FReleaseType := CreateCollection(TXMLReleaseTypeList, IXMLReleaseType, 'ReleaseType') as IXMLReleaseTypeList;
  inherited;
end;

function TXMLSongDataBaseType.Get_Genre: IXMLGenreTypeList;
begin
  Result := FGenre;
end;

function TXMLSongDataBaseType.Get_ReleaseType: IXMLReleaseTypeList;
begin
  Result := FReleaseType;
end;

{ TXMLGenreType }

procedure TXMLGenreType.AfterConstruction;
begin
  RegisterChildNode('SubGenres', TXMLSubGenresType);
  RegisterChildNode('RecordInfoText', TXMLRecordInfoTextType);
  RegisterChildNode('CompilationNames', TXMLCompilationNamesType);
  RegisterChildNode('ArtistNames', TXMLArtistNamesType);
  RegisterChildNode('SongNames', TXMLSongNamesType);
  RegisterChildNode('GlobalRecordLabels', TXMLGlobalRecordLabelsType);
  inherited;
end;

function TXMLGenreType.Get_Displayname: WideString;
begin
  Result := AttributeNodes['displayname'].Text;
end;

procedure TXMLGenreType.Set_Displayname(Value: WideString);
begin
  SetAttribute('displayname', Value);
end;

function TXMLGenreType.Get_LengthBase: Integer;
begin
  Result := AttributeNodes['LengthBase'].NodeValue;
end;

procedure TXMLGenreType.Set_LengthBase(Value: Integer);
begin
  SetAttribute('LengthBase', Value);
end;

function TXMLGenreType.Get_RandomModifier: Integer;
begin
  Result := AttributeNodes['RandomModifier'].NodeValue;
end;

procedure TXMLGenreType.Set_RandomModifier(Value: Integer);
begin
  SetAttribute('RandomModifier', Value);
end;

function TXMLGenreType.Get_Descriptivename: WideString;
begin
  Result := AttributeNodes['descriptivename'].Text;
end;

procedure TXMLGenreType.Set_Descriptivename(Value: WideString);
begin
  SetAttribute('descriptivename', Value);
end;

function TXMLGenreType.Get_Nonremix_append_string: WideString;
begin
  Result := AttributeNodes['nonremix_append_string'].Text;
end;

procedure TXMLGenreType.Set_Nonremix_append_string(Value: WideString);
begin
  SetAttribute('nonremix_append_string', Value);
end;

function TXMLGenreType.Get_SubGenres: IXMLSubGenresType;
begin
  Result := ChildNodes['SubGenres'] as IXMLSubGenresType;
end;

function TXMLGenreType.Get_RecordInfoText: IXMLRecordInfoTextType;
begin
  Result := ChildNodes['RecordInfoText'] as IXMLRecordInfoTextType;
end;

function TXMLGenreType.Get_CompilationNames: IXMLCompilationNamesType;
begin
  Result := ChildNodes['CompilationNames'] as IXMLCompilationNamesType;
end;

function TXMLGenreType.Get_ArtistNames: IXMLArtistNamesType;
begin
  Result := ChildNodes['ArtistNames'] as IXMLArtistNamesType;
end;

function TXMLGenreType.Get_SongNames: IXMLSongNamesType;
begin
  Result := ChildNodes['SongNames'] as IXMLSongNamesType;
end;

function TXMLGenreType.Get_SubGenreArtistOverrides: WideString;
begin
  Result := ChildNodes['SubGenreArtistOverrides'].Text;
end;

procedure TXMLGenreType.Set_SubGenreArtistOverrides(Value: WideString);
begin
  ChildNodes['SubGenreArtistOverrides'].NodeValue := Value;
end;

function TXMLGenreType.Get_GlobalRecordLabels: IXMLGlobalRecordLabelsType;
begin
  Result := ChildNodes['GlobalRecordLabels'] as IXMLGlobalRecordLabelsType;
end;

function TXMLGenreType.Get_SubGenreSongNameOverrides: WideString;
begin
  Result := ChildNodes['SubGenreSongNameOverrides'].Text;
end;

procedure TXMLGenreType.Set_SubGenreSongNameOverrides(Value: WideString);
begin
  ChildNodes['SubGenreSongNameOverrides'].NodeValue := Value;
end;

{ TXMLGenreTypeList }

function TXMLGenreTypeList.Add: IXMLGenreType;
begin
  Result := AddItem(-1) as IXMLGenreType;
end;

function TXMLGenreTypeList.Insert(const Index: Integer): IXMLGenreType;
begin
  Result := AddItem(Index) as IXMLGenreType;
end;
function TXMLGenreTypeList.Get_Item(Index: Integer): IXMLGenreType;
begin
  Result := List[Index] as IXMLGenreType;
end;

{ TXMLSubGenresType }

procedure TXMLSubGenresType.AfterConstruction;
begin
  RegisterChildNode('SubGenre', TXMLSubGenreType);
  ItemTag := 'SubGenre';
  ItemInterface := IXMLSubGenreType;
  inherited;
end;

function TXMLSubGenresType.Get_SubGenre(Index: Integer): IXMLSubGenreType;
begin
  Result := List[Index] as IXMLSubGenreType;
end;

function TXMLSubGenresType.Add: IXMLSubGenreType;
begin
  Result := AddItem(-1) as IXMLSubGenreType;
end;

function TXMLSubGenresType.Insert(const Index: Integer): IXMLSubGenreType;
begin
  Result := AddItem(Index) as IXMLSubGenreType;
end;

{ TXMLSubGenreType }

function TXMLSubGenreType.Get_Min_bpm: Integer;
begin
  Result := AttributeNodes['min_bpm'].NodeValue;
end;

procedure TXMLSubGenreType.Set_Min_bpm(Value: Integer);
begin
  SetAttribute('min_bpm', Value);
end;

function TXMLSubGenreType.Get_Bpm_random_mod: Integer;
begin
  Result := AttributeNodes['bpm_random_mod'].NodeValue;
end;

procedure TXMLSubGenreType.Set_Bpm_random_mod(Value: Integer);
begin
  SetAttribute('bpm_random_mod', Value);
end;

function TXMLSubGenreType.Get_Override_length: Integer;
begin
  Result := AttributeNodes['override_length'].NodeValue;
end;

procedure TXMLSubGenreType.Set_Override_length(Value: Integer);
begin
  SetAttribute('override_length', Value);
end;

function TXMLSubGenreType.Get_Length_base_override: Integer;
begin
  Result := AttributeNodes['length_base_override'].NodeValue;
end;

procedure TXMLSubGenreType.Set_Length_base_override(Value: Integer);
begin
  SetAttribute('length_base_override', Value);
end;

function TXMLSubGenreType.Get_Length_mod_override: Integer;
begin
  Result := AttributeNodes['length_mod_override'].NodeValue;
end;

procedure TXMLSubGenreType.Set_Length_mod_override(Value: Integer);
begin
  SetAttribute('length_mod_override', Value);
end;

function TXMLSubGenreType.Get_Font: WideString;
begin
  Result := AttributeNodes['font'].Text;
end;

procedure TXMLSubGenreType.Set_Font(Value: WideString);
begin
  SetAttribute('font', Value);
end;

{ TXMLRecordInfoTextType }

procedure TXMLRecordInfoTextType.AfterConstruction;
begin
  RegisterChildNode('VA_Entries', TXMLVA_EntriesType);
  inherited;
end;

function TXMLRecordInfoTextType.Get_VA_Entries: IXMLVA_EntriesType;
begin
  Result := ChildNodes['VA_Entries'] as IXMLVA_EntriesType;
end;

function TXMLRecordInfoTextType.Get_SingleRel_Entries: WideString;
begin
  Result := ChildNodes['SingleRel_Entries'].Text;
end;

procedure TXMLRecordInfoTextType.Set_SingleRel_Entries(Value: WideString);
begin
  ChildNodes['SingleRel_Entries'].NodeValue := Value;
end;

{ TXMLVA_EntriesType }

function TXMLVA_EntriesType.Get_Text: WideString;
begin
  Result := ChildNodes['Text'].Text;
end;

procedure TXMLVA_EntriesType.Set_Text(Value: WideString);
begin
  ChildNodes['Text'].NodeValue := Value;
end;

{ TXMLCompilationNamesType }

procedure TXMLCompilationNamesType.AfterConstruction;
begin
  RegisterChildNode('NameGroup', TXMLNameGroupType);
  ItemTag := 'NameGroup';
  ItemInterface := IXMLNameGroupType;
  inherited;
end;

function TXMLCompilationNamesType.Get_NameGroup(Index: Integer): IXMLNameGroupType;
begin
  Result := List[Index] as IXMLNameGroupType;
end;

function TXMLCompilationNamesType.Add: IXMLNameGroupType;
begin
  Result := AddItem(-1) as IXMLNameGroupType;
end;

function TXMLCompilationNamesType.Insert(const Index: Integer): IXMLNameGroupType;
begin
  Result := AddItem(Index) as IXMLNameGroupType;
end;

{ TXMLNameGroupType }

procedure TXMLNameGroupType.AfterConstruction;
begin
  RegisterChildNode('name', TXMLNameType);
  RegisterChildNode('RandomReleaseCount', TXMLRandomReleaseCountType);
  RegisterChildNode('RecordLabels', TXMLRecordLabelsType);
  RegisterChildNode('MixArtist', TXMLMixArtistType);
  FMixArtist := CreateCollection(TXMLMixArtistTypeList, IXMLMixArtistType, 'MixArtist') as IXMLMixArtistTypeList;
  inherited;
end;

function TXMLNameGroupType.Get_FixSubGenre: WideString;
begin
  Result := AttributeNodes['FixSubGenre'].Text;
end;

procedure TXMLNameGroupType.Set_FixSubGenre(Value: WideString);
begin
  SetAttribute('FixSubGenre', Value);
end;

function TXMLNameGroupType.Get_FixedSubGenreIndex: Integer;
begin
  Result := AttributeNodes['FixedSubGenreIndex'].NodeValue;
end;

procedure TXMLNameGroupType.Set_FixedSubGenreIndex(Value: Integer);
begin
  SetAttribute('FixedSubGenreIndex', Value);
end;

function TXMLNameGroupType.Get_MinimumYear: Integer;
begin
  Result := AttributeNodes['MinimumYear'].NodeValue;
end;

procedure TXMLNameGroupType.Set_MinimumYear(Value: Integer);
begin
  SetAttribute('MinimumYear', Value);
end;

function TXMLNameGroupType.Get_MaximumYear: Integer;
begin
  Result := AttributeNodes['MaximumYear'].NodeValue;
end;

procedure TXMLNameGroupType.Set_MaximumYear(Value: Integer);
begin
  SetAttribute('MaximumYear', Value);
end;

function TXMLNameGroupType.Get_Flags: WideString;
begin
  Result := AttributeNodes['flags'].Text;
end;

procedure TXMLNameGroupType.Set_Flags(Value: WideString);
begin
  SetAttribute('flags', Value);
end;

function TXMLNameGroupType.Get_MinimumCDCount: Integer;
begin
  Result := AttributeNodes['MinimumCDCount'].NodeValue;
end;

procedure TXMLNameGroupType.Set_MinimumCDCount(Value: Integer);
begin
  SetAttribute('MinimumCDCount', Value);
end;

function TXMLNameGroupType.Get_MaximumCDCount: Integer;
begin
  Result := AttributeNodes['MaximumCDCount'].NodeValue;
end;

procedure TXMLNameGroupType.Set_MaximumCDCount(Value: Integer);
begin
  SetAttribute('MaximumCDCount', Value);
end;

function TXMLNameGroupType.Get_Name: IXMLNameType;
begin
  Result := ChildNodes['name'] as IXMLNameType;
end;

function TXMLNameGroupType.Get_RandomReleaseCount: IXMLRandomReleaseCountType;
begin
  Result := ChildNodes['RandomReleaseCount'] as IXMLRandomReleaseCountType;
end;

function TXMLNameGroupType.Get_RecordLabels: IXMLRecordLabelsType;
begin
  Result := ChildNodes['RecordLabels'] as IXMLRecordLabelsType;
end;

function TXMLNameGroupType.Get_ArtistNameOverrides: WideString;
begin
  Result := ChildNodes['ArtistNameOverrides'].Text;
end;

procedure TXMLNameGroupType.Set_ArtistNameOverrides(Value: WideString);
begin
  ChildNodes['ArtistNameOverrides'].NodeValue := Value;
end;

function TXMLNameGroupType.Get_MixArtist: IXMLMixArtistTypeList;
begin
  Result := FMixArtist;
end;

{ TXMLNameType }

function TXMLNameType.Get_Volumeprefix: WideString;
begin
  Result := AttributeNodes['volumeprefix'].Text;
end;

procedure TXMLNameType.Set_Volumeprefix(Value: WideString);
begin
  SetAttribute('volumeprefix', Value);
end;

function TXMLNameType.Get_Counttype: WideString;
begin
  Result := AttributeNodes['counttype'].Text;
end;

procedure TXMLNameType.Set_Counttype(Value: WideString);
begin
  SetAttribute('counttype', Value);
end;

{ TXMLRandomReleaseCountType }

function TXMLRandomReleaseCountType.Get_Min: Integer;
begin
  Result := AttributeNodes['min'].NodeValue;
end;

procedure TXMLRandomReleaseCountType.Set_Min(Value: Integer);
begin
  SetAttribute('min', Value);
end;

function TXMLRandomReleaseCountType.Get_Max: Integer;
begin
  Result := AttributeNodes['max'].NodeValue;
end;

procedure TXMLRandomReleaseCountType.Set_Max(Value: Integer);
begin
  SetAttribute('max', Value);
end;

{ TXMLRecordLabelsType }

procedure TXMLRecordLabelsType.AfterConstruction;
begin
  RegisterChildNode('label_name', TXMLLabel_nameType);
  ItemTag := 'label_name';
  ItemInterface := IXMLLabel_nameType;
  inherited;
end;

function TXMLRecordLabelsType.Get_Label_name(Index: Integer): IXMLLabel_nameType;
begin
  Result := List[Index] as IXMLLabel_nameType;
end;

function TXMLRecordLabelsType.Add: IXMLLabel_nameType;
begin
  Result := AddItem(-1) as IXMLLabel_nameType;
end;

function TXMLRecordLabelsType.Insert(const Index: Integer): IXMLLabel_nameType;
begin
  Result := AddItem(Index) as IXMLLabel_nameType;
end;

{ TXMLLabel_nameType }

function TXMLLabel_nameType.Get_Rel_id_template: WideString;
begin
  Result := AttributeNodes['rel_id_template'].Text;
end;

procedure TXMLLabel_nameType.Set_Rel_id_template(Value: WideString);
begin
  SetAttribute('rel_id_template', Value);
end;

{ TXMLMixArtistType }

function TXMLMixArtistType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLMixArtistType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

{ TXMLMixArtistTypeList }

function TXMLMixArtistTypeList.Add: IXMLMixArtistType;
begin
  Result := AddItem(-1) as IXMLMixArtistType;
end;

function TXMLMixArtistTypeList.Insert(const Index: Integer): IXMLMixArtistType;
begin
  Result := AddItem(Index) as IXMLMixArtistType;
end;
function TXMLMixArtistTypeList.Get_Item(Index: Integer): IXMLMixArtistType;
begin
  Result := List[Index] as IXMLMixArtistType;
end;

{ TXMLArtistNamesType }

procedure TXMLArtistNamesType.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLArtistNamesType.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLArtistNamesType.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLArtistNamesType.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLSongNamesType }

procedure TXMLSongNamesType.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLSongNamesType.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLSongNamesType.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLSongNamesType.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLGlobalRecordLabelsType }

procedure TXMLGlobalRecordLabelsType.AfterConstruction;
begin
  RegisterChildNode('GRecordLabel', TXMLGRecordLabelType);
  ItemTag := 'GRecordLabel';
  ItemInterface := IXMLGRecordLabelType;
  inherited;
end;

function TXMLGlobalRecordLabelsType.Get_GRecordLabel(Index: Integer): IXMLGRecordLabelType;
begin
  Result := List[Index] as IXMLGRecordLabelType;
end;

function TXMLGlobalRecordLabelsType.Add: IXMLGRecordLabelType;
begin
  Result := AddItem(-1) as IXMLGRecordLabelType;
end;

function TXMLGlobalRecordLabelsType.Insert(const Index: Integer): IXMLGRecordLabelType;
begin
  Result := AddItem(Index) as IXMLGRecordLabelType;
end;

{ TXMLGRecordLabelType }

function TXMLGRecordLabelType.Get_Rel_id_template: WideString;
begin
  Result := AttributeNodes['rel_id_template'].Text;
end;

procedure TXMLGRecordLabelType.Set_Rel_id_template(Value: WideString);
begin
  SetAttribute('rel_id_template', Value);
end;

{ TXMLReleaseType }

procedure TXMLReleaseType.AfterConstruction;
begin
  RegisterChildNode('TrackVersion', TXMLTrackVersionType);
  ItemTag := 'TrackVersion';
  ItemInterface := IXMLTrackVersionType;
  inherited;
end;

function TXMLReleaseType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLReleaseType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLReleaseType.Get_Displayname: WideString;
begin
  Result := AttributeNodes['displayname'].Text;
end;

procedure TXMLReleaseType.Set_Displayname(Value: WideString);
begin
  SetAttribute('displayname', Value);
end;

function TXMLReleaseType.Get_SourceTag: WideString;
begin
  Result := AttributeNodes['sourceTag'].Text;
end;

procedure TXMLReleaseType.Set_SourceTag(Value: WideString);
begin
  SetAttribute('sourceTag', Value);
end;

function TXMLReleaseType.Get_TotalMaxLength: Integer;
begin
  Result := AttributeNodes['TotalMaxLength'].NodeValue;
end;

procedure TXMLReleaseType.Set_TotalMaxLength(Value: Integer);
begin
  SetAttribute('TotalMaxLength', Value);
end;

function TXMLReleaseType.Get_AllowRandomArtists: Integer;
begin
  Result := AttributeNodes['AllowRandomArtists'].NodeValue;
end;

procedure TXMLReleaseType.Set_AllowRandomArtists(Value: Integer);
begin
  SetAttribute('AllowRandomArtists', Value);
end;

function TXMLReleaseType.Get_TrackFormatting: WideString;
begin
  Result := AttributeNodes['TrackFormatting'].Text;
end;

procedure TXMLReleaseType.Set_TrackFormatting(Value: WideString);
begin
  SetAttribute('TrackFormatting', Value);
end;

function TXMLReleaseType.Get_Remixes: Integer;
begin
  Result := AttributeNodes['Remixes'].NodeValue;
end;

procedure TXMLReleaseType.Set_Remixes(Value: Integer);
begin
  SetAttribute('Remixes', Value);
end;

function TXMLReleaseType.Get_TrackVersion(Index: Integer): IXMLTrackVersionType;
begin
  Result := List[Index] as IXMLTrackVersionType;
end;

function TXMLReleaseType.Add: IXMLTrackVersionType;
begin
  Result := AddItem(-1) as IXMLTrackVersionType;
end;

function TXMLReleaseType.Insert(const Index: Integer): IXMLTrackVersionType;
begin
  Result := AddItem(Index) as IXMLTrackVersionType;
end;

{ TXMLReleaseTypeList }

function TXMLReleaseTypeList.Add: IXMLReleaseType;
begin
  Result := AddItem(-1) as IXMLReleaseType;
end;

function TXMLReleaseTypeList.Insert(const Index: Integer): IXMLReleaseType;
begin
  Result := AddItem(Index) as IXMLReleaseType;
end;
function TXMLReleaseTypeList.Get_Item(Index: Integer): IXMLReleaseType;
begin
  Result := List[Index] as IXMLReleaseType;
end;

{ TXMLTrackVersionType }

procedure TXMLTrackVersionType.AfterConstruction;
begin
  ItemTag := 'type';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLTrackVersionType.Get_TrackNum: Integer;
begin
  Result := AttributeNodes['TrackNum'].NodeValue;
end;

procedure TXMLTrackVersionType.Set_TrackNum(Value: Integer);
begin
  SetAttribute('TrackNum', Value);
end;

function TXMLTrackVersionType.Get_Lengthmin: Integer;
begin
  Result := AttributeNodes['lengthmin'].NodeValue;
end;

procedure TXMLTrackVersionType.Set_Lengthmin(Value: Integer);
begin
  SetAttribute('lengthmin', Value);
end;

function TXMLTrackVersionType.Get_Lengthmod: Integer;
begin
  Result := AttributeNodes['lengthmod'].NodeValue;
end;

procedure TXMLTrackVersionType.Set_Lengthmod(Value: Integer);
begin
  SetAttribute('lengthmod', Value);
end;

function TXMLTrackVersionType.Get_RandomTrackname: WideString;
begin
  Result := AttributeNodes['RandomTrackname'].Text;
end;

procedure TXMLTrackVersionType.Set_RandomTrackname(Value: WideString);
begin
  SetAttribute('RandomTrackname', Value);
end;

function TXMLTrackVersionType.Get_Type_(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLTrackVersionType.Add(const Type_: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Type_;
end;

function TXMLTrackVersionType.Insert(const Index: Integer; const Type_: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Type_;
end;

end. 