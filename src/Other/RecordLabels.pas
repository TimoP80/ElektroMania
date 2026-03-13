
{******************************************************************************************}
{                                                                                          }
{                                     XML Data Binding                                     }
{                                                                                          }
{         Generated on: 17.4.2022 16.05.56                                                 }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\RecordLabels.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\RecordLabels.xdb   }
{                                                                                          }
{******************************************************************************************}

unit RecordLabels;

interface

uses sysutils, Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLPredefRecordLabelsType = interface;
  IXMLRecordLabelType = interface;
  IXMLLabelManagersType = interface;
  IXMLReleasecodesType = interface;
  IXMLPredefDiscoGraphyType = interface;
  IXMLGeneratedReleaseType = interface;
  IXMLTracksContainerType = interface;
  IXMLGeneratedDiscType = interface;
  IXMLGeneratedTrackType = interface;
  IXMLGeneratedTrackTypeList = interface;
  IXMLReleaseArtistsType = interface;
  IXMLReleaseArtistEntryType = interface;
  IXMLReleaseSettingsType = interface;
  IXMLLabelStaffType = interface;
  IXMLStaffMemberType = interface;
  IXMLWebsiteDataType = interface;
  IXMLNewsPostsType = interface;
  IXMLWebPostType = interface;
  IXMLSignedArtistsType = interface;
  IXMLContractType = interface;

{ IXMLPredefRecordLabelsType }

  IXMLPredefRecordLabelsType = interface(IXMLNodeCollection)
    ['{700DE8A2-380E-469E-86F8-9F0A61490424}']
    { Property Accessors }
    function Get_RecordLabel(Index: Integer): IXMLRecordLabelType;
    { Methods & Properties }
    function Add: IXMLRecordLabelType;
    function Insert(const Index: Integer): IXMLRecordLabelType;
    property RecordLabel[Index: Integer]: IXMLRecordLabelType read Get_RecordLabel; default;
  end;

{ IXMLRecordLabelType }

  IXMLRecordLabelType = interface(IXMLNode)
    ['{D77D21F3-645C-43C5-8B5A-07E3DC08C999}']
    { Property Accessors }
    function Get_Name: UnicodeString;
    function Get_FoundedYear: Integer;
    function Get_LabelManagers: IXMLLabelManagersType;
    function Get_Releasecodes: IXMLReleasecodesType;
    function Get_Contact: UnicodeString;
    function Get_ParentLabel: UnicodeString;
    function Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
    function Get_ReleaseSettings: IXMLReleaseSettingsType;
    function Get_LabelStaff: IXMLLabelStaffType;
    function Get_WebsiteData: IXMLWebsiteDataType;
    function Get_LabelActive: Boolean;
    function Get_GenerateAIHypeText: Boolean;
    function Get_LabelDefunctDate: UnicodeString;
    function Get_LabelDefunctAnnouncement: UnicodeString;
    function Get_LabelDescription: UnicodeString;
    function Get_SubLabels: UnicodeString;
    function Get_Staffsize: Integer;
    function Get_LogoImage: UnicodeString;
    function Get_ReleasesMainGenre: UnicodeString;
    function Get_ReleasesFixSubGenre: Boolean;
    function Get_ReleasesSubGenre: UnicodeString;
    function Get_SignedArtists: IXMLSignedArtistsType;
    function Get_Cash: Integer;
    function Get_FoundedDate: UnicodeString;
    function Get_ArtistAgeLimit: Integer;
    function Get_DemoQualityMinimum: Integer;
    function Get_LabelURL: UnicodeString;
    function Get_ReleaseVinylsDigitally: Boolean;
    function Get_DigitalReleaseSublabel: UnicodeString;
    function Get_DigitalReleaseStartDate: UnicodeString;
    function Get_SwitchToDigitalReleases: UnicodeString;
    function Get_LabelDigitalSwitchMSGTitle: UnicodeString;
    function Get_LabelDigitalSwitchMSGText: UnicodeString;
    function Get_UseSingleReleaseCode: Boolean;
    function Get_LabelDefunctTerminateRemaining: Boolean;
    function Get_LabelLaunchMessage: UnicodeString;
    function Get_LabelRelaunchDate: UnicodeString;
    function Get_LabelRelaunchMessage: UnicodeString;
    function Get_LabelDefunctAction: UnicodeString;
    function Get_LabelDefunctSublabelSelection: UnicodeString;
    function Get_LabelDefunctMoveTarget: UnicodeString;
    function Get_ReleaseNumberStart: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_FoundedYear(Value: Integer);
    procedure Set_Contact(Value: UnicodeString);
    procedure Set_ParentLabel(Value: UnicodeString);
    procedure Set_LabelActive(Value: Boolean);
    procedure Set_GenerateAIHypeText(Value: Boolean);
    procedure Set_LabelDefunctDate(Value: UnicodeString);
    procedure Set_LabelDefunctAnnouncement(Value: UnicodeString);
    procedure Set_LabelDescription(Value: UnicodeString);
    procedure Set_SubLabels(Value: UnicodeString);
    procedure Set_Staffsize(Value: Integer);
    procedure Set_LogoImage(Value: UnicodeString);
    procedure Set_ReleasesMainGenre(Value: UnicodeString);
    procedure Set_ReleasesFixSubGenre(Value: Boolean);
    procedure Set_ReleasesSubGenre(Value: UnicodeString);
    procedure Set_Cash(Value: Integer);
    procedure Set_FoundedDate(Value: UnicodeString);
    procedure Set_ArtistAgeLimit(Value: Integer);
    procedure Set_DemoQualityMinimum(Value: Integer);
    procedure Set_LabelURL(Value: UnicodeString);
    procedure Set_ReleaseVinylsDigitally(Value: Boolean);
    procedure Set_DigitalReleaseSublabel(Value: UnicodeString);
    procedure Set_DigitalReleaseStartDate(Value: UnicodeString);
    procedure Set_SwitchToDigitalReleases(Value: UnicodeString);
    procedure Set_LabelDigitalSwitchMSGTitle(Value: UnicodeString);
    procedure Set_LabelDigitalSwitchMSGText(Value: UnicodeString);
    procedure Set_UseSingleReleaseCode(Value: Boolean);
    procedure Set_LabelDefunctTerminateRemaining(Value: Boolean);
    procedure Set_LabelLaunchMessage(Value: UnicodeString);
    procedure Set_LabelRelaunchDate(Value: UnicodeString);
    procedure Set_LabelRelaunchMessage(Value: UnicodeString);
    procedure Set_LabelDefunctAction(Value: UnicodeString);
    procedure Set_LabelDefunctSublabelSelection(Value: UnicodeString);
    procedure Set_LabelDefunctMoveTarget(Value: UnicodeString);
    procedure Set_ReleaseNumberStart(Value: Integer);
    { Methods & Properties }
    property Name: UnicodeString read Get_Name write Set_Name;
    property FoundedYear: Integer read Get_FoundedYear write Set_FoundedYear;
    property LabelManagers: IXMLLabelManagersType read Get_LabelManagers;
    property Releasecodes: IXMLReleasecodesType read Get_Releasecodes;
    property Contact: UnicodeString read Get_Contact write Set_Contact;
    property ParentLabel: UnicodeString read Get_ParentLabel write Set_ParentLabel;
    property PredefDiscoGraphy: IXMLPredefDiscoGraphyType read Get_PredefDiscoGraphy;
    property ReleaseSettings: IXMLReleaseSettingsType read Get_ReleaseSettings;
    property LabelStaff: IXMLLabelStaffType read Get_LabelStaff;
    property WebsiteData: IXMLWebsiteDataType read Get_WebsiteData;
    property LabelActive: Boolean read Get_LabelActive write Set_LabelActive;
    property GenerateAIHypeText: Boolean read Get_GenerateAIHypeText write Set_GenerateAIHypeText;
    property LabelDefunctDate: UnicodeString read Get_LabelDefunctDate write Set_LabelDefunctDate;
    property LabelDefunctAnnouncement: UnicodeString read Get_LabelDefunctAnnouncement write Set_LabelDefunctAnnouncement;
    property LabelDescription: UnicodeString read Get_LabelDescription write Set_LabelDescription;
    property SubLabels: UnicodeString read Get_SubLabels write Set_SubLabels;
    property Staffsize: Integer read Get_Staffsize write Set_Staffsize;
    property LogoImage: UnicodeString read Get_LogoImage write Set_LogoImage;
    property ReleasesMainGenre: UnicodeString read Get_ReleasesMainGenre write Set_ReleasesMainGenre;
    property ReleasesFixSubGenre: Boolean read Get_ReleasesFixSubGenre write Set_ReleasesFixSubGenre;
    property ReleasesSubGenre: UnicodeString read Get_ReleasesSubGenre write Set_ReleasesSubGenre;
    property SignedArtists: IXMLSignedArtistsType read Get_SignedArtists;
    property Cash: Integer read Get_Cash write Set_Cash;
    property FoundedDate: UnicodeString read Get_FoundedDate write Set_FoundedDate;
    property ArtistAgeLimit: Integer read Get_ArtistAgeLimit write Set_ArtistAgeLimit;
    property DemoQualityMinimum: Integer read Get_DemoQualityMinimum write Set_DemoQualityMinimum;
    property LabelURL: UnicodeString read Get_LabelURL write Set_LabelURL;
    property ReleaseVinylsDigitally: Boolean read Get_ReleaseVinylsDigitally write Set_ReleaseVinylsDigitally;
    property DigitalReleaseSublabel: UnicodeString read Get_DigitalReleaseSublabel write Set_DigitalReleaseSublabel;
    property DigitalReleaseStartDate: UnicodeString read Get_DigitalReleaseStartDate write Set_DigitalReleaseStartDate;
    property SwitchToDigitalReleases: UnicodeString read Get_SwitchToDigitalReleases write Set_SwitchToDigitalReleases;
    property LabelDigitalSwitchMSGTitle: UnicodeString read Get_LabelDigitalSwitchMSGTitle write Set_LabelDigitalSwitchMSGTitle;
    property LabelDigitalSwitchMSGText: UnicodeString read Get_LabelDigitalSwitchMSGText write Set_LabelDigitalSwitchMSGText;
    property UseSingleReleaseCode: Boolean read Get_UseSingleReleaseCode write Set_UseSingleReleaseCode;
    property LabelDefunctTerminateRemaining: Boolean read Get_LabelDefunctTerminateRemaining write Set_LabelDefunctTerminateRemaining;
    property LabelLaunchMessage: UnicodeString read Get_LabelLaunchMessage write Set_LabelLaunchMessage;
    property LabelRelaunchDate: UnicodeString read Get_LabelRelaunchDate write Set_LabelRelaunchDate;
    property LabelRelaunchMessage: UnicodeString read Get_LabelRelaunchMessage write Set_LabelRelaunchMessage;
    property LabelDefunctAction: UnicodeString read Get_LabelDefunctAction write Set_LabelDefunctAction;
    property LabelDefunctSublabelSelection: UnicodeString read Get_LabelDefunctSublabelSelection write Set_LabelDefunctSublabelSelection;
    property LabelDefunctMoveTarget: UnicodeString read Get_LabelDefunctMoveTarget write Set_LabelDefunctMoveTarget;
    property ReleaseNumberStart: Integer read Get_ReleaseNumberStart write Set_ReleaseNumberStart;
  end;

{ IXMLLabelManagersType }

  IXMLLabelManagersType = interface(IXMLNodeCollection)
    ['{2A02FD26-5CC4-42A0-B468-E0978F235F32}']
    { Property Accessors }
    function Get_Person(Index: Integer): UnicodeString;
    { Methods & Properties }
    function Add(const Person: UnicodeString): IXMLNode;
    function Insert(const Index: Integer; const Person: UnicodeString): IXMLNode;
    property Person[Index: Integer]: UnicodeString read Get_Person; default;
  end;

{ IXMLReleasecodesType }

  IXMLReleasecodesType = interface(IXMLNode)
    ['{6541412D-F2A1-4E95-8808-88973462AA4F}']
    { Property Accessors }
    function Get_Vinyl: UnicodeString;
    function Get_CD: UnicodeString;
    function Get_Digital: UnicodeString;
    procedure Set_Vinyl(Value: UnicodeString);
    procedure Set_CD(Value: UnicodeString);
    procedure Set_Digital(Value: UnicodeString);
    { Methods & Properties }
    property Vinyl: UnicodeString read Get_Vinyl write Set_Vinyl;
    property CD: UnicodeString read Get_CD write Set_CD;
    property Digital: UnicodeString read Get_Digital write Set_Digital;
  end;

{ IXMLPredefDiscoGraphyType }

  IXMLPredefDiscoGraphyType = interface(IXMLNodeCollection)
    ['{B01AE377-EA8F-4E15-8590-BADEBC033381}']
    { Property Accessors }
    function Get_GeneratedRelease(Index: Integer): IXMLGeneratedReleaseType;
    { Methods & Properties }
    function Add: IXMLGeneratedReleaseType;
    function Insert(const Index: Integer): IXMLGeneratedReleaseType;
    property GeneratedRelease[Index: Integer]: IXMLGeneratedReleaseType read Get_GeneratedRelease; default;
  end;

{ IXMLGeneratedReleaseType }

  IXMLGeneratedReleaseType = interface(IXMLNode)
    ['{0E770F3E-6664-4210-B837-ED9B8A014C91}']
    { Property Accessors }
    function Get_Artist: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_UseAlias: Boolean;
    function Get_IsVA: Boolean;
    function Get_ReleaseAlias: UnicodeString;
    function Get_RecordLabel: UnicodeString;
    function Get_Triggered: Boolean;
    function Get_ReleaseTriggerDate: UnicodeString;
    function Get_ReleaseFormat: UnicodeString;
    function Get_ReleaseGenre: UnicodeString;
    function Get_ReleaseNotes: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ReleaseParentUID: UnicodeString;
    function Get_NumPressings: Integer;
    function Get_PressingLimit: Integer;
    function Get_CoverFront: UnicodeString;
    function Get_CoverBack: UnicodeString;
    function Get_IsTrueVA: Boolean;
    function Get_CDrFlag: Boolean;
    function Get_TracksContainer: IXMLTracksContainerType;
    function Get_ReleaseArtists: IXMLReleaseArtistsType;
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_IsVA(Value: Boolean);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_Triggered(Value: Boolean);
    procedure Set_ReleaseTriggerDate(Value: UnicodeString);
    procedure Set_ReleaseFormat(Value: UnicodeString);
    procedure Set_ReleaseGenre(Value: UnicodeString);
    procedure Set_ReleaseNotes(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ReleaseParentUID(Value: UnicodeString);
    procedure Set_NumPressings(Value: Integer);
    procedure Set_PressingLimit(Value: Integer);
    procedure Set_CoverFront(Value: UnicodeString);
    procedure Set_CoverBack(Value: UnicodeString);
    procedure Set_IsTrueVA(Value: Boolean);
    procedure Set_CDrFlag(Value: Boolean);
    { Methods & Properties }
    property Artist: UnicodeString read Get_Artist write Set_Artist;
    property Title: UnicodeString read Get_Title write Set_Title;
    property UseAlias: Boolean read Get_UseAlias write Set_UseAlias;
    property IsVA: Boolean read Get_IsVA write Set_IsVA;
    property ReleaseAlias: UnicodeString read Get_ReleaseAlias write Set_ReleaseAlias;
    property RecordLabel: UnicodeString read Get_RecordLabel write Set_RecordLabel;
    property Triggered: Boolean read Get_Triggered write Set_Triggered;
    property ReleaseTriggerDate: UnicodeString read Get_ReleaseTriggerDate write Set_ReleaseTriggerDate;
    property ReleaseFormat: UnicodeString read Get_ReleaseFormat write Set_ReleaseFormat;
    property ReleaseGenre: UnicodeString read Get_ReleaseGenre write Set_ReleaseGenre;
    property ReleaseNotes: UnicodeString read Get_ReleaseNotes write Set_ReleaseNotes;
    property ReleaseUID: UnicodeString read Get_ReleaseUID write Set_ReleaseUID;
    property ReleaseParentUID: UnicodeString read Get_ReleaseParentUID write Set_ReleaseParentUID;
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
    ['{3EB38AB2-2061-4992-86C9-7A641663F030}']
    { Property Accessors }
    function Get_GeneratedDisc(Index: Integer): IXMLGeneratedDiscType;
    { Methods & Properties }
    function Add: IXMLGeneratedDiscType;
    function Insert(const Index: Integer): IXMLGeneratedDiscType;
    property GeneratedDisc[Index: Integer]: IXMLGeneratedDiscType read Get_GeneratedDisc; default;
  end;

{ IXMLGeneratedDiscType }

  IXMLGeneratedDiscType = interface(IXMLNode)
    ['{9DDD59C0-1DAB-44DB-B751-97527F7D764E}']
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
    ['{8845EF42-CADA-4D77-8B38-F7F4FC18F618}']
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
    ['{DCFC0C37-E57D-4028-86B7-4D825BFB4C21}']
    { Methods & Properties }
    function Add: IXMLGeneratedTrackType;
    function Insert(const Index: Integer): IXMLGeneratedTrackType;

    function Get_Item(Index: Integer): IXMLGeneratedTrackType;
    property Items[Index: Integer]: IXMLGeneratedTrackType read Get_Item; default;
  end;

{ IXMLReleaseArtistsType }

  IXMLReleaseArtistsType = interface(IXMLNodeCollection)
    ['{8ECC20F2-DC4B-44B8-8F07-E0127D1CB52A}']
    { Property Accessors }
    function Get_ReleaseArtistData(Index: Integer): IXMLReleaseArtistEntryType;
    { Methods & Properties }
    function Add: IXMLReleaseArtistEntryType;
    function Insert(const Index: Integer): IXMLReleaseArtistEntryType;
    property ReleaseArtistData[Index: Integer]: IXMLReleaseArtistEntryType read Get_ReleaseArtistData; default;
  end;

{ IXMLReleaseArtistEntryType }

  IXMLReleaseArtistEntryType = interface(IXMLNode)
    ['{DE2B0A6A-B311-461B-AEB2-83FD40FE83B5}']
    { Property Accessors }
    function Get_Join: UnicodeString;
    procedure Set_Join(Value: UnicodeString);
    { Methods & Properties }
    property Join: UnicodeString read Get_Join write Set_Join;
  end;

{ IXMLReleaseSettingsType }

  IXMLReleaseSettingsType = interface(IXMLNode)
    ['{EBAD93FD-6E7B-42C5-A03F-3AA5C46A8024}']
    { Property Accessors }
    function Get_Cd: Boolean;
    function Get_Vinyl: Boolean;
    function Get_Digital: Boolean;
    procedure Set_Cd(Value: Boolean);
    procedure Set_Vinyl(Value: Boolean);
    procedure Set_Digital(Value: Boolean);
    { Methods & Properties }
    property Cd: Boolean read Get_Cd write Set_Cd;
    property Vinyl: Boolean read Get_Vinyl write Set_Vinyl;
    property Digital: Boolean read Get_Digital write Set_Digital;
  end;

{ IXMLLabelStaffType }

  IXMLLabelStaffType = interface(IXMLNodeCollection)
    ['{B0B97E6B-B53C-4CB3-A249-97BE69BCFF2C}']
    { Property Accessors }
    function Get_StaffMember(Index: Integer): IXMLStaffMemberType;
    { Methods & Properties }
    function Add: IXMLStaffMemberType;
    function Insert(const Index: Integer): IXMLStaffMemberType;
    property StaffMember[Index: Integer]: IXMLStaffMemberType read Get_StaffMember; default;
  end;

{ IXMLStaffMemberType }

  IXMLStaffMemberType = interface(IXMLNode)
    ['{B0561D9A-8FE7-45BC-8E04-2A333B91A22E}']
    { Property Accessors }
    function Get_Job: UnicodeString;
    function Get_Email: UnicodeString;
    procedure Set_Job(Value: UnicodeString);
    procedure Set_Email(Value: UnicodeString);
    { Methods & Properties }
    property Job: UnicodeString read Get_Job write Set_Job;
    property Email: UnicodeString read Get_Email write Set_Email;
  end;

{ IXMLWebsiteDataType }

  IXMLWebsiteDataType = interface(IXMLNode)
    ['{89A01522-C90E-4543-A24D-B9FAB6BB4F3B}']
    { Property Accessors }
    function Get_NewsPosts: IXMLNewsPostsType;
    { Methods & Properties }
    property NewsPosts: IXMLNewsPostsType read Get_NewsPosts;
  end;

{ IXMLNewsPostsType }

  IXMLNewsPostsType = interface(IXMLNodeCollection)
    ['{C3843B41-A0B2-405D-8BED-E48BBCE23513}']
    { Property Accessors }
    function Get_WebPost(Index: Integer): IXMLWebPostType;
    { Methods & Properties }
    function Add: IXMLWebPostType;
    function Insert(const Index: Integer): IXMLWebPostType;
    property WebPost[Index: Integer]: IXMLWebPostType read Get_WebPost; default;
  end;

{ IXMLWebPostType }

  IXMLWebPostType = interface(IXMLNode)
    ['{9B6E12CD-2EDE-4F24-B866-285B5EC12A37}']
    { Property Accessors }
    function Get_PostDate: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_PostedBy: UnicodeString;
    function Get_Text: UnicodeString;
    procedure Set_PostDate(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_PostedBy(Value: UnicodeString);
    procedure Set_Text(Value: UnicodeString);
    { Methods & Properties }
    property PostDate: UnicodeString read Get_PostDate write Set_PostDate;
    property Title: UnicodeString read Get_Title write Set_Title;
    property PostedBy: UnicodeString read Get_PostedBy write Set_PostedBy;
    property Text: UnicodeString read Get_Text write Set_Text;
  end;

{ IXMLSignedArtistsType }

  IXMLSignedArtistsType = interface(IXMLNodeCollection)
    ['{6AE848A4-FD77-4276-ADCA-3530DCD7A4A0}']
    { Property Accessors }
    function Get_Contract(Index: Integer): IXMLContractType;
    { Methods & Properties }
    function Add: IXMLContractType;
    function Insert(const Index: Integer): IXMLContractType;
    property Contract[Index: Integer]: IXMLContractType read Get_Contract; default;
  end;

{ IXMLContractType }

  IXMLContractType = interface(IXMLNode)
    ['{3E43F7FF-DE94-40F4-837D-0546EC72193F}']
    { Property Accessors }
    function Get_Sign_status_artist: UnicodeString;
    function Get_Sign_status_label: UnicodeString;
    function Get_Releaseroyalty_artist: Extended;
    function Get_Releaseroyalty_label: Extended;
    function Get_Advanceminimum: Integer;
    function Get_Advancemaximum: Integer;
    function Get_Livecut_artist: Extended;
    function Get_Livecut_label: Extended;
    function Get_Signed_since: UnicodeString;
    function Get_Contract_expire: UnicodeString;
    function Get_Release_singles: Integer;
    function Get_Release_albums: Integer;
    procedure Set_Sign_status_artist(Value: UnicodeString);
    procedure Set_Sign_status_label(Value: UnicodeString);
    procedure Set_Releaseroyalty_artist(Value: Extended);
    procedure Set_Releaseroyalty_label(Value: Extended);
    procedure Set_Advanceminimum(Value: Integer);
    procedure Set_Advancemaximum(Value: Integer);
    procedure Set_Livecut_artist(Value: Extended);
    procedure Set_Livecut_label(Value: Extended);
    procedure Set_Signed_since(Value: UnicodeString);
    procedure Set_Contract_expire(Value: UnicodeString);
    procedure Set_Release_singles(Value: Integer);
    procedure Set_Release_albums(Value: Integer);
    { Methods & Properties }
    property Sign_status_artist: UnicodeString read Get_Sign_status_artist write Set_Sign_status_artist;
    property Sign_status_label: UnicodeString read Get_Sign_status_label write Set_Sign_status_label;
    property Releaseroyalty_artist: Extended read Get_Releaseroyalty_artist write Set_Releaseroyalty_artist;
    property Releaseroyalty_label: Extended read Get_Releaseroyalty_label write Set_Releaseroyalty_label;
    property Advanceminimum: Integer read Get_Advanceminimum write Set_Advanceminimum;
    property Advancemaximum: Integer read Get_Advancemaximum write Set_Advancemaximum;
    property Livecut_artist: Extended read Get_Livecut_artist write Set_Livecut_artist;
    property Livecut_label: Extended read Get_Livecut_label write Set_Livecut_label;
    property Signed_since: UnicodeString read Get_Signed_since write Set_Signed_since;
    property Contract_expire: UnicodeString read Get_Contract_expire write Set_Contract_expire;
    property Release_singles: Integer read Get_Release_singles write Set_Release_singles;
    property Release_albums: Integer read Get_Release_albums write Set_Release_albums;
  end;

{ Forward Decls }

  TXMLPredefRecordLabelsType = class;
  TXMLRecordLabelType = class;
  TXMLLabelManagersType = class;
  TXMLReleasecodesType = class;
  TXMLPredefDiscoGraphyType = class;
  TXMLGeneratedReleaseType = class;
  TXMLTracksContainerType = class;
  TXMLGeneratedDiscType = class;
  TXMLGeneratedTrackType = class;
  TXMLGeneratedTrackTypeList = class;
  TXMLReleaseArtistsType = class;
  TXMLReleaseArtistEntryType = class;
  TXMLReleaseSettingsType = class;
  TXMLLabelStaffType = class;
  TXMLStaffMemberType = class;
  TXMLWebsiteDataType = class;
  TXMLNewsPostsType = class;
  TXMLWebPostType = class;
  TXMLSignedArtistsType = class;
  TXMLContractType = class;

{ TXMLPredefRecordLabelsType }

  TXMLPredefRecordLabelsType = class(TXMLNodeCollection, IXMLPredefRecordLabelsType)
  protected
    { IXMLPredefRecordLabelsType }
    function Get_RecordLabel(Index: Integer): IXMLRecordLabelType;
    function Add: IXMLRecordLabelType;
    function Insert(const Index: Integer): IXMLRecordLabelType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRecordLabelType }

  TXMLRecordLabelType = class(TXMLNode, IXMLRecordLabelType)
  protected
    { IXMLRecordLabelType }
    function Get_Name: UnicodeString;
    function Get_FoundedYear: Integer;
    function Get_LabelManagers: IXMLLabelManagersType;
    function Get_Releasecodes: IXMLReleasecodesType;
    function Get_Contact: UnicodeString;
    function Get_ParentLabel: UnicodeString;
    function Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
    function Get_ReleaseSettings: IXMLReleaseSettingsType;
    function Get_LabelStaff: IXMLLabelStaffType;
    function Get_WebsiteData: IXMLWebsiteDataType;
    function Get_LabelActive: Boolean;
    function Get_GenerateAIHypeText: Boolean;
    function Get_LabelDefunctDate: UnicodeString;
    function Get_LabelDefunctAnnouncement: UnicodeString;
    function Get_LabelDescription: UnicodeString;
    function Get_SubLabels: UnicodeString;
    function Get_Staffsize: Integer;
    function Get_LogoImage: UnicodeString;
    function Get_ReleasesMainGenre: UnicodeString;
    function Get_ReleasesFixSubGenre: Boolean;
    function Get_ReleasesSubGenre: UnicodeString;
    function Get_SignedArtists: IXMLSignedArtistsType;
    function Get_Cash: Integer;
    function Get_FoundedDate: UnicodeString;
    function Get_ArtistAgeLimit: Integer;
    function Get_DemoQualityMinimum: Integer;
    function Get_LabelURL: UnicodeString;
    function Get_ReleaseVinylsDigitally: Boolean;
    function Get_DigitalReleaseSublabel: UnicodeString;
    function Get_DigitalReleaseStartDate: UnicodeString;
    function Get_SwitchToDigitalReleases: UnicodeString;
    function Get_LabelDigitalSwitchMSGTitle: UnicodeString;
    function Get_LabelDigitalSwitchMSGText: UnicodeString;
    function Get_UseSingleReleaseCode: Boolean;
    function Get_LabelDefunctTerminateRemaining: Boolean;
    function Get_LabelLaunchMessage: UnicodeString;
    function Get_LabelRelaunchDate: UnicodeString;
    function Get_LabelRelaunchMessage: UnicodeString;
    function Get_LabelDefunctAction: UnicodeString;
    function Get_LabelDefunctSublabelSelection: UnicodeString;
    function Get_LabelDefunctMoveTarget: UnicodeString;
    function Get_ReleaseNumberStart: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_FoundedYear(Value: Integer);
    procedure Set_Contact(Value: UnicodeString);
    procedure Set_ParentLabel(Value: UnicodeString);
    procedure Set_LabelActive(Value: Boolean);
    procedure Set_GenerateAIHypeText(Value: Boolean);
    procedure Set_LabelDefunctDate(Value: UnicodeString);
    procedure Set_LabelDefunctAnnouncement(Value: UnicodeString);
    procedure Set_LabelDescription(Value: UnicodeString);
    procedure Set_SubLabels(Value: UnicodeString);
    procedure Set_Staffsize(Value: Integer);
    procedure Set_LogoImage(Value: UnicodeString);
    procedure Set_ReleasesMainGenre(Value: UnicodeString);
    procedure Set_ReleasesFixSubGenre(Value: Boolean);
    procedure Set_ReleasesSubGenre(Value: UnicodeString);
    procedure Set_Cash(Value: Integer);
    procedure Set_FoundedDate(Value: UnicodeString);
    procedure Set_ArtistAgeLimit(Value: Integer);
    procedure Set_DemoQualityMinimum(Value: Integer);
    procedure Set_LabelURL(Value: UnicodeString);
    procedure Set_ReleaseVinylsDigitally(Value: Boolean);
    procedure Set_DigitalReleaseSublabel(Value: UnicodeString);
    procedure Set_DigitalReleaseStartDate(Value: UnicodeString);
    procedure Set_SwitchToDigitalReleases(Value: UnicodeString);
    procedure Set_LabelDigitalSwitchMSGTitle(Value: UnicodeString);
    procedure Set_LabelDigitalSwitchMSGText(Value: UnicodeString);
    procedure Set_UseSingleReleaseCode(Value: Boolean);
    procedure Set_LabelDefunctTerminateRemaining(Value: Boolean);
    procedure Set_LabelLaunchMessage(Value: UnicodeString);
    procedure Set_LabelRelaunchDate(Value: UnicodeString);
    procedure Set_LabelRelaunchMessage(Value: UnicodeString);
    procedure Set_LabelDefunctAction(Value: UnicodeString);
    procedure Set_LabelDefunctSublabelSelection(Value: UnicodeString);
    procedure Set_LabelDefunctMoveTarget(Value: UnicodeString);
    procedure Set_ReleaseNumberStart(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLabelManagersType }

  TXMLLabelManagersType = class(TXMLNodeCollection, IXMLLabelManagersType)
  protected
    { IXMLLabelManagersType }
    function Get_Person(Index: Integer): UnicodeString;
    function Add(const Person: UnicodeString): IXMLNode;
    function Insert(const Index: Integer; const Person: UnicodeString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleasecodesType }

  TXMLReleasecodesType = class(TXMLNode, IXMLReleasecodesType)
  protected
    { IXMLReleasecodesType }
    function Get_Vinyl: UnicodeString;
    function Get_CD: UnicodeString;
    function Get_Digital: UnicodeString;
    procedure Set_Vinyl(Value: UnicodeString);
    procedure Set_CD(Value: UnicodeString);
    procedure Set_Digital(Value: UnicodeString);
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
    function Get_Artist: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_UseAlias: Boolean;
    function Get_IsVA: Boolean;
    function Get_ReleaseAlias: UnicodeString;
    function Get_RecordLabel: UnicodeString;
    function Get_Triggered: Boolean;
    function Get_ReleaseTriggerDate: UnicodeString;
    function Get_ReleaseFormat: UnicodeString;
    function Get_ReleaseGenre: UnicodeString;
    function Get_ReleaseNotes: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ReleaseParentUID: UnicodeString;
    function Get_NumPressings: Integer;
    function Get_PressingLimit: Integer;
    function Get_CoverFront: UnicodeString;
    function Get_CoverBack: UnicodeString;
    function Get_IsTrueVA: Boolean;
    function Get_CDrFlag: Boolean;
    function Get_TracksContainer: IXMLTracksContainerType;
    function Get_ReleaseArtists: IXMLReleaseArtistsType;
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_IsVA(Value: Boolean);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_Triggered(Value: Boolean);
    procedure Set_ReleaseTriggerDate(Value: UnicodeString);
    procedure Set_ReleaseFormat(Value: UnicodeString);
    procedure Set_ReleaseGenre(Value: UnicodeString);
    procedure Set_ReleaseNotes(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ReleaseParentUID(Value: UnicodeString);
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

{ TXMLReleaseSettingsType }

  TXMLReleaseSettingsType = class(TXMLNode, IXMLReleaseSettingsType)
  protected
    { IXMLReleaseSettingsType }
    function Get_Cd: Boolean;
    function Get_Vinyl: Boolean;
    function Get_Digital: Boolean;
    procedure Set_Cd(Value: Boolean);
    procedure Set_Vinyl(Value: Boolean);
    procedure Set_Digital(Value: Boolean);
  end;

{ TXMLLabelStaffType }

  TXMLLabelStaffType = class(TXMLNodeCollection, IXMLLabelStaffType)
  protected
    { IXMLLabelStaffType }
    function Get_StaffMember(Index: Integer): IXMLStaffMemberType;
    function Add: IXMLStaffMemberType;
    function Insert(const Index: Integer): IXMLStaffMemberType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLStaffMemberType }

  TXMLStaffMemberType = class(TXMLNode, IXMLStaffMemberType)
  protected
    { IXMLStaffMemberType }
    function Get_Job: UnicodeString;
    function Get_Email: UnicodeString;
    procedure Set_Job(Value: UnicodeString);
    procedure Set_Email(Value: UnicodeString);
  end;

{ TXMLWebsiteDataType }

  TXMLWebsiteDataType = class(TXMLNode, IXMLWebsiteDataType)
  protected
    { IXMLWebsiteDataType }
    function Get_NewsPosts: IXMLNewsPostsType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNewsPostsType }

  TXMLNewsPostsType = class(TXMLNodeCollection, IXMLNewsPostsType)
  protected
    { IXMLNewsPostsType }
    function Get_WebPost(Index: Integer): IXMLWebPostType;
    function Add: IXMLWebPostType;
    function Insert(const Index: Integer): IXMLWebPostType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLWebPostType }

  TXMLWebPostType = class(TXMLNode, IXMLWebPostType)
  protected
    { IXMLWebPostType }
    function Get_PostDate: UnicodeString;
    function Get_Title: UnicodeString;
    function Get_PostedBy: UnicodeString;
    function Get_Text: UnicodeString;
    procedure Set_PostDate(Value: UnicodeString);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_PostedBy(Value: UnicodeString);
    procedure Set_Text(Value: UnicodeString);
  end;

{ TXMLSignedArtistsType }

  TXMLSignedArtistsType = class(TXMLNodeCollection, IXMLSignedArtistsType)
  protected
    { IXMLSignedArtistsType }
    function Get_Contract(Index: Integer): IXMLContractType;
    function Add: IXMLContractType;
    function Insert(const Index: Integer): IXMLContractType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLContractType }

  TXMLContractType = class(TXMLNode, IXMLContractType)
  protected
    { IXMLContractType }
    function Get_Sign_status_artist: UnicodeString;
    function Get_Sign_status_label: UnicodeString;
    function Get_Releaseroyalty_artist: Extended;
    function Get_Releaseroyalty_label: Extended;
    function Get_Advanceminimum: Integer;
    function Get_Advancemaximum: Integer;
    function Get_Livecut_artist: Extended;
    function Get_Livecut_label: Extended;
    function Get_Signed_since: UnicodeString;
    function Get_Contract_expire: UnicodeString;
    function Get_Release_singles: Integer;
    function Get_Release_albums: Integer;
    procedure Set_Sign_status_artist(Value: UnicodeString);
    procedure Set_Sign_status_label(Value: UnicodeString);
    procedure Set_Releaseroyalty_artist(Value: Extended);
    procedure Set_Releaseroyalty_label(Value: Extended);
    procedure Set_Advanceminimum(Value: Integer);
    procedure Set_Advancemaximum(Value: Integer);
    procedure Set_Livecut_artist(Value: Extended);
    procedure Set_Livecut_label(Value: Extended);
    procedure Set_Signed_since(Value: UnicodeString);
    procedure Set_Contract_expire(Value: UnicodeString);
    procedure Set_Release_singles(Value: Integer);
    procedure Set_Release_albums(Value: Integer);
  end;

{ Global Functions }

function GetPredefRecordLabels(Doc: IXMLDocument): IXMLPredefRecordLabelsType;
function LoadPredefRecordLabels(const FileName: string): IXMLPredefRecordLabelsType;
function NewPredefRecordLabels: IXMLPredefRecordLabelsType;

const
  TargetNamespace = '';

implementation

uses Xml.xmlutil;

{ Global Functions }

function GetPredefRecordLabels(Doc: IXMLDocument): IXMLPredefRecordLabelsType;
begin
  Result := Doc.GetDocBinding('PredefRecordLabels', TXMLPredefRecordLabelsType, TargetNamespace) as IXMLPredefRecordLabelsType;
end;

function LoadPredefRecordLabels(const FileName: string): IXMLPredefRecordLabelsType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('PredefRecordLabels', TXMLPredefRecordLabelsType, TargetNamespace) as IXMLPredefRecordLabelsType;
end;

function NewPredefRecordLabels: IXMLPredefRecordLabelsType;
begin
  Result := NewXMLDocument.GetDocBinding('PredefRecordLabels', TXMLPredefRecordLabelsType, TargetNamespace) as IXMLPredefRecordLabelsType;
end;

{ TXMLPredefRecordLabelsType }

procedure TXMLPredefRecordLabelsType.AfterConstruction;
begin
  RegisterChildNode('RecordLabel', TXMLRecordLabelType);
  ItemTag := 'RecordLabel';
  ItemInterface := IXMLRecordLabelType;
  inherited;
end;

function TXMLPredefRecordLabelsType.Get_RecordLabel(Index: Integer): IXMLRecordLabelType;
begin
  Result := List[Index] as IXMLRecordLabelType;
end;

function TXMLPredefRecordLabelsType.Add: IXMLRecordLabelType;
begin
  Result := AddItem(-1) as IXMLRecordLabelType;
end;

function TXMLPredefRecordLabelsType.Insert(const Index: Integer): IXMLRecordLabelType;
begin
  Result := AddItem(Index) as IXMLRecordLabelType;
end;

{ TXMLRecordLabelType }

procedure TXMLRecordLabelType.AfterConstruction;
begin
  RegisterChildNode('LabelManagers', TXMLLabelManagersType);
  RegisterChildNode('Releasecodes', TXMLReleasecodesType);
  RegisterChildNode('PredefDiscoGraphy', TXMLPredefDiscoGraphyType);
  RegisterChildNode('ReleaseSettings', TXMLReleaseSettingsType);
  RegisterChildNode('LabelStaff', TXMLLabelStaffType);
  RegisterChildNode('WebsiteData', TXMLWebsiteDataType);
  RegisterChildNode('SignedArtists', TXMLSignedArtistsType);
  inherited;
end;

function TXMLRecordLabelType.Get_Name: UnicodeString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLRecordLabelType.Set_Name(Value: UnicodeString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_FoundedYear: Integer;
begin
  Result := ChildNodes['FoundedYear'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_FoundedYear(Value: Integer);
begin
  ChildNodes['FoundedYear'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelManagers: IXMLLabelManagersType;
begin
  Result := ChildNodes['LabelManagers'] as IXMLLabelManagersType;
end;

function TXMLRecordLabelType.Get_Releasecodes: IXMLReleasecodesType;
begin
  Result := ChildNodes['Releasecodes'] as IXMLReleasecodesType;
end;

function TXMLRecordLabelType.Get_Contact: UnicodeString;
begin
  Result := ChildNodes['Contact'].Text;
end;

procedure TXMLRecordLabelType.Set_Contact(Value: UnicodeString);
begin
  ChildNodes['Contact'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ParentLabel: UnicodeString;
begin
  Result := ChildNodes['ParentLabel'].Text;
end;

procedure TXMLRecordLabelType.Set_ParentLabel(Value: UnicodeString);
begin
  ChildNodes['ParentLabel'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_PredefDiscoGraphy: IXMLPredefDiscoGraphyType;
begin
  Result := ChildNodes['PredefDiscoGraphy'] as IXMLPredefDiscoGraphyType;
end;

function TXMLRecordLabelType.Get_ReleaseSettings: IXMLReleaseSettingsType;
begin
  Result := ChildNodes['ReleaseSettings'] as IXMLReleaseSettingsType;
end;

function TXMLRecordLabelType.Get_LabelStaff: IXMLLabelStaffType;
begin
  Result := ChildNodes['LabelStaff'] as IXMLLabelStaffType;
end;

function TXMLRecordLabelType.Get_WebsiteData: IXMLWebsiteDataType;
begin
  Result := ChildNodes['WebsiteData'] as IXMLWebsiteDataType;
end;

function TXMLRecordLabelType.Get_LabelActive: Boolean;
begin
  Result := ChildNodes['LabelActive'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_LabelActive(Value: Boolean);
begin
  ChildNodes['LabelActive'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_GenerateAIHypeText: Boolean;
begin
  Result := ChildNodes['GenerateAIHypeText'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_GenerateAIHypeText(Value: Boolean);
begin
  ChildNodes['GenerateAIHypeText'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctDate: UnicodeString;
begin
  Result := ChildNodes['LabelDefunctDate'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctDate(Value: UnicodeString);
begin
  ChildNodes['LabelDefunctDate'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctAnnouncement: UnicodeString;
begin
  Result := ChildNodes['LabelDefunctAnnouncement'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctAnnouncement(Value: UnicodeString);
begin
  ChildNodes['LabelDefunctAnnouncement'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDescription: UnicodeString;
begin
  Result := ChildNodes['LabelDescription'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDescription(Value: UnicodeString);
begin
  ChildNodes['LabelDescription'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_SubLabels: UnicodeString;
begin
  Result := ChildNodes['SubLabels'].Text;
end;

procedure TXMLRecordLabelType.Set_SubLabels(Value: UnicodeString);
begin
  ChildNodes['SubLabels'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_Staffsize: Integer;
begin
  Result := ChildNodes['Staffsize'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_Staffsize(Value: Integer);
begin
  ChildNodes['Staffsize'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LogoImage: UnicodeString;
begin
  Result := ChildNodes['LogoImage'].Text;
end;

procedure TXMLRecordLabelType.Set_LogoImage(Value: UnicodeString);
begin
  ChildNodes['LogoImage'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ReleasesMainGenre: UnicodeString;
begin
  Result := ChildNodes['ReleasesMainGenre'].Text;
end;

procedure TXMLRecordLabelType.Set_ReleasesMainGenre(Value: UnicodeString);
begin
  ChildNodes['ReleasesMainGenre'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ReleasesFixSubGenre: Boolean;
begin
  Result := ChildNodes['ReleasesFixSubGenre'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_ReleasesFixSubGenre(Value: Boolean);
begin
  ChildNodes['ReleasesFixSubGenre'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ReleasesSubGenre: UnicodeString;
begin
  Result := ChildNodes['ReleasesSubGenre'].Text;
end;

procedure TXMLRecordLabelType.Set_ReleasesSubGenre(Value: UnicodeString);
begin
  ChildNodes['ReleasesSubGenre'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_SignedArtists: IXMLSignedArtistsType;
begin
  Result := ChildNodes['SignedArtists'] as IXMLSignedArtistsType;
end;

function TXMLRecordLabelType.Get_Cash: Integer;
begin
  Result := ChildNodes['Cash'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_Cash(Value: Integer);
begin
  ChildNodes['Cash'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_FoundedDate: UnicodeString;
begin
  Result := ChildNodes['FoundedDate'].Text;
end;

procedure TXMLRecordLabelType.Set_FoundedDate(Value: UnicodeString);
begin
  ChildNodes['FoundedDate'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ArtistAgeLimit: Integer;
begin
  Result := ChildNodes['ArtistAgeLimit'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_ArtistAgeLimit(Value: Integer);
begin
  ChildNodes['ArtistAgeLimit'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_DemoQualityMinimum: Integer;
begin
  Result := ChildNodes['DemoQualityMinimum'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_DemoQualityMinimum(Value: Integer);
begin
  ChildNodes['DemoQualityMinimum'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelURL: UnicodeString;
begin
  Result := ChildNodes['LabelURL'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelURL(Value: UnicodeString);
begin
  ChildNodes['LabelURL'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ReleaseVinylsDigitally: Boolean;
begin
  Result := ChildNodes['ReleaseVinylsDigitally'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_ReleaseVinylsDigitally(Value: Boolean);
begin
  ChildNodes['ReleaseVinylsDigitally'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_DigitalReleaseSublabel: UnicodeString;
begin
  Result := ChildNodes['DigitalReleaseSublabel'].Text;
end;

procedure TXMLRecordLabelType.Set_DigitalReleaseSublabel(Value: UnicodeString);
begin
  ChildNodes['DigitalReleaseSublabel'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_DigitalReleaseStartDate: UnicodeString;
begin
  Result := ChildNodes['DigitalReleaseStartDate'].Text;
end;

procedure TXMLRecordLabelType.Set_DigitalReleaseStartDate(Value: UnicodeString);
begin
  ChildNodes['DigitalReleaseStartDate'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_SwitchToDigitalReleases: UnicodeString;
begin
  Result := ChildNodes['SwitchToDigitalReleases'].Text;
end;

procedure TXMLRecordLabelType.Set_SwitchToDigitalReleases(Value: UnicodeString);
begin
  ChildNodes['SwitchToDigitalReleases'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDigitalSwitchMSGTitle: UnicodeString;
begin
  Result := ChildNodes['LabelDigitalSwitchMSGTitle'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDigitalSwitchMSGTitle(Value: UnicodeString);
begin
  ChildNodes['LabelDigitalSwitchMSGTitle'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDigitalSwitchMSGText: UnicodeString;
begin
  Result := ChildNodes['LabelDigitalSwitchMSGText'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDigitalSwitchMSGText(Value: UnicodeString);
begin
  ChildNodes['LabelDigitalSwitchMSGText'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_UseSingleReleaseCode: Boolean;
begin
  Result := ChildNodes['UseSingleReleaseCode'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_UseSingleReleaseCode(Value: Boolean);
begin
  ChildNodes['UseSingleReleaseCode'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctTerminateRemaining: Boolean;
begin
  Result := ChildNodes['LabelDefunctTerminateRemaining'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctTerminateRemaining(Value: Boolean);
begin
  ChildNodes['LabelDefunctTerminateRemaining'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelLaunchMessage: UnicodeString;
begin
  Result := ChildNodes['LabelLaunchMessage'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelLaunchMessage(Value: UnicodeString);
begin
  ChildNodes['LabelLaunchMessage'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelRelaunchDate: UnicodeString;
begin
  Result := ChildNodes['LabelRelaunchDate'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelRelaunchDate(Value: UnicodeString);
begin
  ChildNodes['LabelRelaunchDate'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelRelaunchMessage: UnicodeString;
begin
  Result := ChildNodes['LabelRelaunchMessage'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelRelaunchMessage(Value: UnicodeString);
begin
  ChildNodes['LabelRelaunchMessage'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctAction: UnicodeString;
begin
  Result := ChildNodes['LabelDefunctAction'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctAction(Value: UnicodeString);
begin
  ChildNodes['LabelDefunctAction'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctSublabelSelection: UnicodeString;
begin
  Result := ChildNodes['LabelDefunctSublabelSelection'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctSublabelSelection(Value: UnicodeString);
begin
  ChildNodes['LabelDefunctSublabelSelection'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_LabelDefunctMoveTarget: UnicodeString;
begin
  Result := ChildNodes['LabelDefunctMoveTarget'].Text;
end;

procedure TXMLRecordLabelType.Set_LabelDefunctMoveTarget(Value: UnicodeString);
begin
  ChildNodes['LabelDefunctMoveTarget'].NodeValue := Value;
end;

function TXMLRecordLabelType.Get_ReleaseNumberStart: Integer;
begin
  Result := ChildNodes['ReleaseNumberStart'].NodeValue;
end;

procedure TXMLRecordLabelType.Set_ReleaseNumberStart(Value: Integer);
begin
  ChildNodes['ReleaseNumberStart'].NodeValue := Value;
end;

{ TXMLLabelManagersType }

procedure TXMLLabelManagersType.AfterConstruction;
begin
  ItemTag := 'Person';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLLabelManagersType.Get_Person(Index: Integer): UnicodeString;
begin
  Result := List[Index].Text;
end;

function TXMLLabelManagersType.Add(const Person: UnicodeString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Person;
end;

function TXMLLabelManagersType.Insert(const Index: Integer; const Person: UnicodeString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Person;
end;

{ TXMLReleasecodesType }

function TXMLReleasecodesType.Get_Vinyl: UnicodeString;
begin
  Result := ChildNodes['Vinyl'].Text;
end;

procedure TXMLReleasecodesType.Set_Vinyl(Value: UnicodeString);
begin
  ChildNodes['Vinyl'].NodeValue := Value;
end;

function TXMLReleasecodesType.Get_CD: UnicodeString;
begin
  Result := ChildNodes['CD'].Text;
end;

procedure TXMLReleasecodesType.Set_CD(Value: UnicodeString);
begin
  ChildNodes['CD'].NodeValue := Value;
end;

function TXMLReleasecodesType.Get_Digital: UnicodeString;
begin
  Result := ChildNodes['Digital'].Text;
end;

procedure TXMLReleasecodesType.Set_Digital(Value: UnicodeString);
begin
  ChildNodes['Digital'].NodeValue := Value;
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

function TXMLGeneratedReleaseType.Get_Artist: UnicodeString;
begin
  Result := ChildNodes['Artist'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_Artist(Value: UnicodeString);
begin
  ChildNodes['Artist'].NodeValue := Value;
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

function TXMLGeneratedReleaseType.Get_Triggered: Boolean;
begin
  Result := ChildNodes['Triggered'].NodeValue;
end;

procedure TXMLGeneratedReleaseType.Set_Triggered(Value: Boolean);
begin
  ChildNodes['Triggered'].NodeValue := Value;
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

function TXMLGeneratedReleaseType.Get_ReleaseNotes: UnicodeString;
begin
  Result := ChildNodes['ReleaseNotes'].Text;
end;

procedure TXMLGeneratedReleaseType.Set_ReleaseNotes(Value: UnicodeString);
begin
  ChildNodes['ReleaseNotes'].NodeValue := Value;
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

{ TXMLReleaseSettingsType }

function TXMLReleaseSettingsType.Get_Cd: Boolean;
begin
  Result := AttributeNodes['cd'].NodeValue;
end;

procedure TXMLReleaseSettingsType.Set_Cd(Value: Boolean);
begin
  SetAttribute('cd', Value);
end;

function TXMLReleaseSettingsType.Get_Vinyl: Boolean;
begin
  Result := AttributeNodes['vinyl'].NodeValue;
end;

procedure TXMLReleaseSettingsType.Set_Vinyl(Value: Boolean);
begin
  SetAttribute('vinyl', Value);
end;

function TXMLReleaseSettingsType.Get_Digital: Boolean;
begin
  Result := AttributeNodes['digital'].NodeValue;
end;

procedure TXMLReleaseSettingsType.Set_Digital(Value: Boolean);
begin
  SetAttribute('digital', Value);
end;

{ TXMLLabelStaffType }

procedure TXMLLabelStaffType.AfterConstruction;
begin
  RegisterChildNode('StaffMember', TXMLStaffMemberType);
  ItemTag := 'StaffMember';
  ItemInterface := IXMLStaffMemberType;
  inherited;
end;

function TXMLLabelStaffType.Get_StaffMember(Index: Integer): IXMLStaffMemberType;
begin
  Result := List[Index] as IXMLStaffMemberType;
end;

function TXMLLabelStaffType.Add: IXMLStaffMemberType;
begin
  Result := AddItem(-1) as IXMLStaffMemberType;
end;

function TXMLLabelStaffType.Insert(const Index: Integer): IXMLStaffMemberType;
begin
  Result := AddItem(Index) as IXMLStaffMemberType;
end;

{ TXMLStaffMemberType }

function TXMLStaffMemberType.Get_Job: UnicodeString;
begin
  Result := AttributeNodes['job'].Text;
end;

procedure TXMLStaffMemberType.Set_Job(Value: UnicodeString);
begin
  SetAttribute('job', Value);
end;

function TXMLStaffMemberType.Get_Email: UnicodeString;
begin
  Result := AttributeNodes['email'].Text;
end;

procedure TXMLStaffMemberType.Set_Email(Value: UnicodeString);
begin
  SetAttribute('email', Value);
end;

{ TXMLWebsiteDataType }

procedure TXMLWebsiteDataType.AfterConstruction;
begin
  RegisterChildNode('NewsPosts', TXMLNewsPostsType);
  inherited;
end;

function TXMLWebsiteDataType.Get_NewsPosts: IXMLNewsPostsType;
begin
  Result := ChildNodes['NewsPosts'] as IXMLNewsPostsType;
end;

{ TXMLNewsPostsType }

procedure TXMLNewsPostsType.AfterConstruction;
begin
  RegisterChildNode('WebPost', TXMLWebPostType);
  ItemTag := 'WebPost';
  ItemInterface := IXMLWebPostType;
  inherited;
end;

function TXMLNewsPostsType.Get_WebPost(Index: Integer): IXMLWebPostType;
begin
  Result := List[Index] as IXMLWebPostType;
end;

function TXMLNewsPostsType.Add: IXMLWebPostType;
begin
  Result := AddItem(-1) as IXMLWebPostType;
end;

function TXMLNewsPostsType.Insert(const Index: Integer): IXMLWebPostType;
begin
  Result := AddItem(Index) as IXMLWebPostType;
end;

{ TXMLWebPostType }

function TXMLWebPostType.Get_PostDate: UnicodeString;
begin
  Result := ChildNodes['PostDate'].Text;
end;

procedure TXMLWebPostType.Set_PostDate(Value: UnicodeString);
begin
  ChildNodes['PostDate'].NodeValue := Value;
end;

function TXMLWebPostType.Get_Title: UnicodeString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLWebPostType.Set_Title(Value: UnicodeString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLWebPostType.Get_PostedBy: UnicodeString;
begin
  Result := ChildNodes['PostedBy'].Text;
end;

procedure TXMLWebPostType.Set_PostedBy(Value: UnicodeString);
begin
  ChildNodes['PostedBy'].NodeValue := Value;
end;

function TXMLWebPostType.Get_Text: UnicodeString;
begin
  Result := ChildNodes['Text'].Text;
end;

procedure TXMLWebPostType.Set_Text(Value: UnicodeString);
begin
  ChildNodes['Text'].NodeValue := Value;
end;

{ TXMLSignedArtistsType }

procedure TXMLSignedArtistsType.AfterConstruction;
begin
  RegisterChildNode('Contract', TXMLContractType);
  ItemTag := 'Contract';
  ItemInterface := IXMLContractType;
  inherited;
end;

function TXMLSignedArtistsType.Get_Contract(Index: Integer): IXMLContractType;
begin
  Result := List[Index] as IXMLContractType;
end;

function TXMLSignedArtistsType.Add: IXMLContractType;
begin
  Result := AddItem(-1) as IXMLContractType;
end;

function TXMLSignedArtistsType.Insert(const Index: Integer): IXMLContractType;
begin
  Result := AddItem(Index) as IXMLContractType;
end;

{ TXMLContractType }

function TXMLContractType.Get_Sign_status_artist: UnicodeString;
begin
  Result := AttributeNodes['sign_status_artist'].Text;
end;

procedure TXMLContractType.Set_Sign_status_artist(Value: UnicodeString);
begin
  SetAttribute('sign_status_artist', Value);
end;

function TXMLContractType.Get_Sign_status_label: UnicodeString;
begin
  Result := AttributeNodes['sign_status_label'].Text;
end;

procedure TXMLContractType.Set_Sign_status_label(Value: UnicodeString);
begin
  SetAttribute('sign_status_label', Value);
end;

function TXMLContractType.Get_Releaseroyalty_artist: Extended;
var value: string;
begin
value := AttributeNodes['livecut_artist'].Text;
if pos(',',value)<>0 then
begin
  value := stringreplace(value,',','.',[rfReplaceAll]);
end;

   Result := XmlStrToFloatExt(value);
end;

procedure TXMLContractType.Set_Releaseroyalty_artist(Value: Extended);
begin
  SetAttribute('releaseroyalty_artist', Value);
end;

function TXMLContractType.Get_Releaseroyalty_label: Extended;
var value: string;
begin
value := AttributeNodes['livecut_artist'].Text;
if pos(',',value)<>0 then
begin
  value := stringreplace(value,',','.',[rfReplaceAll]);
end;

   Result := XmlStrToFloatExt(value);
end;

procedure TXMLContractType.Set_Releaseroyalty_label(Value: Extended);
begin
  SetAttribute('releaseroyalty_label', Value);
end;

function TXMLContractType.Get_Advanceminimum: Integer;
begin
  Result := AttributeNodes['advanceminimum'].NodeValue;
end;

procedure TXMLContractType.Set_Advanceminimum(Value: Integer);
begin
  SetAttribute('advanceminimum', Value);
end;

function TXMLContractType.Get_Advancemaximum: Integer;
begin
  Result := AttributeNodes['advancemaximum'].NodeValue;
end;

procedure TXMLContractType.Set_Advancemaximum(Value: Integer);
begin
  SetAttribute('advancemaximum', Value);
end;

function TXMLContractType.Get_Livecut_artist: Extended;
var value: string;
begin
value := AttributeNodes['livecut_artist'].Text;
if pos(',',value)<>0 then
begin
  value := stringreplace(value,',','.',[rfReplaceAll]);
end;
  Result := XmlStrToFloatExt(value);
end;

procedure TXMLContractType.Set_Livecut_artist(Value: Extended);
begin
  SetAttribute('livecut_artist', Value);
end;

function TXMLContractType.Get_Livecut_label: Extended;
var value: string;
begin
value := AttributeNodes['livecut_artist'].Text;
if pos(',',value)<>0 then
begin
  value := stringreplace(value,',','.',[rfReplaceAll]);
end;

  Result := XmlStrToFloatExt(value);
end;

procedure TXMLContractType.Set_Livecut_label(Value: Extended);
begin
  SetAttribute('livecut_label', Value);
end;

function TXMLContractType.Get_Signed_since: UnicodeString;
begin
  Result := AttributeNodes['signed_since'].Text;
end;

procedure TXMLContractType.Set_Signed_since(Value: UnicodeString);
begin
  SetAttribute('signed_since', Value);
end;

function TXMLContractType.Get_Contract_expire: UnicodeString;
begin
  Result := AttributeNodes['contract_expire'].Text;
end;

procedure TXMLContractType.Set_Contract_expire(Value: UnicodeString);
begin
  SetAttribute('contract_expire', Value);
end;

function TXMLContractType.Get_Release_singles: Integer;
begin
  Result := AttributeNodes['release_singles'].NodeValue;
end;

procedure TXMLContractType.Set_Release_singles(Value: Integer);
begin
  SetAttribute('release_singles', Value);
end;

function TXMLContractType.Get_Release_albums: Integer;
begin
  Result := AttributeNodes['release_albums'].NodeValue;
end;

procedure TXMLContractType.Set_Release_albums(Value: Integer);
begin
  SetAttribute('release_albums', Value);
end;

end.