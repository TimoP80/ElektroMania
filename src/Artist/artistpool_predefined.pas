
{***************************************************************************************************}
{                                                                                                   }
{                                         XML Data Binding                                          }
{                                                                                                   }
{         Generated on: 25.4.2023 19.21.52                                                          }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\artistpool_predefined.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\artistpool_predefined.xdb   }
{                                                                                                   }
{***************************************************************************************************}

unit artistpool_predefined;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLPreDefinedArtistsType = interface;
  IXMLBandType = interface;
  IXMLAlt_AliasesType = interface;
  IXMLAliasType = interface;
  IXMLPredefDiscoGraphyType = interface;
  IXMLGeneratedReleaseType = interface;
  IXMLTracksContainerType = interface;
  IXMLGeneratedDiscType = interface;
  IXMLGeneratedTrackType = interface;
  IXMLGeneratedTrackTypeList = interface;
  IXMLReleaseArtistsType = interface;
  IXMLReleaseArtistEntryType = interface;
  IXMLMembersType = interface;
  IXMLArtistType = interface;
  IXMLGearListType = interface;
  IXMLHardwareType = interface;
  IXMLHWItemType = interface;
  IXMLConnectionsType = interface;
  IXMLInputOverrideType = interface;
  IXMLSoundLibsType = interface;
  IXMLLibItemType = interface;
  IXMLSoftwareType = interface;
  IXMLSWItemType = interface;

{ IXMLPreDefinedArtistsType }

  IXMLPreDefinedArtistsType = interface(IXMLNodeCollection)
    ['{2FA8AC2B-4EE3-48E1-B9CF-34885CF555EB}']
    { Property Accessors }
    function Get_Band(Index: Integer): IXMLBandType;
    { Methods & Properties }
    function Add: IXMLBandType;
    function Insert(const Index: Integer): IXMLBandType;
    property Band[Index: Integer]: IXMLBandType read Get_Band; default;
  end;

{ IXMLBandType }

  IXMLBandType = interface(IXMLNode)
    ['{53C8737F-5D8F-4CDE-89F5-723B0F3C186C}']
    { Property Accessors }
    function Get_Name: UnicodeString;
    function Get_BandStartYear: Integer;
    function Get_BandWebsite: UnicodeString;
    function Get_BandBiographyText: UnicodeString;
    function Get_BandMainGenre: UnicodeString;
    function Get_BandFixedSubGenre: Boolean;
    function Get_Alt_Aliases: IXMLAlt_AliasesType;
    function Get_SoloProject: Integer;
    function Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
    function Get_Members: IXMLMembersType;
    function Get_BandSubGenre: UnicodeString;
    function Get_IsPlayerBand: Boolean;
    function Get_UseCustomNames: Boolean;
    function Get_Cash: Integer;
    function Get_GearList: IXMLGearListType;
    function Get_SongNameGeneratorID: UnicodeString;
    function Get_VocalistOnlyFlag: Boolean;
    function Get_PreferAliases: Boolean;
    function Get_AIScript: UnicodeString;
    function Get_RemixTitleGeneratorID: UnicodeString;
    function Get_ExcludeMainAliasFromWebsite: Boolean;
    function Get_BandFame: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_BandStartYear(Value: Integer);
    procedure Set_BandWebsite(Value: UnicodeString);
    procedure Set_BandBiographyText(Value: UnicodeString);
    procedure Set_BandMainGenre(Value: UnicodeString);
    procedure Set_BandFixedSubGenre(Value: Boolean);
    procedure Set_SoloProject(Value: Integer);
    procedure Set_BandSubGenre(Value: UnicodeString);
    procedure Set_IsPlayerBand(Value: Boolean);
    procedure Set_UseCustomNames(Value: Boolean);
    procedure Set_Cash(Value: Integer);
    procedure Set_SongNameGeneratorID(Value: UnicodeString);
    procedure Set_VocalistOnlyFlag(Value: Boolean);
    procedure Set_PreferAliases(Value: Boolean);
    procedure Set_AIScript(Value: UnicodeString);
    procedure Set_RemixTitleGeneratorID(Value: UnicodeString);
    procedure Set_ExcludeMainAliasFromWebsite(Value: Boolean);
    procedure Set_BandFame(Value: Integer);
    { Methods & Properties }
    property Name: UnicodeString read Get_Name write Set_Name;
    property BandStartYear: Integer read Get_BandStartYear write Set_BandStartYear;
    property BandWebsite: UnicodeString read Get_BandWebsite write Set_BandWebsite;
    property BandBiographyText: UnicodeString read Get_BandBiographyText write Set_BandBiographyText;
    property BandMainGenre: UnicodeString read Get_BandMainGenre write Set_BandMainGenre;
    property BandFixedSubGenre: Boolean read Get_BandFixedSubGenre write Set_BandFixedSubGenre;
    property Alt_Aliases: IXMLAlt_AliasesType read Get_Alt_Aliases;
    property SoloProject: Integer read Get_SoloProject write Set_SoloProject;
    property PredefDiscoGraphy: IXMLPredefDiscoGraphyType read Get_PredefDiscoGraphy;
    property Members: IXMLMembersType read Get_Members;
    property BandSubGenre: UnicodeString read Get_BandSubGenre write Set_BandSubGenre;
    property IsPlayerBand: Boolean read Get_IsPlayerBand write Set_IsPlayerBand;
    property UseCustomNames: Boolean read Get_UseCustomNames write Set_UseCustomNames;
    property Cash: Integer read Get_Cash write Set_Cash;
    property GearList: IXMLGearListType read Get_GearList;
    property SongNameGeneratorID: UnicodeString read Get_SongNameGeneratorID write Set_SongNameGeneratorID;
    property VocalistOnlyFlag: Boolean read Get_VocalistOnlyFlag write Set_VocalistOnlyFlag;
    property PreferAliases: Boolean read Get_PreferAliases write Set_PreferAliases;
    property AIScript: UnicodeString read Get_AIScript write Set_AIScript;
    property RemixTitleGeneratorID: UnicodeString read Get_RemixTitleGeneratorID write Set_RemixTitleGeneratorID;
    property ExcludeMainAliasFromWebsite: Boolean read Get_ExcludeMainAliasFromWebsite write Set_ExcludeMainAliasFromWebsite;
    property BandFame: Integer read Get_BandFame write Set_BandFame;
  end;

{ IXMLAlt_AliasesType }

  IXMLAlt_AliasesType = interface(IXMLNodeCollection)
    ['{2EE41885-DEB4-4CDD-917B-5B6C499AEEA6}']
    { Property Accessors }
    function Get_Alias(Index: Integer): IXMLAliasType;
    { Methods & Properties }
    function Add: IXMLAliasType;
    function Insert(const Index: Integer): IXMLAliasType;
    property Alias[Index: Integer]: IXMLAliasType read Get_Alias; default;
  end;

{ IXMLAliasType }

  IXMLAliasType = interface(IXMLNode)
    ['{A285F7DE-DD84-4DB0-BA75-D89D7E32B875}']
    { Property Accessors }
    function Get_Diff_genre: Boolean;
    function Get_Genreoverride: UnicodeString;
    function Get_AliasIsGroup: Boolean;
    function Get_HideMembersInTitle: Boolean;
    function Get_GroupMembers: UnicodeString;
    function Get_AliasProfile: UnicodeString;
    function Get_GroupMemberLoopback: UnicodeString;
    procedure Set_Diff_genre(Value: Boolean);
    procedure Set_Genreoverride(Value: UnicodeString);
    procedure Set_AliasIsGroup(Value: Boolean);
    procedure Set_HideMembersInTitle(Value: Boolean);
    procedure Set_GroupMembers(Value: UnicodeString);
    procedure Set_AliasProfile(Value: UnicodeString);
    procedure Set_GroupMemberLoopback(Value: UnicodeString);
    { Methods & Properties }
    property Diff_genre: Boolean read Get_Diff_genre write Set_Diff_genre;
    property Genreoverride: UnicodeString read Get_Genreoverride write Set_Genreoverride;
    property AliasIsGroup: Boolean read Get_AliasIsGroup write Set_AliasIsGroup;
    property HideMembersInTitle: Boolean read Get_HideMembersInTitle write Set_HideMembersInTitle;
    property GroupMembers: UnicodeString read Get_GroupMembers write Set_GroupMembers;
    property AliasProfile: UnicodeString read Get_AliasProfile write Set_AliasProfile;
    property GroupMemberLoopback: UnicodeString read Get_GroupMemberLoopback write Set_GroupMemberLoopback;
  end;

{ IXMLPredefDiscoGraphyType }

  IXMLPredefDiscoGraphyType = interface(IXMLNodeCollection)
    ['{02019797-076E-4FBC-8DA4-81896C18D195}']
    { Property Accessors }
    function Get_GeneratedRelease(Index: Integer): IXMLGeneratedReleaseType;
    { Methods & Properties }
    function Add: IXMLGeneratedReleaseType;
    function Insert(const Index: Integer): IXMLGeneratedReleaseType;
    property GeneratedRelease[Index: Integer]: IXMLGeneratedReleaseType read Get_GeneratedRelease; default;
  end;

{ IXMLGeneratedReleaseType }

  IXMLGeneratedReleaseType = interface(IXMLNode)
    ['{E5AD81D1-FE65-4350-A3F6-887826CDCE57}']
    { Property Accessors }
    function Get_Title: UnicodeString;
    function Get_UseAlias: Boolean;
    function Get_IsVA: Boolean;
    function Get_Triggered: Boolean;
    function Get_ReleaseAlias: UnicodeString;
    function Get_RecordLabel: UnicodeString;
    function Get_ReleaseTriggerDate: UnicodeString;
    function Get_ReleaseFormat: UnicodeString;
    function Get_ReleaseGenre: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ReleaseParentUID: UnicodeString;
    function Get_ReleaseNotes: UnicodeString;
    function Get_NumPressings: Integer;
    function Get_PressingLimit: Integer;
    function Get_CoverFront: UnicodeString;
    function Get_CoverBack: UnicodeString;
    function Get_IsTrueVA: Boolean;
    function Get_CDrFlag: Boolean;
    function Get_TracksContainer: IXMLTracksContainerType;
    function Get_ReleaseArtists: IXMLReleaseArtistsType;
    procedure Set_Title(Value: UnicodeString);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_IsVA(Value: Boolean);
    procedure Set_Triggered(Value: Boolean);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_ReleaseTriggerDate(Value: UnicodeString);
    procedure Set_ReleaseFormat(Value: UnicodeString);
    procedure Set_ReleaseGenre(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ReleaseParentUID(Value: UnicodeString);
    procedure Set_ReleaseNotes(Value: UnicodeString);
    procedure Set_NumPressings(Value: Integer);
    procedure Set_PressingLimit(Value: Integer);
    procedure Set_CoverFront(Value: UnicodeString);
    procedure Set_CoverBack(Value: UnicodeString);
    procedure Set_IsTrueVA(Value: Boolean);
    procedure Set_CDrFlag(Value: Boolean);
    { Methods & Properties }
    property Title: UnicodeString read Get_Title write Set_Title;
    property UseAlias: Boolean read Get_UseAlias write Set_UseAlias;
    property IsVA: Boolean read Get_IsVA write Set_IsVA;
    property Triggered: Boolean read Get_Triggered write Set_Triggered;
    property ReleaseAlias: UnicodeString read Get_ReleaseAlias write Set_ReleaseAlias;
    property RecordLabel: UnicodeString read Get_RecordLabel write Set_RecordLabel;
    property ReleaseTriggerDate: UnicodeString read Get_ReleaseTriggerDate write Set_ReleaseTriggerDate;
    property ReleaseFormat: UnicodeString read Get_ReleaseFormat write Set_ReleaseFormat;
    property ReleaseGenre: UnicodeString read Get_ReleaseGenre write Set_ReleaseGenre;
    property ReleaseUID: UnicodeString read Get_ReleaseUID write Set_ReleaseUID;
    property ReleaseParentUID: UnicodeString read Get_ReleaseParentUID write Set_ReleaseParentUID;
    property ReleaseNotes: UnicodeString read Get_ReleaseNotes write Set_ReleaseNotes;
    property NumPressings: Integer read Get_NumPressings write Set_NumPressings;
    property PressingLimit: Integer read Get_PressingLimit write Set_PressingLimit;
    property CoverFront: UnicodeString read Get_CoverFront write Set_CoverFront;
    property CoverBack: UnicodeString read Get_CoverBack write Set_CoverBack;
    property IsTrueVA: Boolean read Get_IsTrueVA write Set_IsTrueVA;
    property CDrFlag: Boolean read Get_CDrFlag write Set_CDrFlag;
    property TracksContainer: IXMLTracksContainerType read Get_TracksContainer;
    property ReleaseArtists: IXMLReleaseArtistsType read Get_ReleaseArtists;
  end;

{ IXMLTracksContainerType }

  IXMLTracksContainerType = interface(IXMLNodeCollection)
    ['{1C19DF63-0CB7-40B8-9417-705B44DAF1E3}']
    { Property Accessors }
    function Get_GeneratedDisc(Index: Integer): IXMLGeneratedDiscType;
    { Methods & Properties }
    function Add: IXMLGeneratedDiscType;
    function Insert(const Index: Integer): IXMLGeneratedDiscType;
    property GeneratedDisc[Index: Integer]: IXMLGeneratedDiscType read Get_GeneratedDisc; default;
  end;

{ IXMLGeneratedDiscType }

  IXMLGeneratedDiscType = interface(IXMLNode)
    ['{381658B7-E635-4FB8-9F12-C8ED77C0C24B}']
    { Property Accessors }
    function Get_CDMixed: Boolean;
    function Get_GeneratedTrack: IXMLGeneratedTrackTypeList;
    procedure Set_CDMixed(Value: Boolean);
    { Methods & Properties }
    property CDMixed: Boolean read Get_CDMixed write Set_CDMixed;
    property GeneratedTrack: IXMLGeneratedTrackTypeList read Get_GeneratedTrack;
  end;

{ IXMLGeneratedTrackType }

  IXMLGeneratedTrackType = interface(IXMLNode)
    ['{CAA4E89B-B5FF-46AA-9A43-6C87FC9F4C4B}']
    { Property Accessors }
    function Get_Len: Integer;
    function Get_Featuring: UnicodeString;
    function Get_GenreOverride: UnicodeString;
    function Get_Artist: UnicodeString;
    function Get_ArtistJoin: UnicodeString;
    function Get_Remixer: UnicodeString;
    procedure Set_Len(Value: Integer);
    procedure Set_Featuring(Value: UnicodeString);
    procedure Set_GenreOverride(Value: UnicodeString);
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_ArtistJoin(Value: UnicodeString);
    procedure Set_Remixer(Value: UnicodeString);
    { Methods & Properties }
    property Len: Integer read Get_Len write Set_Len;
    property Featuring: UnicodeString read Get_Featuring write Set_Featuring;
    property GenreOverride: UnicodeString read Get_GenreOverride write Set_GenreOverride;
    property Artist: UnicodeString read Get_Artist write Set_Artist;
    property ArtistJoin: UnicodeString read Get_ArtistJoin write Set_ArtistJoin;
    property Remixer: UnicodeString read Get_Remixer write Set_Remixer;
  end;

{ IXMLGeneratedTrackTypeList }

  IXMLGeneratedTrackTypeList = interface(IXMLNodeCollection)
    ['{E684DDF0-31F5-4FD0-9118-F7272495811B}']
    { Methods & Properties }
    function Add: IXMLGeneratedTrackType;
    function Insert(const Index: Integer): IXMLGeneratedTrackType;

    function Get_Item(Index: Integer): IXMLGeneratedTrackType;
    property Items[Index: Integer]: IXMLGeneratedTrackType read Get_Item; default;
  end;

{ IXMLReleaseArtistsType }

  IXMLReleaseArtistsType = interface(IXMLNodeCollection)
    ['{FBA15AA8-D55D-42DC-A16D-140C7EBC03A5}']
    { Property Accessors }
    function Get_ReleaseArtistData(Index: Integer): IXMLReleaseArtistEntryType;
    { Methods & Properties }
    function Add: IXMLReleaseArtistEntryType;
    function Insert(const Index: Integer): IXMLReleaseArtistEntryType;
    property ReleaseArtistData[Index: Integer]: IXMLReleaseArtistEntryType read Get_ReleaseArtistData; default;
  end;

{ IXMLReleaseArtistEntryType }

  IXMLReleaseArtistEntryType = interface(IXMLNode)
    ['{F995953D-B2C8-487A-9364-966EC9553ED5}']
    { Property Accessors }
    function Get_Join: UnicodeString;
    procedure Set_Join(Value: UnicodeString);
    { Methods & Properties }
    property Join: UnicodeString read Get_Join write Set_Join;
  end;

{ IXMLMembersType }

  IXMLMembersType = interface(IXMLNodeCollection)
    ['{FFFBA272-836B-4B02-81C7-4053B8EDD8FF}']
    { Property Accessors }
    function Get_Artist(Index: Integer): IXMLArtistType;
    { Methods & Properties }
    function Add: IXMLArtistType;
    function Insert(const Index: Integer): IXMLArtistType;
    property Artist[Index: Integer]: IXMLArtistType read Get_Artist; default;
  end;

{ IXMLArtistType }

  IXMLArtistType = interface(IXMLNode)
    ['{536B485C-3AB2-4122-AD30-79F36FDF54B6}']
    { Property Accessors }
    function Get_FirstName: UnicodeString;
    function Get_LastName: UnicodeString;
    function Get_BirthYear: Integer;
    function Get_BirthDate: UnicodeString;
    function Get_Inspiration: Integer;
    function Get_ArtistBio: UnicodeString;
    function Get_BandLeader: Integer;
    function Get_MemberPhoto: UnicodeString;
    function Get_MemberJoinYear: Integer;
    function Get_MemberWillLeaveBand: Integer;
    function Get_Handle: UnicodeString;
    function Get_Gender: UnicodeString;
    function Get_Country: UnicodeString;
    function Get_City: UnicodeString;
    function Get_Email: UnicodeString;
    function Get_FavouriteGenre: UnicodeString;
    function Get_PrimaryRole: UnicodeString;
    function Get_SecondaryRole: UnicodeString;
    function Get_Turntables: Integer;
    function Get_Playing: Integer;
    function Get_StagePresence: Integer;
    function Get_Mixing: Integer;
    function Get_Composing: Integer;
    function Get_Hardware: Integer;
    function Get_Software: Integer;
    function Get_Business: Integer;
    function Get_MemberLeaveYear: Integer;
    function Get_Voice: Integer;
    procedure Set_FirstName(Value: UnicodeString);
    procedure Set_LastName(Value: UnicodeString);
    procedure Set_BirthYear(Value: Integer);
    procedure Set_BirthDate(Value: UnicodeString);
    procedure Set_Inspiration(Value: Integer);
    procedure Set_ArtistBio(Value: UnicodeString);
    procedure Set_BandLeader(Value: Integer);
    procedure Set_MemberPhoto(Value: UnicodeString);
    procedure Set_MemberJoinYear(Value: Integer);
    procedure Set_MemberWillLeaveBand(Value: Integer);
    procedure Set_Handle(Value: UnicodeString);
    procedure Set_Gender(Value: UnicodeString);
    procedure Set_Country(Value: UnicodeString);
    procedure Set_City(Value: UnicodeString);
    procedure Set_Email(Value: UnicodeString);
    procedure Set_FavouriteGenre(Value: UnicodeString);
    procedure Set_PrimaryRole(Value: UnicodeString);
    procedure Set_SecondaryRole(Value: UnicodeString);
    procedure Set_Turntables(Value: Integer);
    procedure Set_Playing(Value: Integer);
    procedure Set_StagePresence(Value: Integer);
    procedure Set_Mixing(Value: Integer);
    procedure Set_Composing(Value: Integer);
    procedure Set_Hardware(Value: Integer);
    procedure Set_Software(Value: Integer);
    procedure Set_Business(Value: Integer);
    procedure Set_MemberLeaveYear(Value: Integer);
    procedure Set_Voice(Value: Integer);
    { Methods & Properties }
    property FirstName: UnicodeString read Get_FirstName write Set_FirstName;
    property LastName: UnicodeString read Get_LastName write Set_LastName;
    property BirthYear: Integer read Get_BirthYear write Set_BirthYear;
    property BirthDate: UnicodeString read Get_BirthDate write Set_BirthDate;
    property Inspiration: Integer read Get_Inspiration write Set_Inspiration;
    property ArtistBio: UnicodeString read Get_ArtistBio write Set_ArtistBio;
    property BandLeader: Integer read Get_BandLeader write Set_BandLeader;
    property MemberPhoto: UnicodeString read Get_MemberPhoto write Set_MemberPhoto;
    property MemberJoinYear: Integer read Get_MemberJoinYear write Set_MemberJoinYear;
    property MemberWillLeaveBand: Integer read Get_MemberWillLeaveBand write Set_MemberWillLeaveBand;
    property Handle: UnicodeString read Get_Handle write Set_Handle;
    property Gender: UnicodeString read Get_Gender write Set_Gender;
    property Country: UnicodeString read Get_Country write Set_Country;
    property City: UnicodeString read Get_City write Set_City;
    property Email: UnicodeString read Get_Email write Set_Email;
    property FavouriteGenre: UnicodeString read Get_FavouriteGenre write Set_FavouriteGenre;
    property PrimaryRole: UnicodeString read Get_PrimaryRole write Set_PrimaryRole;
    property SecondaryRole: UnicodeString read Get_SecondaryRole write Set_SecondaryRole;
    property Turntables: Integer read Get_Turntables write Set_Turntables;
    property Playing: Integer read Get_Playing write Set_Playing;
    property StagePresence: Integer read Get_StagePresence write Set_StagePresence;
    property Mixing: Integer read Get_Mixing write Set_Mixing;
    property Composing: Integer read Get_Composing write Set_Composing;
    property Hardware: Integer read Get_Hardware write Set_Hardware;
    property Software: Integer read Get_Software write Set_Software;
    property Business: Integer read Get_Business write Set_Business;
    property MemberLeaveYear: Integer read Get_MemberLeaveYear write Set_MemberLeaveYear;
    property Voice: Integer read Get_Voice write Set_Voice;
  end;

{ IXMLGearListType }

  IXMLGearListType = interface(IXMLNode)
    ['{D6A7CE75-DEED-4DA0-971B-70532F4BF049}']
    { Property Accessors }
    function Get_Hardware: IXMLHardwareType;
    function Get_SoundLibs: IXMLSoundLibsType;
    function Get_Software: IXMLSoftwareType;
    { Methods & Properties }
    property Hardware: IXMLHardwareType read Get_Hardware;
    property SoundLibs: IXMLSoundLibsType read Get_SoundLibs;
    property Software: IXMLSoftwareType read Get_Software;
  end;

{ IXMLHardwareType }

  IXMLHardwareType = interface(IXMLNodeCollection)
    ['{0A1487F7-0BB2-4069-9883-8B86D8710FB0}']
    { Property Accessors }
    function Get_HWItem(Index: Integer): IXMLHWItemType;
    { Methods & Properties }
    function Add: IXMLHWItemType;
    function Insert(const Index: Integer): IXMLHWItemType;
    property HWItem[Index: Integer]: IXMLHWItemType read Get_HWItem; default;
  end;

{ IXMLHWItemType }

  IXMLHWItemType = interface(IXMLNode)
    ['{1680C6E7-52A2-411F-B681-E60187DAE9CA}']
    { Property Accessors }
    function Get_Priceoverride: Integer;
    function Get_Proto: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_Connections: IXMLConnectionsType;
    procedure Set_Priceoverride(Value: Integer);
    procedure Set_Proto(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
    { Methods & Properties }
    property Priceoverride: Integer read Get_Priceoverride write Set_Priceoverride;
    property Proto: UnicodeString read Get_Proto write Set_Proto;
    property Title: UnicodeString read Get_Title write Set_Title;
    property Connections: IXMLConnectionsType read Get_Connections;
  end;

{ IXMLConnectionsType }

  IXMLConnectionsType = interface(IXMLNodeCollection)
    ['{A13389E3-D83F-4ACE-91AE-3E3EAF80755F}']
    { Property Accessors }
    function Get_InputOverride(Index: Integer): IXMLInputOverrideType;
    { Methods & Properties }
    function Add: IXMLInputOverrideType;
    function Insert(const Index: Integer): IXMLInputOverrideType;
    property InputOverride[Index: Integer]: IXMLInputOverrideType read Get_InputOverride; default;
  end;

{ IXMLInputOverrideType }

  IXMLInputOverrideType = interface(IXMLNode)
    ['{64A237DD-C0EF-4035-95B3-CCC16BA61C9B}']
    { Property Accessors }
    function Get_Source_port: UnicodeString;
    function Get_Connect_device: UnicodeString;
    function Get_Connect_port: UnicodeString;
    procedure Set_Source_port(Value: UnicodeString);
    procedure Set_Connect_device(Value: UnicodeString);
    procedure Set_Connect_port(Value: UnicodeString);
    { Methods & Properties }
    property Source_port: UnicodeString read Get_Source_port write Set_Source_port;
    property Connect_device: UnicodeString read Get_Connect_device write Set_Connect_device;
    property Connect_port: UnicodeString read Get_Connect_port write Set_Connect_port;
  end;

{ IXMLSoundLibsType }

  IXMLSoundLibsType = interface(IXMLNodeCollection)
    ['{00A57797-C69E-49F5-BBC3-2122FB66D3CF}']
    { Property Accessors }
    function Get_LibItem(Index: Integer): IXMLLibItemType;
    { Methods & Properties }
    function Add: IXMLLibItemType;
    function Insert(const Index: Integer): IXMLLibItemType;
    property LibItem[Index: Integer]: IXMLLibItemType read Get_LibItem; default;
  end;

{ IXMLLibItemType }

  IXMLLibItemType = interface(IXMLNode)
    ['{FBE25439-9CF3-48E9-809A-2BB7E2D5D4AA}']
    { Property Accessors }
    function Get_Manufacturer: UnicodeString;
    function Get_Slibname: UnicodeString;
    function Get_Priceoverride: Integer;
    procedure Set_Manufacturer(Value: UnicodeString);
    procedure Set_Slibname(Value: UnicodeString);
    procedure Set_Priceoverride(Value: Integer);
    { Methods & Properties }
    property Manufacturer: UnicodeString read Get_Manufacturer write Set_Manufacturer;
    property Slibname: UnicodeString read Get_Slibname write Set_Slibname;
    property Priceoverride: Integer read Get_Priceoverride write Set_Priceoverride;
  end;

{ IXMLSoftwareType }

  IXMLSoftwareType = interface(IXMLNodeCollection)
    ['{8E962979-D62E-48D7-8B41-8AEBBC1EE722}']
    { Property Accessors }
    function Get_SWItem(Index: Integer): IXMLSWItemType;
    { Methods & Properties }
    function Add: IXMLSWItemType;
    function Insert(const Index: Integer): IXMLSWItemType;
    property SWItem[Index: Integer]: IXMLSWItemType read Get_SWItem; default;
  end;

{ IXMLSWItemType }

  IXMLSWItemType = interface(IXMLNode)
    ['{3B0320D7-FBC0-493A-97D5-9D66EABF4EBA}']
    { Property Accessors }
    function Get_Priceoverride: Integer;
    procedure Set_Priceoverride(Value: Integer);
    { Methods & Properties }
    property Priceoverride: Integer read Get_Priceoverride write Set_Priceoverride;
  end;

{ Forward Decls }

  TXMLPreDefinedArtistsType = class;
  TXMLBandType = class;
  TXMLAlt_AliasesType = class;
  TXMLAliasType = class;
  TXMLPredefDiscoGraphyType = class;
  TXMLGeneratedReleaseType = class;
  TXMLTracksContainerType = class;
  TXMLGeneratedDiscType = class;
  TXMLGeneratedTrackType = class;
  TXMLGeneratedTrackTypeList = class;
  TXMLReleaseArtistsType = class;
  TXMLReleaseArtistEntryType = class;
  TXMLMembersType = class;
  TXMLArtistType = class;
  TXMLGearListType = class;
  TXMLHardwareType = class;
  TXMLHWItemType = class;
  TXMLConnectionsType = class;
  TXMLInputOverrideType = class;
  TXMLSoundLibsType = class;
  TXMLLibItemType = class;
  TXMLSoftwareType = class;
  TXMLSWItemType = class;

{ TXMLPreDefinedArtistsType }

  TXMLPreDefinedArtistsType = class(TXMLNodeCollection, IXMLPreDefinedArtistsType)
  protected
    { IXMLPreDefinedArtistsType }
    function Get_Band(Index: Integer): IXMLBandType;
    function Add: IXMLBandType;
    function Insert(const Index: Integer): IXMLBandType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLBandType }

  TXMLBandType = class(TXMLNode, IXMLBandType)
  protected
    { IXMLBandType }
    function Get_Name: UnicodeString;
    function Get_BandStartYear: Integer;
    function Get_BandWebsite: UnicodeString;
    function Get_BandBiographyText: UnicodeString;
    function Get_BandMainGenre: UnicodeString;
    function Get_BandFixedSubGenre: Boolean;
    function Get_Alt_Aliases: IXMLAlt_AliasesType;
    function Get_SoloProject: Integer;
    function Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
    function Get_Members: IXMLMembersType;
    function Get_BandSubGenre: UnicodeString;
    function Get_IsPlayerBand: Boolean;
    function Get_UseCustomNames: Boolean;
    function Get_Cash: Integer;
    function Get_GearList: IXMLGearListType;
    function Get_SongNameGeneratorID: UnicodeString;
    function Get_VocalistOnlyFlag: Boolean;
    function Get_PreferAliases: Boolean;
    function Get_AIScript: UnicodeString;
    function Get_RemixTitleGeneratorID: UnicodeString;
    function Get_ExcludeMainAliasFromWebsite: Boolean;
    function Get_BandFame: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_BandStartYear(Value: Integer);
    procedure Set_BandWebsite(Value: UnicodeString);
    procedure Set_BandBiographyText(Value: UnicodeString);
    procedure Set_BandMainGenre(Value: UnicodeString);
    procedure Set_BandFixedSubGenre(Value: Boolean);
    procedure Set_SoloProject(Value: Integer);
    procedure Set_BandSubGenre(Value: UnicodeString);
    procedure Set_IsPlayerBand(Value: Boolean);
    procedure Set_UseCustomNames(Value: Boolean);
    procedure Set_Cash(Value: Integer);
    procedure Set_SongNameGeneratorID(Value: UnicodeString);
    procedure Set_VocalistOnlyFlag(Value: Boolean);
    procedure Set_PreferAliases(Value: Boolean);
    procedure Set_AIScript(Value: UnicodeString);
    procedure Set_RemixTitleGeneratorID(Value: UnicodeString);
    procedure Set_ExcludeMainAliasFromWebsite(Value: Boolean);
    procedure Set_BandFame(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAlt_AliasesType }

  TXMLAlt_AliasesType = class(TXMLNodeCollection, IXMLAlt_AliasesType)
  protected
    { IXMLAlt_AliasesType }
    function Get_Alias(Index: Integer): IXMLAliasType;
    function Add: IXMLAliasType;
    function Insert(const Index: Integer): IXMLAliasType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAliasType }

  TXMLAliasType = class(TXMLNode, IXMLAliasType)
  protected
    { IXMLAliasType }
    function Get_Diff_genre: Boolean;
    function Get_Genreoverride: UnicodeString;
    function Get_AliasIsGroup: Boolean;
    function Get_HideMembersInTitle: Boolean;
    function Get_GroupMembers: UnicodeString;
    function Get_AliasProfile: UnicodeString;
    function Get_GroupMemberLoopback: UnicodeString;
    procedure Set_Diff_genre(Value: Boolean);
    procedure Set_Genreoverride(Value: UnicodeString);
    procedure Set_AliasIsGroup(Value: Boolean);
    procedure Set_HideMembersInTitle(Value: Boolean);
    procedure Set_GroupMembers(Value: UnicodeString);
    procedure Set_AliasProfile(Value: UnicodeString);
    procedure Set_GroupMemberLoopback(Value: UnicodeString);
  end;

{ TXMLPredefDiscoGraphyType }

  TXMLPredefDiscoGraphyType = class(TXMLNodeCollection, IXMLPredefDiscoGraphyType)
  protected
    { IXMLPredefDiscoGraphyType }
    function Get_GeneratedRelease(Index: Integer): IXMLGeneratedReleaseType;
    function Add: IXMLGeneratedReleaseType;
    function Insert(const Index: Integer): IXMLGeneratedReleaseType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGeneratedReleaseType }

  TXMLGeneratedReleaseType = class(TXMLNode, IXMLGeneratedReleaseType)
  protected
    { IXMLGeneratedReleaseType }
    function Get_Title: UnicodeString;
    function Get_UseAlias: Boolean;
    function Get_IsVA: Boolean;
    function Get_Triggered: Boolean;
    function Get_ReleaseAlias: UnicodeString;
    function Get_RecordLabel: UnicodeString;
    function Get_ReleaseTriggerDate: UnicodeString;
    function Get_ReleaseFormat: UnicodeString;
    function Get_ReleaseGenre: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ReleaseParentUID: UnicodeString;
    function Get_ReleaseNotes: UnicodeString;
    function Get_NumPressings: Integer;
    function Get_PressingLimit: Integer;
    function Get_CoverFront: UnicodeString;
    function Get_CoverBack: UnicodeString;
    function Get_IsTrueVA: Boolean;
    function Get_CDrFlag: Boolean;
    function Get_TracksContainer: IXMLTracksContainerType;
    function Get_ReleaseArtists: IXMLReleaseArtistsType;
    procedure Set_Title(Value: UnicodeString);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_IsVA(Value: Boolean);
    procedure Set_Triggered(Value: Boolean);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_ReleaseTriggerDate(Value: UnicodeString);
    procedure Set_ReleaseFormat(Value: UnicodeString);
    procedure Set_ReleaseGenre(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ReleaseParentUID(Value: UnicodeString);
    procedure Set_ReleaseNotes(Value: UnicodeString);
    procedure Set_NumPressings(Value: Integer);
    procedure Set_PressingLimit(Value: Integer);
    procedure Set_CoverFront(Value: UnicodeString);
    procedure Set_CoverBack(Value: UnicodeString);
    procedure Set_IsTrueVA(Value: Boolean);
    procedure Set_CDrFlag(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTracksContainerType }

  TXMLTracksContainerType = class(TXMLNodeCollection, IXMLTracksContainerType)
  protected
    { IXMLTracksContainerType }
    function Get_GeneratedDisc(Index: Integer): IXMLGeneratedDiscType;
    function Add: IXMLGeneratedDiscType;
    function Insert(const Index: Integer): IXMLGeneratedDiscType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGeneratedDiscType }

  TXMLGeneratedDiscType = class(TXMLNode, IXMLGeneratedDiscType)
  private
    FGeneratedTrack: IXMLGeneratedTrackTypeList;
  protected
    { IXMLGeneratedDiscType }
    function Get_CDMixed: Boolean;
    function Get_GeneratedTrack: IXMLGeneratedTrackTypeList;
    procedure Set_CDMixed(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGeneratedTrackType }

  TXMLGeneratedTrackType = class(TXMLNode, IXMLGeneratedTrackType)
  protected
    { IXMLGeneratedTrackType }
    function Get_Len: Integer;
    function Get_Featuring: UnicodeString;
    function Get_GenreOverride: UnicodeString;
    function Get_Artist: UnicodeString;
    function Get_ArtistJoin: UnicodeString;
    function Get_Remixer: UnicodeString;
    procedure Set_Len(Value: Integer);
    procedure Set_Featuring(Value: UnicodeString);
    procedure Set_GenreOverride(Value: UnicodeString);
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_ArtistJoin(Value: UnicodeString);
    procedure Set_Remixer(Value: UnicodeString);
  end;

{ TXMLGeneratedTrackTypeList }

  TXMLGeneratedTrackTypeList = class(TXMLNodeCollection, IXMLGeneratedTrackTypeList)
  protected
    { IXMLGeneratedTrackTypeList }
    function Add: IXMLGeneratedTrackType;
    function Insert(const Index: Integer): IXMLGeneratedTrackType;

    function Get_Item(Index: Integer): IXMLGeneratedTrackType;
  end;

{ TXMLReleaseArtistsType }

  TXMLReleaseArtistsType = class(TXMLNodeCollection, IXMLReleaseArtistsType)
  protected
    { IXMLReleaseArtistsType }
    function Get_ReleaseArtistData(Index: Integer): IXMLReleaseArtistEntryType;
    function Add: IXMLReleaseArtistEntryType;
    function Insert(const Index: Integer): IXMLReleaseArtistEntryType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseArtistEntryType }

  TXMLReleaseArtistEntryType = class(TXMLNode, IXMLReleaseArtistEntryType)
  protected
    { IXMLReleaseArtistEntryType }
    function Get_Join: UnicodeString;
    procedure Set_Join(Value: UnicodeString);
  end;

{ TXMLMembersType }

  TXMLMembersType = class(TXMLNodeCollection, IXMLMembersType)
  protected
    { IXMLMembersType }
    function Get_Artist(Index: Integer): IXMLArtistType;
    function Add: IXMLArtistType;
    function Insert(const Index: Integer): IXMLArtistType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLArtistType }

  TXMLArtistType = class(TXMLNode, IXMLArtistType)
  protected
    { IXMLArtistType }
    function Get_FirstName: UnicodeString;
    function Get_LastName: UnicodeString;
    function Get_BirthYear: Integer;
    function Get_BirthDate: UnicodeString;
    function Get_Inspiration: Integer;
    function Get_ArtistBio: UnicodeString;
    function Get_BandLeader: Integer;
    function Get_MemberPhoto: UnicodeString;
    function Get_MemberJoinYear: Integer;
    function Get_MemberWillLeaveBand: Integer;
    function Get_Handle: UnicodeString;
    function Get_Gender: UnicodeString;
    function Get_Country: UnicodeString;
    function Get_City: UnicodeString;
    function Get_Email: UnicodeString;
    function Get_FavouriteGenre: UnicodeString;
    function Get_PrimaryRole: UnicodeString;
    function Get_SecondaryRole: UnicodeString;
    function Get_Turntables: Integer;
    function Get_Playing: Integer;
    function Get_StagePresence: Integer;
    function Get_Mixing: Integer;
    function Get_Composing: Integer;
    function Get_Hardware: Integer;
    function Get_Software: Integer;
    function Get_Business: Integer;
    function Get_MemberLeaveYear: Integer;
    function Get_Voice: Integer;
    procedure Set_FirstName(Value: UnicodeString);
    procedure Set_LastName(Value: UnicodeString);
    procedure Set_BirthYear(Value: Integer);
    procedure Set_BirthDate(Value: UnicodeString);
    procedure Set_Inspiration(Value: Integer);
    procedure Set_ArtistBio(Value: UnicodeString);
    procedure Set_BandLeader(Value: Integer);
    procedure Set_MemberPhoto(Value: UnicodeString);
    procedure Set_MemberJoinYear(Value: Integer);
    procedure Set_MemberWillLeaveBand(Value: Integer);
    procedure Set_Handle(Value: UnicodeString);
    procedure Set_Gender(Value: UnicodeString);
    procedure Set_Country(Value: UnicodeString);
    procedure Set_City(Value: UnicodeString);
    procedure Set_Email(Value: UnicodeString);
    procedure Set_FavouriteGenre(Value: UnicodeString);
    procedure Set_PrimaryRole(Value: UnicodeString);
    procedure Set_SecondaryRole(Value: UnicodeString);
    procedure Set_Turntables(Value: Integer);
    procedure Set_Playing(Value: Integer);
    procedure Set_StagePresence(Value: Integer);
    procedure Set_Mixing(Value: Integer);
    procedure Set_Composing(Value: Integer);
    procedure Set_Hardware(Value: Integer);
    procedure Set_Software(Value: Integer);
    procedure Set_Business(Value: Integer);
    procedure Set_MemberLeaveYear(Value: Integer);
    procedure Set_Voice(Value: Integer);
  end;

{ TXMLGearListType }

  TXMLGearListType = class(TXMLNode, IXMLGearListType)
  protected
    { IXMLGearListType }
    function Get_Hardware: IXMLHardwareType;
    function Get_SoundLibs: IXMLSoundLibsType;
    function Get_Software: IXMLSoftwareType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLHardwareType }

  TXMLHardwareType = class(TXMLNodeCollection, IXMLHardwareType)
  protected
    { IXMLHardwareType }
    function Get_HWItem(Index: Integer): IXMLHWItemType;
    function Add: IXMLHWItemType;
    function Insert(const Index: Integer): IXMLHWItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLHWItemType }

  TXMLHWItemType = class(TXMLNode, IXMLHWItemType)
  protected
    { IXMLHWItemType }
    function Get_Priceoverride: Integer;
    function Get_Proto: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_Connections: IXMLConnectionsType;
    procedure Set_Priceoverride(Value: Integer);
    procedure Set_Proto(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLConnectionsType }

  TXMLConnectionsType = class(TXMLNodeCollection, IXMLConnectionsType)
  protected
    { IXMLConnectionsType }
    function Get_InputOverride(Index: Integer): IXMLInputOverrideType;
    function Add: IXMLInputOverrideType;
    function Insert(const Index: Integer): IXMLInputOverrideType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLInputOverrideType }

  TXMLInputOverrideType = class(TXMLNode, IXMLInputOverrideType)
  protected
    { IXMLInputOverrideType }
    function Get_Source_port: UnicodeString;
    function Get_Connect_device: UnicodeString;
    function Get_Connect_port: UnicodeString;
    procedure Set_Source_port(Value: UnicodeString);
    procedure Set_Connect_device(Value: UnicodeString);
    procedure Set_Connect_port(Value: UnicodeString);
  end;

{ TXMLSoundLibsType }

  TXMLSoundLibsType = class(TXMLNodeCollection, IXMLSoundLibsType)
  protected
    { IXMLSoundLibsType }
    function Get_LibItem(Index: Integer): IXMLLibItemType;
    function Add: IXMLLibItemType;
    function Insert(const Index: Integer): IXMLLibItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLibItemType }

  TXMLLibItemType = class(TXMLNode, IXMLLibItemType)
  protected
    { IXMLLibItemType }
    function Get_Manufacturer: UnicodeString;
    function Get_Slibname: UnicodeString;
    function Get_Priceoverride: Integer;
    procedure Set_Manufacturer(Value: UnicodeString);
    procedure Set_Slibname(Value: UnicodeString);
    procedure Set_Priceoverride(Value: Integer);
  end;

{ TXMLSoftwareType }

  TXMLSoftwareType = class(TXMLNodeCollection, IXMLSoftwareType)
  protected
    { IXMLSoftwareType }
    function Get_SWItem(Index: Integer): IXMLSWItemType;
    function Add: IXMLSWItemType;
    function Insert(const Index: Integer): IXMLSWItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSWItemType }

  TXMLSWItemType = class(TXMLNode, IXMLSWItemType)
  protected
    { IXMLSWItemType }
    function Get_Priceoverride: Integer;
    procedure Set_Priceoverride(Value: Integer);
  end;

{ Global Functions }

function GetPreDefinedArtists(Doc: IXMLDocument): IXMLPreDefinedArtistsType;
function LoadPreDefinedArtists(const FileName: string): IXMLPreDefinedArtistsType;
function NewPreDefinedArtists: IXMLPreDefinedArtistsType;

const
  TargetNamespace = '';

implementation

uses Xml.xmlutil;

{ Global Functions }

function GetPreDefinedArtists(Doc: IXMLDocument): IXMLPreDefinedArtistsType;
begin
  Result := Doc.GetDocBinding('PreDefinedArtists', TXMLPreDefinedArtistsType, TargetNamespace) as IXMLPreDefinedArtistsType;
end;

function LoadPreDefinedArtists(const FileName: string): IXMLPreDefinedArtistsType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('PreDefinedArtists', TXMLPreDefinedArtistsType, TargetNamespace) as IXMLPreDefinedArtistsType;
end;

function NewPreDefinedArtists: IXMLPreDefinedArtistsType;
begin
  Result := NewXMLDocument.GetDocBinding('PreDefinedArtists', TXMLPreDefinedArtistsType, TargetNamespace) as IXMLPreDefinedArtistsType;
end;

{ TXMLPreDefinedArtistsType }

procedure TXMLPreDefinedArtistsType.AfterConstruction;
begin
  RegisterChildNode('Band', TXMLBandType);
  ItemTag := 'Band';
  ItemInterface := IXMLBandType;
  inherited;
end;

function TXMLPreDefinedArtistsType.Get_Band(Index: Integer): IXMLBandType;
begin
  Result := List[Index] as IXMLBandType;
end;

function TXMLPreDefinedArtistsType.Add: IXMLBandType;
begin
  Result := AddItem(-1) as IXMLBandType;
end;

function TXMLPreDefinedArtistsType.Insert(const Index: Integer): IXMLBandType;
begin
  Result := AddItem(Index) as IXMLBandType;
end;

{ TXMLBandType }

procedure TXMLBandType.AfterConstruction;
begin
  RegisterChildNode('Alt_Aliases', TXMLAlt_AliasesType);
  RegisterChildNode('PredefDiscoGraphy', TXMLPredefDiscoGraphyType);
  RegisterChildNode('Members', TXMLMembersType);
  RegisterChildNode('GearList', TXMLGearListType);
  inherited;
end;

function TXMLBandType.Get_Name: UnicodeString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLBandType.Set_Name(Value: UnicodeString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLBandType.Get_BandStartYear: Integer;
begin
  Result := ChildNodes['BandStartYear'].NodeValue;
end;

procedure TXMLBandType.Set_BandStartYear(Value: Integer);
begin
  ChildNodes['BandStartYear'].NodeValue := Value;
end;

function TXMLBandType.Get_BandWebsite: UnicodeString;
begin
  Result := ChildNodes['BandWebsite'].Text;
end;

procedure TXMLBandType.Set_BandWebsite(Value: UnicodeString);
begin
  ChildNodes['BandWebsite'].NodeValue := Value;
end;

function TXMLBandType.Get_BandBiographyText: UnicodeString;
begin
  Result := ChildNodes['BandBiographyText'].Text;
end;

procedure TXMLBandType.Set_BandBiographyText(Value: UnicodeString);
begin
  ChildNodes['BandBiographyText'].NodeValue := Value;
end;

function TXMLBandType.Get_BandMainGenre: UnicodeString;
begin
  Result := ChildNodes['BandMainGenre'].Text;
end;

procedure TXMLBandType.Set_BandMainGenre(Value: UnicodeString);
begin
  ChildNodes['BandMainGenre'].NodeValue := Value;
end;

function TXMLBandType.Get_BandFixedSubGenre: Boolean;
begin
  Result := ChildNodes['BandFixedSubGenre'].NodeValue;
end;

procedure TXMLBandType.Set_BandFixedSubGenre(Value: Boolean);
begin
  ChildNodes['BandFixedSubGenre'].NodeValue := Value;
end;

function TXMLBandType.Get_Alt_Aliases: IXMLAlt_AliasesType;
begin
  Result := ChildNodes['Alt_Aliases'] as IXMLAlt_AliasesType;
end;

function TXMLBandType.Get_SoloProject: Integer;
begin
  Result := ChildNodes['SoloProject'].NodeValue;
end;

procedure TXMLBandType.Set_SoloProject(Value: Integer);
begin
  ChildNodes['SoloProject'].NodeValue := Value;
end;

function TXMLBandType.Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
begin
  Result := ChildNodes['PredefDiscoGraphy'] as IXMLPredefDiscoGraphyType;
end;

function TXMLBandType.Get_Members: IXMLMembersType;
begin
  Result := ChildNodes['Members'] as IXMLMembersType;
end;

function TXMLBandType.Get_BandSubGenre: UnicodeString;
begin
  Result := ChildNodes['BandSubGenre'].Text;
end;

procedure TXMLBandType.Set_BandSubGenre(Value: UnicodeString);
begin
  ChildNodes['BandSubGenre'].NodeValue := Value;
end;

function TXMLBandType.Get_IsPlayerBand: Boolean;
begin
  Result := ChildNodes['IsPlayerBand'].NodeValue;
end;

procedure TXMLBandType.Set_IsPlayerBand(Value: Boolean);
begin
  ChildNodes['IsPlayerBand'].NodeValue := Value;
end;

function TXMLBandType.Get_UseCustomNames: Boolean;
begin
  Result := ChildNodes['UseCustomNames'].NodeValue;
end;

procedure TXMLBandType.Set_UseCustomNames(Value: Boolean);
begin
  ChildNodes['UseCustomNames'].NodeValue := Value;
end;

function TXMLBandType.Get_Cash: Integer;
begin
  Result := ChildNodes['Cash'].NodeValue;
end;

procedure TXMLBandType.Set_Cash(Value: Integer);
begin
  ChildNodes['Cash'].NodeValue := Value;
end;

function TXMLBandType.Get_GearList: IXMLGearListType;
begin
  Result := ChildNodes['GearList'] as IXMLGearListType;
end;

function TXMLBandType.Get_SongNameGeneratorID: UnicodeString;
begin
  Result := ChildNodes['SongNameGeneratorID'].Text;
end;

procedure TXMLBandType.Set_SongNameGeneratorID(Value: UnicodeString);
begin
  ChildNodes['SongNameGeneratorID'].NodeValue := Value;
end;

function TXMLBandType.Get_VocalistOnlyFlag: Boolean;
begin
  Result := ChildNodes['VocalistOnlyFlag'].NodeValue;
end;

procedure TXMLBandType.Set_VocalistOnlyFlag(Value: Boolean);
begin
  ChildNodes['VocalistOnlyFlag'].NodeValue := Value;
end;

function TXMLBandType.Get_PreferAliases: Boolean;
begin
  Result := ChildNodes['PreferAliases'].NodeValue;
end;

procedure TXMLBandType.Set_PreferAliases(Value: Boolean);
begin
  ChildNodes['PreferAliases'].NodeValue := Value;
end;

function TXMLBandType.Get_AIScript: UnicodeString;
begin
  Result := ChildNodes['AIScript'].Text;
end;

procedure TXMLBandType.Set_AIScript(Value: UnicodeString);
begin
  ChildNodes['AIScript'].NodeValue := Value;
end;

function TXMLBandType.Get_RemixTitleGeneratorID: UnicodeString;
begin
  Result := ChildNodes['RemixTitleGeneratorID'].Text;
end;

procedure TXMLBandType.Set_RemixTitleGeneratorID(Value: UnicodeString);
begin
  ChildNodes['RemixTitleGeneratorID'].NodeValue := Value;
end;

function TXMLBandType.Get_ExcludeMainAliasFromWebsite: Boolean;
begin
  Result := ChildNodes['ExcludeMainAliasFromWebsite'].NodeValue;
end;

procedure TXMLBandType.Set_ExcludeMainAliasFromWebsite(Value: Boolean);
begin
  ChildNodes['ExcludeMainAliasFromWebsite'].NodeValue := Value;
end;

function TXMLBandType.Get_BandFame: Integer;
begin
  Result := ChildNodes['BandFame'].NodeValue;
end;

procedure TXMLBandType.Set_BandFame(Value: Integer);
begin
  ChildNodes['BandFame'].NodeValue := Value;
end;

{ TXMLAlt_AliasesType }

procedure TXMLAlt_AliasesType.AfterConstruction;
begin
  RegisterChildNode('Alias', TXMLAliasType);
  ItemTag := 'Alias';
  ItemInterface := IXMLAliasType;
  inherited;
end;

function TXMLAlt_AliasesType.Get_Alias(Index: Integer): IXMLAliasType;
begin
  Result := List[Index] as IXMLAliasType;
end;

function TXMLAlt_AliasesType.Add: IXMLAliasType;
begin
  Result := AddItem(-1) as IXMLAliasType;
end;

function TXMLAlt_AliasesType.Insert(const Index: Integer): IXMLAliasType;
begin
  Result := AddItem(Index) as IXMLAliasType;
end;

{ TXMLAliasType }

function TXMLAliasType.Get_Diff_genre: Boolean;
begin
  Result := AttributeNodes['diff_genre'].NodeValue;
end;

procedure TXMLAliasType.Set_Diff_genre(Value: Boolean);
begin
  SetAttribute('diff_genre', Value);
end;

function TXMLAliasType.Get_Genreoverride: UnicodeString;
begin
  Result := AttributeNodes['genreoverride'].Text;
end;

procedure TXMLAliasType.Set_Genreoverride(Value: UnicodeString);
begin
  SetAttribute('genreoverride', Value);
end;

function TXMLAliasType.Get_AliasIsGroup: Boolean;
begin
  Result := AttributeNodes['AliasIsGroup'].NodeValue;
end;

procedure TXMLAliasType.Set_AliasIsGroup(Value: Boolean);
begin
  SetAttribute('AliasIsGroup', Value);
end;

function TXMLAliasType.Get_HideMembersInTitle: Boolean;
begin
  Result := AttributeNodes['HideMembersInTitle'].NodeValue;
end;

procedure TXMLAliasType.Set_HideMembersInTitle(Value: Boolean);
begin
  SetAttribute('HideMembersInTitle', Value);
end;

function TXMLAliasType.Get_GroupMembers: UnicodeString;
begin
  Result := AttributeNodes['GroupMembers'].Text;
end;

procedure TXMLAliasType.Set_GroupMembers(Value: UnicodeString);
begin
  SetAttribute('GroupMembers', Value);
end;

function TXMLAliasType.Get_AliasProfile: UnicodeString;
begin
  Result := AttributeNodes['AliasProfile'].Text;
end;

procedure TXMLAliasType.Set_AliasProfile(Value: UnicodeString);
begin
  SetAttribute('AliasProfile', Value);
end;

function TXMLAliasType.Get_GroupMemberLoopback: UnicodeString;
begin
  Result := AttributeNodes['GroupMemberLoopback'].Text;
end;

procedure TXMLAliasType.Set_GroupMemberLoopback(Value: UnicodeString);
begin
  SetAttribute('GroupMemberLoopback', Value);
end;

{ TXMLPredefDiscoGraphyType }

procedure TXMLPredefDiscoGraphyType.AfterConstruction;
begin
  RegisterChildNode('GeneratedRelease', TXMLGeneratedReleaseType);
  ItemTag := 'GeneratedRelease';
  ItemInterface := IXMLGeneratedReleaseType;
  inherited;
end;

function TXMLPredefDiscoGraphyType.Get_GeneratedRelease(Index: Integer): IXMLGeneratedReleaseType;
begin
  Result := List[Index] as IXMLGeneratedReleaseType;
end;

function TXMLPredefDiscoGraphyType.Add: IXMLGeneratedReleaseType;
begin
  Result := AddItem(-1) as IXMLGeneratedReleaseType;
end;

function TXMLPredefDiscoGraphyType.Insert(const Index: Integer): IXMLGeneratedReleaseType;
begin
  Result := AddItem(Index) as IXMLGeneratedReleaseType;
end;

{ TXMLGeneratedReleaseType }

procedure TXMLGeneratedReleaseType.AfterConstruction;
begin
  RegisterChildNode('TracksContainer', TXMLTracksContainerType);
  RegisterChildNode('ReleaseArtists', TXMLReleaseArtistsType);
  inherited;
end;

function TXMLGeneratedReleaseType.Get_Title: UnicodeString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_Title(Value: UnicodeString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_UseAlias: Boolean;
begin
  Result := ChildNodes['UseAlias'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_UseAlias(Value: Boolean);
begin
  ChildNodes['UseAlias'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_IsVA: Boolean;
begin
  Result := ChildNodes['IsVA'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_IsVA(Value: Boolean);
begin
  ChildNodes['IsVA'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_Triggered: Boolean;
begin
  Result := ChildNodes['Triggered'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_Triggered(Value: Boolean);
begin
  ChildNodes['Triggered'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseAlias: UnicodeString;
begin
  Result := ChildNodes['ReleaseAlias'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseAlias(Value: UnicodeString);
begin
  ChildNodes['ReleaseAlias'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_RecordLabel: UnicodeString;
begin
  Result := ChildNodes['RecordLabel'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_RecordLabel(Value: UnicodeString);
begin
  ChildNodes['RecordLabel'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseTriggerDate: UnicodeString;
begin
  Result := ChildNodes['ReleaseTriggerDate'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseTriggerDate(Value: UnicodeString);
begin
  ChildNodes['ReleaseTriggerDate'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseFormat: UnicodeString;
begin
  Result := ChildNodes['ReleaseFormat'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseFormat(Value: UnicodeString);
begin
  ChildNodes['ReleaseFormat'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseGenre: UnicodeString;
begin
  Result := ChildNodes['ReleaseGenre'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseGenre(Value: UnicodeString);
begin
  ChildNodes['ReleaseGenre'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseUID: UnicodeString;
begin
  Result := ChildNodes['ReleaseUID'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseUID(Value: UnicodeString);
begin
  ChildNodes['ReleaseUID'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseParentUID: UnicodeString;
begin
  Result := ChildNodes['ReleaseParentUID'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseParentUID(Value: UnicodeString);
begin
  ChildNodes['ReleaseParentUID'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_ReleaseNotes: UnicodeString;
begin
  Result := ChildNodes['ReleaseNotes'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseNotes(Value: UnicodeString);
begin
  ChildNodes['ReleaseNotes'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_NumPressings: Integer;
begin
  Result := ChildNodes['NumPressings'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_NumPressings(Value: Integer);
begin
  ChildNodes['NumPressings'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_PressingLimit: Integer;
begin
  Result := ChildNodes['PressingLimit'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_PressingLimit(Value: Integer);
begin
  ChildNodes['PressingLimit'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_CoverFront: UnicodeString;
begin
  Result := ChildNodes['CoverFront'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_CoverFront(Value: UnicodeString);
begin
  ChildNodes['CoverFront'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_CoverBack: UnicodeString;
begin
  Result := ChildNodes['CoverBack'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_CoverBack(Value: UnicodeString);
begin
  ChildNodes['CoverBack'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_IsTrueVA: Boolean;
begin
  Result := ChildNodes['IsTrueVA'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_IsTrueVA(Value: Boolean);
begin
  ChildNodes['IsTrueVA'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_CDrFlag: Boolean;
begin
  Result := ChildNodes['CDrFlag'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_CDrFlag(Value: Boolean);
begin
  ChildNodes['CDrFlag'].NodeValue := Value;
end;

function TXMLGeneratedReleaseType.Get_TracksContainer: IXMLTracksContainerType;
begin
  Result := ChildNodes['TracksContainer'] as IXMLTracksContainerType;
end;

function TXMLGeneratedReleaseType.Get_ReleaseArtists: IXMLReleaseArtistsType;
begin
  Result := ChildNodes['ReleaseArtists'] as IXMLReleaseArtistsType;
end;

{ TXMLTracksContainerType }

procedure TXMLTracksContainerType.AfterConstruction;
begin
  RegisterChildNode('GeneratedDisc', TXMLGeneratedDiscType);
  ItemTag := 'GeneratedDisc';
  ItemInterface := IXMLGeneratedDiscType;
  inherited;
end;

function TXMLTracksContainerType.Get_GeneratedDisc(Index: Integer): IXMLGeneratedDiscType;
begin
  Result := List[Index] as IXMLGeneratedDiscType;
end;

function TXMLTracksContainerType.Add: IXMLGeneratedDiscType;
begin
  Result := AddItem(-1) as IXMLGeneratedDiscType;
end;

function TXMLTracksContainerType.Insert(const Index: Integer): IXMLGeneratedDiscType;
begin
  Result := AddItem(Index) as IXMLGeneratedDiscType;
end;

{ TXMLGeneratedDiscType }

procedure TXMLGeneratedDiscType.AfterConstruction;
begin
  RegisterChildNode('GeneratedTrack', TXMLGeneratedTrackType);
  FGeneratedTrack := CreateCollection(TXMLGeneratedTrackTypeList, IXMLGeneratedTrackType, 'GeneratedTrack') as IXMLGeneratedTrackTypeList;
  inherited;
end;

function TXMLGeneratedDiscType.Get_CDMixed: Boolean;
begin
  Result := ChildNodes['CDMixed'].NodeValue;
end;

procedure TXMLGeneratedDiscType.Set_CDMixed(Value: Boolean);
begin
  ChildNodes['CDMixed'].NodeValue := Value;
end;

function TXMLGeneratedDiscType.Get_GeneratedTrack: IXMLGeneratedTrackTypeList;
begin
  Result := FGeneratedTrack;
end;

{ TXMLGeneratedTrackType }

function TXMLGeneratedTrackType.Get_Len: Integer;
begin
  Result := AttributeNodes['len'].NodeValue;
end;

procedure TXMLGeneratedTrackType.Set_Len(Value: Integer);
begin
  SetAttribute('len', Value);
end;

function TXMLGeneratedTrackType.Get_Featuring: UnicodeString;
begin
  Result := AttributeNodes['Featuring'].Text;
end;

procedure TXMLGeneratedTrackType.Set_Featuring(Value: UnicodeString);
begin
  SetAttribute('Featuring', Value);
end;

function TXMLGeneratedTrackType.Get_GenreOverride: UnicodeString;
begin
  Result := AttributeNodes['GenreOverride'].Text;
end;

procedure TXMLGeneratedTrackType.Set_GenreOverride(Value: UnicodeString);
begin
  SetAttribute('GenreOverride', Value);
end;

function TXMLGeneratedTrackType.Get_Artist: UnicodeString;
begin
  Result := AttributeNodes['Artist'].Text;
end;

procedure TXMLGeneratedTrackType.Set_Artist(Value: UnicodeString);
begin
  SetAttribute('Artist', Value);
end;

function TXMLGeneratedTrackType.Get_ArtistJoin: UnicodeString;
begin
  Result := AttributeNodes['ArtistJoin'].Text;
end;

procedure TXMLGeneratedTrackType.Set_ArtistJoin(Value: UnicodeString);
begin
  SetAttribute('ArtistJoin', Value);
end;

function TXMLGeneratedTrackType.Get_Remixer: UnicodeString;
begin
  Result := AttributeNodes['Remixer'].Text;
end;

procedure TXMLGeneratedTrackType.Set_Remixer(Value: UnicodeString);
begin
  SetAttribute('Remixer', Value);
end;

{ TXMLGeneratedTrackTypeList }

function TXMLGeneratedTrackTypeList.Add: IXMLGeneratedTrackType;
begin
  Result := AddItem(-1) as IXMLGeneratedTrackType;
end;

function TXMLGeneratedTrackTypeList.Insert(const Index: Integer): IXMLGeneratedTrackType;
begin
  Result := AddItem(Index) as IXMLGeneratedTrackType;
end;

function TXMLGeneratedTrackTypeList.Get_Item(Index: Integer): IXMLGeneratedTrackType;
begin
  Result := List[Index] as IXMLGeneratedTrackType;
end;

{ TXMLReleaseArtistsType }

procedure TXMLReleaseArtistsType.AfterConstruction;
begin
  RegisterChildNode('ReleaseArtistData', TXMLReleaseArtistEntryType);
  ItemTag := 'ReleaseArtistData';
  ItemInterface := IXMLReleaseArtistEntryType;
  inherited;
end;

function TXMLReleaseArtistsType.Get_ReleaseArtistData(Index: Integer): IXMLReleaseArtistEntryType;
begin
  Result := List[Index] as IXMLReleaseArtistEntryType;
end;

function TXMLReleaseArtistsType.Add: IXMLReleaseArtistEntryType;
begin
  Result := AddItem(-1) as IXMLReleaseArtistEntryType;
end;

function TXMLReleaseArtistsType.Insert(const Index: Integer): IXMLReleaseArtistEntryType;
begin
  Result := AddItem(Index) as IXMLReleaseArtistEntryType;
end;

{ TXMLReleaseArtistEntryType }

function TXMLReleaseArtistEntryType.Get_Join: UnicodeString;
begin
  Result := AttributeNodes['join'].Text;
end;

procedure TXMLReleaseArtistEntryType.Set_Join(Value: UnicodeString);
begin
  SetAttribute('join', Value);
end;

{ TXMLMembersType }

procedure TXMLMembersType.AfterConstruction;
begin
  RegisterChildNode('Artist', TXMLArtistType);
  ItemTag := 'Artist';
  ItemInterface := IXMLArtistType;
  inherited;
end;

function TXMLMembersType.Get_Artist(Index: Integer): IXMLArtistType;
begin
  Result := List[Index] as IXMLArtistType;
end;

function TXMLMembersType.Add: IXMLArtistType;
begin
  Result := AddItem(-1) as IXMLArtistType;
end;

function TXMLMembersType.Insert(const Index: Integer): IXMLArtistType;
begin
  Result := AddItem(Index) as IXMLArtistType;
end;

{ TXMLArtistType }

function TXMLArtistType.Get_FirstName: UnicodeString;
begin
  Result := ChildNodes['FirstName'].Text;
end;

procedure TXMLArtistType.Set_FirstName(Value: UnicodeString);
begin
  ChildNodes['FirstName'].NodeValue := Value;
end;

function TXMLArtistType.Get_LastName: UnicodeString;
begin
  Result := ChildNodes['LastName'].Text;
end;

procedure TXMLArtistType.Set_LastName(Value: UnicodeString);
begin
  ChildNodes['LastName'].NodeValue := Value;
end;

function TXMLArtistType.Get_BirthYear: Integer;
begin
  Result := ChildNodes['BirthYear'].NodeValue;
end;

procedure TXMLArtistType.Set_BirthYear(Value: Integer);
begin
  ChildNodes['BirthYear'].NodeValue := Value;
end;

function TXMLArtistType.Get_BirthDate: UnicodeString;
begin
  Result := ChildNodes['BirthDate'].Text;
end;

procedure TXMLArtistType.Set_BirthDate(Value: UnicodeString);
begin
  ChildNodes['BirthDate'].NodeValue := Value;
end;

function TXMLArtistType.Get_Inspiration: Integer;
begin
  Result := ChildNodes['Inspiration'].NodeValue;
end;

procedure TXMLArtistType.Set_Inspiration(Value: Integer);
begin
  ChildNodes['Inspiration'].NodeValue := Value;
end;

function TXMLArtistType.Get_ArtistBio: UnicodeString;
begin
  Result := ChildNodes['ArtistBio'].Text;
end;

procedure TXMLArtistType.Set_ArtistBio(Value: UnicodeString);
begin
  ChildNodes['ArtistBio'].NodeValue := Value;
end;

function TXMLArtistType.Get_BandLeader: Integer;
begin
  Result := ChildNodes['BandLeader'].NodeValue;
end;

procedure TXMLArtistType.Set_BandLeader(Value: Integer);
begin
  ChildNodes['BandLeader'].NodeValue := Value;
end;

function TXMLArtistType.Get_MemberPhoto: UnicodeString;
begin
  Result := ChildNodes['MemberPhoto'].Text;
end;

procedure TXMLArtistType.Set_MemberPhoto(Value: UnicodeString);
begin
  ChildNodes['MemberPhoto'].NodeValue := Value;
end;

function TXMLArtistType.Get_MemberJoinYear: Integer;
begin
  Result := ChildNodes['MemberJoinYear'].NodeValue;
end;

procedure TXMLArtistType.Set_MemberJoinYear(Value: Integer);
begin
  ChildNodes['MemberJoinYear'].NodeValue := Value;
end;

function TXMLArtistType.Get_MemberWillLeaveBand: Integer;
begin
  Result := ChildNodes['MemberWillLeaveBand'].NodeValue;
end;

procedure TXMLArtistType.Set_MemberWillLeaveBand(Value: Integer);
begin
  ChildNodes['MemberWillLeaveBand'].NodeValue := Value;
end;

function TXMLArtistType.Get_Handle: UnicodeString;
begin
  Result := ChildNodes['Handle'].Text;
end;

procedure TXMLArtistType.Set_Handle(Value: UnicodeString);
begin
  ChildNodes['Handle'].NodeValue := Value;
end;

function TXMLArtistType.Get_Gender: UnicodeString;
begin
  Result := ChildNodes['Gender'].Text;
end;

procedure TXMLArtistType.Set_Gender(Value: UnicodeString);
begin
  ChildNodes['Gender'].NodeValue := Value;
end;

function TXMLArtistType.Get_Country: UnicodeString;
begin
  Result := ChildNodes['Country'].Text;
end;

procedure TXMLArtistType.Set_Country(Value: UnicodeString);
begin
  ChildNodes['Country'].NodeValue := Value;
end;

function TXMLArtistType.Get_City: UnicodeString;
begin
  Result := ChildNodes['City'].Text;
end;

procedure TXMLArtistType.Set_City(Value: UnicodeString);
begin
  ChildNodes['City'].NodeValue := Value;
end;

function TXMLArtistType.Get_Email: UnicodeString;
begin
  Result := ChildNodes['email'].Text;
end;

procedure TXMLArtistType.Set_Email(Value: UnicodeString);
begin
  ChildNodes['email'].NodeValue := Value;
end;

function TXMLArtistType.Get_FavouriteGenre: UnicodeString;
begin
  Result := ChildNodes['FavouriteGenre'].Text;
end;

procedure TXMLArtistType.Set_FavouriteGenre(Value: UnicodeString);
begin
  ChildNodes['FavouriteGenre'].NodeValue := Value;
end;

function TXMLArtistType.Get_PrimaryRole: UnicodeString;
begin
  Result := ChildNodes['PrimaryRole'].Text;
end;

procedure TXMLArtistType.Set_PrimaryRole(Value: UnicodeString);
begin
  ChildNodes['PrimaryRole'].NodeValue := Value;
end;

function TXMLArtistType.Get_SecondaryRole: UnicodeString;
begin
  Result := ChildNodes['SecondaryRole'].Text;
end;

procedure TXMLArtistType.Set_SecondaryRole(Value: UnicodeString);
begin
  ChildNodes['SecondaryRole'].NodeValue := Value;
end;

function TXMLArtistType.Get_Turntables: Integer;
begin
  Result := ChildNodes['Turntables'].NodeValue;
end;

procedure TXMLArtistType.Set_Turntables(Value: Integer);
begin
  ChildNodes['Turntables'].NodeValue := Value;
end;

function TXMLArtistType.Get_Playing: Integer;
begin
  Result := ChildNodes['Playing'].NodeValue;
end;

procedure TXMLArtistType.Set_Playing(Value: Integer);
begin
  ChildNodes['Playing'].NodeValue := Value;
end;

function TXMLArtistType.Get_StagePresence: Integer;
begin
  Result := ChildNodes['StagePresence'].NodeValue;
end;

procedure TXMLArtistType.Set_StagePresence(Value: Integer);
begin
  ChildNodes['StagePresence'].NodeValue := Value;
end;

function TXMLArtistType.Get_Mixing: Integer;
begin
  Result := ChildNodes['Mixing'].NodeValue;
end;

procedure TXMLArtistType.Set_Mixing(Value: Integer);
begin
  ChildNodes['Mixing'].NodeValue := Value;
end;

function TXMLArtistType.Get_Composing: Integer;
begin
  Result := ChildNodes['Composing'].NodeValue;
end;

procedure TXMLArtistType.Set_Composing(Value: Integer);
begin
  ChildNodes['Composing'].NodeValue := Value;
end;

function TXMLArtistType.Get_Hardware: Integer;
begin
  Result := ChildNodes['Hardware'].NodeValue;
end;

procedure TXMLArtistType.Set_Hardware(Value: Integer);
begin
  ChildNodes['Hardware'].NodeValue := Value;
end;

function TXMLArtistType.Get_Software: Integer;
begin
  Result := ChildNodes['Software'].NodeValue;
end;

procedure TXMLArtistType.Set_Software(Value: Integer);
begin
  ChildNodes['Software'].NodeValue := Value;
end;

function TXMLArtistType.Get_Business: Integer;
begin
  Result := ChildNodes['Business'].NodeValue;
end;

procedure TXMLArtistType.Set_Business(Value: Integer);
begin
  ChildNodes['Business'].NodeValue := Value;
end;

function TXMLArtistType.Get_MemberLeaveYear: Integer;
begin
  Result := ChildNodes['MemberLeaveYear'].NodeValue;
end;

procedure TXMLArtistType.Set_MemberLeaveYear(Value: Integer);
begin
  ChildNodes['MemberLeaveYear'].NodeValue := Value;
end;

function TXMLArtistType.Get_Voice: Integer;
begin
  Result := ChildNodes['Voice'].NodeValue;
end;

procedure TXMLArtistType.Set_Voice(Value: Integer);
begin
  ChildNodes['Voice'].NodeValue := Value;
end;

{ TXMLGearListType }

procedure TXMLGearListType.AfterConstruction;
begin
  RegisterChildNode('Hardware', TXMLHardwareType);
  RegisterChildNode('SoundLibs', TXMLSoundLibsType);
  RegisterChildNode('Software', TXMLSoftwareType);
  inherited;
end;

function TXMLGearListType.Get_Hardware: IXMLHardwareType;
begin
  Result := ChildNodes['Hardware'] as IXMLHardwareType;
end;

function TXMLGearListType.Get_SoundLibs: IXMLSoundLibsType;
begin
  Result := ChildNodes['SoundLibs'] as IXMLSoundLibsType;
end;

function TXMLGearListType.Get_Software: IXMLSoftwareType;
begin
  Result := ChildNodes['Software'] as IXMLSoftwareType;
end;

{ TXMLHardwareType }

procedure TXMLHardwareType.AfterConstruction;
begin
  RegisterChildNode('HWItem', TXMLHWItemType);
  ItemTag := 'HWItem';
  ItemInterface := IXMLHWItemType;
  inherited;
end;

function TXMLHardwareType.Get_HWItem(Index: Integer): IXMLHWItemType;
begin
  Result := List[Index] as IXMLHWItemType;
end;

function TXMLHardwareType.Add: IXMLHWItemType;
begin
  Result := AddItem(-1) as IXMLHWItemType;
end;

function TXMLHardwareType.Insert(const Index: Integer): IXMLHWItemType;
begin
  Result := AddItem(Index) as IXMLHWItemType;
end;

{ TXMLHWItemType }

procedure TXMLHWItemType.AfterConstruction;
begin
  RegisterChildNode('Connections', TXMLConnectionsType);
  inherited;
end;

function TXMLHWItemType.Get_Priceoverride: Integer;
begin
  Result := AttributeNodes['priceoverride'].NodeValue;
end;

procedure TXMLHWItemType.Set_Priceoverride(Value: Integer);
begin
  SetAttribute('priceoverride', Value);
end;

function TXMLHWItemType.Get_Proto: UnicodeString;
begin
  Result := AttributeNodes['proto'].Text;
end;

procedure TXMLHWItemType.Set_Proto(Value: UnicodeString);
begin
  SetAttribute('proto', Value);
end;

function TXMLHWItemType.Get_Title: UnicodeString;
begin
  Result := AttributeNodes['title'].Text;
end;

procedure TXMLHWItemType.Set_Title(Value: UnicodeString);
begin
  SetAttribute('title', Value);
end;

function TXMLHWItemType.Get_Connections: IXMLConnectionsType;
begin
  Result := ChildNodes['Connections'] as IXMLConnectionsType;
end;

{ TXMLConnectionsType }

procedure TXMLConnectionsType.AfterConstruction;
begin
  RegisterChildNode('InputOverride', TXMLInputOverrideType);
  ItemTag := 'InputOverride';
  ItemInterface := IXMLInputOverrideType;
  inherited;
end;

function TXMLConnectionsType.Get_InputOverride(Index: Integer): IXMLInputOverrideType;
begin
  Result := List[Index] as IXMLInputOverrideType;
end;

function TXMLConnectionsType.Add: IXMLInputOverrideType;
begin
  Result := AddItem(-1) as IXMLInputOverrideType;
end;

function TXMLConnectionsType.Insert(const Index: Integer): IXMLInputOverrideType;
begin
  Result := AddItem(Index) as IXMLInputOverrideType;
end;

{ TXMLInputOverrideType }

function TXMLInputOverrideType.Get_Source_port: UnicodeString;
begin
  Result := AttributeNodes['source_port'].Text;
end;

procedure TXMLInputOverrideType.Set_Source_port(Value: UnicodeString);
begin
  SetAttribute('source_port', Value);
end;

function TXMLInputOverrideType.Get_Connect_device: UnicodeString;
begin
  Result := AttributeNodes['connect_device'].Text;
end;

procedure TXMLInputOverrideType.Set_Connect_device(Value: UnicodeString);
begin
  SetAttribute('connect_device', Value);
end;

function TXMLInputOverrideType.Get_Connect_port: UnicodeString;
begin
  Result := AttributeNodes['connect_port'].Text;
end;

procedure TXMLInputOverrideType.Set_Connect_port(Value: UnicodeString);
begin
  SetAttribute('connect_port', Value);
end;

{ TXMLSoundLibsType }

procedure TXMLSoundLibsType.AfterConstruction;
begin
  RegisterChildNode('LibItem', TXMLLibItemType);
  ItemTag := 'LibItem';
  ItemInterface := IXMLLibItemType;
  inherited;
end;

function TXMLSoundLibsType.Get_LibItem(Index: Integer): IXMLLibItemType;
begin
  Result := List[Index] as IXMLLibItemType;
end;

function TXMLSoundLibsType.Add: IXMLLibItemType;
begin
  Result := AddItem(-1) as IXMLLibItemType;
end;

function TXMLSoundLibsType.Insert(const Index: Integer): IXMLLibItemType;
begin
  Result := AddItem(Index) as IXMLLibItemType;
end;

{ TXMLLibItemType }

function TXMLLibItemType.Get_Manufacturer: UnicodeString;
begin
  Result := AttributeNodes['manufacturer'].Text;
end;

procedure TXMLLibItemType.Set_Manufacturer(Value: UnicodeString);
begin
  SetAttribute('manufacturer', Value);
end;

function TXMLLibItemType.Get_Slibname: UnicodeString;
begin
  Result := AttributeNodes['slibname'].Text;
end;

procedure TXMLLibItemType.Set_Slibname(Value: UnicodeString);
begin
  SetAttribute('slibname', Value);
end;

function TXMLLibItemType.Get_Priceoverride: Integer;
begin
  Result := AttributeNodes['priceoverride'].NodeValue;
end;

procedure TXMLLibItemType.Set_Priceoverride(Value: Integer);
begin
  SetAttribute('priceoverride', Value);
end;

{ TXMLSoftwareType }

procedure TXMLSoftwareType.AfterConstruction;
begin
  RegisterChildNode('SWItem', TXMLSWItemType);
  ItemTag := 'SWItem';
  ItemInterface := IXMLSWItemType;
  inherited;
end;

function TXMLSoftwareType.Get_SWItem(Index: Integer): IXMLSWItemType;
begin
  Result := List[Index] as IXMLSWItemType;
end;

function TXMLSoftwareType.Add: IXMLSWItemType;
begin
  Result := AddItem(-1) as IXMLSWItemType;
end;

function TXMLSoftwareType.Insert(const Index: Integer): IXMLSWItemType;
begin
  Result := AddItem(Index) as IXMLSWItemType;
end;

{ TXMLSWItemType }

function TXMLSWItemType.Get_Priceoverride: Integer;
begin
  Result := AttributeNodes['priceoverride'].NodeValue;
end;

procedure TXMLSWItemType.Set_Priceoverride(Value: Integer);
begin
  SetAttribute('priceoverride', Value);
end;

end.