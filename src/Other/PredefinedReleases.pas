
{************************************************************************************************}
{                                                                                                }
{                                        XML Data Binding                                        }
{                                                                                                }
{         Generated on: 25.4.2023 19.04.11                                                       }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\PredefinedReleases.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\PredefinedReleases.xdb   }
{                                                                                                }
{************************************************************************************************}

unit PredefinedReleases;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLReleaseDBType = interface;
  IXMLReleaseType = interface;
  IXMLFinanceDataType = interface;
  IXMLSalesType = interface;
  IXMLCountryDataType = interface;
  IXMLTracklistType = interface;
  IXMLDiscType = interface;
  IXMLTrackType = interface;
  IXMLReleaseCreditsType = interface;
  IXMLReleaseCoProducerType = interface;
  IXMLReviewsType = interface;
  IXMLReviewType = interface;

{ IXMLReleaseDBType }

  IXMLReleaseDBType = interface(IXMLNodeCollection)
    ['{ADCCC751-C998-4698-86FF-A8A7097ACA80}']
    { Property Accessors }
    function Get_Release(Index: Integer): IXMLReleaseType;
    { Methods & Properties }
    function Add: IXMLReleaseType;
    function Insert(const Index: Integer): IXMLReleaseType;
    property Release[Index: Integer]: IXMLReleaseType read Get_Release; default;
  end;

{ IXMLReleaseType }

  IXMLReleaseType = interface(IXMLNode)
    ['{A39475D8-B511-46F8-A566-390301A387B8}']
    { Property Accessors }
    function Get_VariousArtists: Boolean;
    function Get_Artist: UnicodeString;
    function Get_CompilationVolume: Integer;
    function Get_ReleaseNumber: Integer;
    function Get_RetailPrice: Extended;
    function Get_UseSubLabel: Boolean;
    function Get_UseAlias: Boolean;
    function Get_Title: UnicodeString;
    function Get_CDrFlag: Boolean;
    function Get_RecordLabel: UnicodeString;
    function Get_VenueData: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ParentUID: UnicodeString;
    function Get_DigitalUID: UnicodeString;
    function Get_Format: UnicodeString;
    function Get_FormatSubtype: UnicodeString;
    function Get_CopiesMade: Integer;
    function Get_CopiesAvailable: Integer;
    function Get_NumberOfPressings: Integer;
    function Get_PressingsDone: Integer;
    function Get_ManufactureAmountOverride: Integer;
    function Get_SongStartIndex: Integer;
    function Get_SongEndIndex: Integer;
    function Get_ReleaseDate: UnicodeString;
    function Get_Genre: UnicodeString;
    function Get_DemoStatus: UnicodeString;
    function Get_DemoTarget: UnicodeString;
    function Get_IsDemo: Boolean;
    function Get_CompilationSeries: UnicodeString;
    function Get_ReleaseStatus: UnicodeString;
    function Get_CopiesSold: Integer;
    function Get_FinanceData: IXMLFinanceDataType;
    function Get_Tracklist: IXMLTracklistType;
    function Get_ReleaseAlias: UnicodeString;
    function Get_LabelHypeText: UnicodeString;
    function Get_SubLabelName: UnicodeString;
    function Get_ReleaseCredits: IXMLReleaseCreditsType;
    function Get_JointAlias: Boolean;
    function Get_UseOnlyJointAlias: Boolean;
    function Get_JointAliasName: UnicodeString;
    function Get_CoverImageFront: UnicodeString;
    function Get_CoverImageBack: UnicodeString;
    procedure Set_VariousArtists(Value: Boolean);
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_CompilationVolume(Value: Integer);
    procedure Set_ReleaseNumber(Value: Integer);
    procedure Set_RetailPrice(Value: Extended);
    procedure Set_UseSubLabel(Value: Boolean);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_CDrFlag(Value: Boolean);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_VenueData(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ParentUID(Value: UnicodeString);
    procedure Set_DigitalUID(Value: UnicodeString);
    procedure Set_Format(Value: UnicodeString);
    procedure Set_FormatSubtype(Value: UnicodeString);
    procedure Set_CopiesMade(Value: Integer);
    procedure Set_CopiesAvailable(Value: Integer);
    procedure Set_NumberOfPressings(Value: Integer);
    procedure Set_PressingsDone(Value: Integer);
    procedure Set_ManufactureAmountOverride(Value: Integer);
    procedure Set_SongStartIndex(Value: Integer);
    procedure Set_SongEndIndex(Value: Integer);
    procedure Set_ReleaseDate(Value: UnicodeString);
    procedure Set_Genre(Value: UnicodeString);
    procedure Set_DemoStatus(Value: UnicodeString);
    procedure Set_DemoTarget(Value: UnicodeString);
    procedure Set_IsDemo(Value: Boolean);
    procedure Set_CompilationSeries(Value: UnicodeString);
    procedure Set_ReleaseStatus(Value: UnicodeString);
    procedure Set_CopiesSold(Value: Integer);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_LabelHypeText(Value: UnicodeString);
    procedure Set_SubLabelName(Value: UnicodeString);
    procedure Set_JointAlias(Value: Boolean);
    procedure Set_UseOnlyJointAlias(Value: Boolean);
    procedure Set_JointAliasName(Value: UnicodeString);
    procedure Set_CoverImageFront(Value: UnicodeString);
    procedure Set_CoverImageBack(Value: UnicodeString);
    { Methods & Properties }
    property VariousArtists: Boolean read Get_VariousArtists write Set_VariousArtists;
    property Artist: UnicodeString read Get_Artist write Set_Artist;
    property CompilationVolume: Integer read Get_CompilationVolume write Set_CompilationVolume;
    property ReleaseNumber: Integer read Get_ReleaseNumber write Set_ReleaseNumber;
    property RetailPrice: Extended read Get_RetailPrice write Set_RetailPrice;
    property UseSubLabel: Boolean read Get_UseSubLabel write Set_UseSubLabel;
    property UseAlias: Boolean read Get_UseAlias write Set_UseAlias;
    property Title: UnicodeString read Get_Title write Set_Title;
    property CDrFlag: Boolean read Get_CDrFlag write Set_CDrFlag;
    property RecordLabel: UnicodeString read Get_RecordLabel write Set_RecordLabel;
    property VenueData: UnicodeString read Get_VenueData write Set_VenueData;
    property ReleaseUID: UnicodeString read Get_ReleaseUID write Set_ReleaseUID;
    property ParentUID: UnicodeString read Get_ParentUID write Set_ParentUID;
    property DigitalUID: UnicodeString read Get_DigitalUID write Set_DigitalUID;
    property Format: UnicodeString read Get_Format write Set_Format;
    property FormatSubtype: UnicodeString read Get_FormatSubtype write Set_FormatSubtype;
    property CopiesMade: Integer read Get_CopiesMade write Set_CopiesMade;
    property CopiesAvailable: Integer read Get_CopiesAvailable write Set_CopiesAvailable;
    property NumberOfPressings: Integer read Get_NumberOfPressings write Set_NumberOfPressings;
    property PressingsDone: Integer read Get_PressingsDone write Set_PressingsDone;
    property ManufactureAmountOverride: Integer read Get_ManufactureAmountOverride write Set_ManufactureAmountOverride;
    property SongStartIndex: Integer read Get_SongStartIndex write Set_SongStartIndex;
    property SongEndIndex: Integer read Get_SongEndIndex write Set_SongEndIndex;
    property ReleaseDate: UnicodeString read Get_ReleaseDate write Set_ReleaseDate;
    property Genre: UnicodeString read Get_Genre write Set_Genre;
    property DemoStatus: UnicodeString read Get_DemoStatus write Set_DemoStatus;
    property DemoTarget: UnicodeString read Get_DemoTarget write Set_DemoTarget;
    property IsDemo: Boolean read Get_IsDemo write Set_IsDemo;
    property CompilationSeries: UnicodeString read Get_CompilationSeries write Set_CompilationSeries;
    property ReleaseStatus: UnicodeString read Get_ReleaseStatus write Set_ReleaseStatus;
    property CopiesSold: Integer read Get_CopiesSold write Set_CopiesSold;
    property FinanceData: IXMLFinanceDataType read Get_FinanceData;
    property Tracklist: IXMLTracklistType read Get_Tracklist;
    property ReleaseAlias: UnicodeString read Get_ReleaseAlias write Set_ReleaseAlias;
    property LabelHypeText: UnicodeString read Get_LabelHypeText write Set_LabelHypeText;
    property SubLabelName: UnicodeString read Get_SubLabelName write Set_SubLabelName;
    property ReleaseCredits: IXMLReleaseCreditsType read Get_ReleaseCredits;
    property JointAlias: Boolean read Get_JointAlias write Set_JointAlias;
    property UseOnlyJointAlias: Boolean read Get_UseOnlyJointAlias write Set_UseOnlyJointAlias;
    property JointAliasName: UnicodeString read Get_JointAliasName write Set_JointAliasName;
    property CoverImageFront: UnicodeString read Get_CoverImageFront write Set_CoverImageFront;
    property CoverImageBack: UnicodeString read Get_CoverImageBack write Set_CoverImageBack;
  end;

{ IXMLFinanceDataType }

  IXMLFinanceDataType = interface(IXMLNodeCollection)
    ['{1370BCF9-0EBC-4109-93A9-1A620F25A536}']
    { Property Accessors }
    function Get_Sales(Index: Integer): IXMLSalesType;
    { Methods & Properties }
    function Add: IXMLSalesType;
    function Insert(const Index: Integer): IXMLSalesType;
    property Sales[Index: Integer]: IXMLSalesType read Get_Sales; default;
  end;

{ IXMLSalesType }

  IXMLSalesType = interface(IXMLNodeCollection)
    ['{C18A46C0-72D1-4227-B9B6-045C02A3FDD0}']
    { Property Accessors }
    function Get_Date: UnicodeString;
    function Get_CountryData(Index: Integer): IXMLCountryDataType;
    procedure Set_Date(Value: UnicodeString);
    { Methods & Properties }
    function Add: IXMLCountryDataType;
    function Insert(const Index: Integer): IXMLCountryDataType;
    property Date: UnicodeString read Get_Date write Set_Date;
    property CountryData[Index: Integer]: IXMLCountryDataType read Get_CountryData; default;
  end;

{ IXMLCountryDataType }

  IXMLCountryDataType = interface(IXMLNode)
    ['{1559536B-871A-4FB4-9CC3-CC32C5D62921}']
    { Property Accessors }
    function Get_Name: UnicodeString;
    function Get_Amount: Integer;
    function Get_Units: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_Amount(Value: Integer);
    procedure Set_Units(Value: Integer);
    { Methods & Properties }
    property Name: UnicodeString read Get_Name write Set_Name;
    property Amount: Integer read Get_Amount write Set_Amount;
    property Units: Integer read Get_Units write Set_Units;
  end;

{ IXMLTracklistType }

  IXMLTracklistType = interface(IXMLNodeCollection)
    ['{26D1F5F2-BC15-483A-9159-944C1FB54A39}']
    { Property Accessors }
    function Get_Disc(Index: Integer): IXMLDiscType;
    { Methods & Properties }
    function Add: IXMLDiscType;
    function Insert(const Index: Integer): IXMLDiscType;
    property Disc[Index: Integer]: IXMLDiscType read Get_Disc; default;
  end;

{ IXMLDiscType }

  IXMLDiscType = interface(IXMLNodeCollection)
    ['{859B95FF-B36C-4AAF-9CC2-29B31AEE32E7}']
    { Property Accessors }
    function Get_CDIsMixed: Boolean;
    function Get_Disc_Title: UnicodeString;
    function Get_Track(Index: Integer): IXMLTrackType;
    procedure Set_CDIsMixed(Value: Boolean);
    procedure Set_Disc_Title(Value: UnicodeString);
    { Methods & Properties }
    function Add: IXMLTrackType;
    function Insert(const Index: Integer): IXMLTrackType;
    property CDIsMixed: Boolean read Get_CDIsMixed write Set_CDIsMixed;
    property Disc_Title: UnicodeString read Get_Disc_Title write Set_Disc_Title;
    property Track[Index: Integer]: IXMLTrackType read Get_Track; default;
  end;

{ IXMLTrackType }

  IXMLTrackType = interface(IXMLNode)
    ['{0CEACDBA-1DA4-435E-8FB8-009F7B99A233}']
    { Property Accessors }
    function Get_Dynamictrack: Boolean;
    function Get_ExternalRemixSrcFlag: Boolean;
    function Get_ExternalRemixSrcRelease: UnicodeString;
    function Get_AliasParam: UnicodeString;
    function Get_ExternalRemixSrcTrack: Integer;
    function Get_Order: Integer;
    function Get_SongUID: UnicodeString;
    function Get_Generate: UnicodeString;
    function Get_Genreparam: UnicodeString;
    function Get_Featuring: UnicodeString;
    function Get_Mainartist: UnicodeString;
    function Get_Artistjoin: UnicodeString;
    function Get_Vocalist: UnicodeString;
    function Get_Param: UnicodeString;
    function Get_Versionparam: UnicodeString;
    function Get_Durationoverride: UnicodeString;
    function Get_Sourcetrack: Integer;
    function Get_Sourcedisc: Integer;
    procedure Set_Dynamictrack(Value: Boolean);
    procedure Set_ExternalRemixSrcFlag(Value: Boolean);
    procedure Set_ExternalRemixSrcRelease(Value: UnicodeString);
    procedure Set_AliasParam(Value: UnicodeString);
    procedure Set_ExternalRemixSrcTrack(Value: Integer);
    procedure Set_Order(Value: Integer);
    procedure Set_SongUID(Value: UnicodeString);
    procedure Set_Generate(Value: UnicodeString);
    procedure Set_Genreparam(Value: UnicodeString);
    procedure Set_Featuring(Value: UnicodeString);
    procedure Set_Mainartist(Value: UnicodeString);
    procedure Set_Artistjoin(Value: UnicodeString);
    procedure Set_Vocalist(Value: UnicodeString);
    procedure Set_Param(Value: UnicodeString);
    procedure Set_Versionparam(Value: UnicodeString);
    procedure Set_Durationoverride(Value: UnicodeString);
    procedure Set_Sourcetrack(Value: Integer);
    procedure Set_Sourcedisc(Value: Integer);
    { Methods & Properties }
    property Dynamictrack: Boolean read Get_Dynamictrack write Set_Dynamictrack;
    property ExternalRemixSrcFlag: Boolean read Get_ExternalRemixSrcFlag write Set_ExternalRemixSrcFlag;
    property ExternalRemixSrcRelease: UnicodeString read Get_ExternalRemixSrcRelease write Set_ExternalRemixSrcRelease;
    property AliasParam: UnicodeString read Get_AliasParam write Set_AliasParam;
    property ExternalRemixSrcTrack: Integer read Get_ExternalRemixSrcTrack write Set_ExternalRemixSrcTrack;
    property Order: Integer read Get_Order write Set_Order;
    property SongUID: UnicodeString read Get_SongUID write Set_SongUID;
    property Generate: UnicodeString read Get_Generate write Set_Generate;
    property Genreparam: UnicodeString read Get_Genreparam write Set_Genreparam;
    property Featuring: UnicodeString read Get_Featuring write Set_Featuring;
    property Mainartist: UnicodeString read Get_Mainartist write Set_Mainartist;
    property Artistjoin: UnicodeString read Get_Artistjoin write Set_Artistjoin;
    property Vocalist: UnicodeString read Get_Vocalist write Set_Vocalist;
    property Param: UnicodeString read Get_Param write Set_Param;
    property Versionparam: UnicodeString read Get_Versionparam write Set_Versionparam;
    property Durationoverride: UnicodeString read Get_Durationoverride write Set_Durationoverride;
    property Sourcetrack: Integer read Get_Sourcetrack write Set_Sourcetrack;
    property Sourcedisc: Integer read Get_Sourcedisc write Set_Sourcedisc;
  end;

{ IXMLReleaseCreditsType }

  IXMLReleaseCreditsType = interface(IXMLNodeCollection)
    ['{71E9ED9C-60E0-47B5-AFBE-619B8C408F62}']
    { Property Accessors }
    function Get_ReleaseCoProducer(Index: Integer): IXMLReleaseCoProducerType;
    { Methods & Properties }
    function Add: IXMLReleaseCoProducerType;
    function Insert(const Index: Integer): IXMLReleaseCoProducerType;
    property ReleaseCoProducer[Index: Integer]: IXMLReleaseCoProducerType read Get_ReleaseCoProducer; default;
  end;

{ IXMLReleaseCoProducerType }

  IXMLReleaseCoProducerType = interface(IXMLNode)
    ['{96CEFDA1-68E8-4929-BB9A-A5AD2815C0E1}']
    { Property Accessors }
    function Get_Concatenation: UnicodeString;
    function Get_Artistrole: UnicodeString;
    procedure Set_Concatenation(Value: UnicodeString);
    procedure Set_Artistrole(Value: UnicodeString);
    { Methods & Properties }
    property Concatenation: UnicodeString read Get_Concatenation write Set_Concatenation;
    property Artistrole: UnicodeString read Get_Artistrole write Set_Artistrole;
  end;

{ IXMLReviewsType }

  IXMLReviewsType = interface(IXMLNodeCollection)
    ['{D0DC47AB-1BC9-4DE6-AEAE-CF57DB903318}']
    { Property Accessors }
    function Get_Reviews(Index: Integer): IXMLReviewType;
    { Methods & Properties }
    function Add: IXMLReviewType;
    function Insert(const Index: Integer): IXMLReviewType;
    property Reviews[Index: Integer]: IXMLReviewType read Get_Reviews; default;
  end;

{ IXMLReviewType }

  IXMLReviewType = interface(IXMLNode)
    ['{8DCA7069-6683-40C4-B1A1-72529E7BEDAF}']
    { Property Accessors }
    function Get_ReviewText: UnicodeString;
    function Get_ReviewerName: UnicodeString;
    procedure Set_ReviewText(Value: UnicodeString);
    procedure Set_ReviewerName(Value: UnicodeString);
    { Methods & Properties }
    property ReviewText: UnicodeString read Get_ReviewText write Set_ReviewText;
    property ReviewerName: UnicodeString read Get_ReviewerName write Set_ReviewerName;
  end;

{ Forward Decls }

  TXMLReleaseDBType = class;
  TXMLReleaseType = class;
  TXMLFinanceDataType = class;
  TXMLSalesType = class;
  TXMLCountryDataType = class;
  TXMLTracklistType = class;
  TXMLDiscType = class;
  TXMLTrackType = class;
  TXMLReleaseCreditsType = class;
  TXMLReleaseCoProducerType = class;
  TXMLReviewsType = class;
  TXMLReviewType = class;

{ TXMLReleaseDBType }

  TXMLReleaseDBType = class(TXMLNodeCollection, IXMLReleaseDBType)
  protected
    { IXMLReleaseDBType }
    function Get_Release(Index: Integer): IXMLReleaseType;
    function Add: IXMLReleaseType;
    function Insert(const Index: Integer): IXMLReleaseType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseType }

  TXMLReleaseType = class(TXMLNode, IXMLReleaseType)
  protected
    { IXMLReleaseType }
    function Get_VariousArtists: Boolean;
    function Get_Artist: UnicodeString;
    function Get_CompilationVolume: Integer;
    function Get_ReleaseNumber: Integer;
    function Get_RetailPrice: Extended;
    function Get_UseSubLabel: Boolean;
    function Get_UseAlias: Boolean;
    function Get_Title: UnicodeString;
    function Get_CDrFlag: Boolean;
    function Get_RecordLabel: UnicodeString;
    function Get_VenueData: UnicodeString;
    function Get_ReleaseUID: UnicodeString;
    function Get_ParentUID: UnicodeString;
    function Get_DigitalUID: UnicodeString;
    function Get_Format: UnicodeString;
    function Get_FormatSubtype: UnicodeString;
    function Get_CopiesMade: Integer;
    function Get_CopiesAvailable: Integer;
    function Get_NumberOfPressings: Integer;
    function Get_PressingsDone: Integer;
    function Get_ManufactureAmountOverride: Integer;
    function Get_SongStartIndex: Integer;
    function Get_SongEndIndex: Integer;
    function Get_ReleaseDate: UnicodeString;
    function Get_Genre: UnicodeString;
    function Get_DemoStatus: UnicodeString;
    function Get_DemoTarget: UnicodeString;
    function Get_IsDemo: Boolean;
    function Get_CompilationSeries: UnicodeString;
    function Get_ReleaseStatus: UnicodeString;
    function Get_CopiesSold: Integer;
    function Get_FinanceData: IXMLFinanceDataType;
    function Get_Tracklist: IXMLTracklistType;
    function Get_ReleaseAlias: UnicodeString;
    function Get_LabelHypeText: UnicodeString;
    function Get_SubLabelName: UnicodeString;
    function Get_ReleaseCredits: IXMLReleaseCreditsType;
    function Get_JointAlias: Boolean;
    function Get_UseOnlyJointAlias: Boolean;
    function Get_JointAliasName: UnicodeString;
    function Get_CoverImageFront: UnicodeString;
    function Get_CoverImageBack: UnicodeString;
    procedure Set_VariousArtists(Value: Boolean);
    procedure Set_Artist(Value: UnicodeString);
    procedure Set_CompilationVolume(Value: Integer);
    procedure Set_ReleaseNumber(Value: Integer);
    procedure Set_RetailPrice(Value: Extended);
    procedure Set_UseSubLabel(Value: Boolean);
    procedure Set_UseAlias(Value: Boolean);
    procedure Set_Title(Value: UnicodeString);
    procedure Set_CDrFlag(Value: Boolean);
    procedure Set_RecordLabel(Value: UnicodeString);
    procedure Set_VenueData(Value: UnicodeString);
    procedure Set_ReleaseUID(Value: UnicodeString);
    procedure Set_ParentUID(Value: UnicodeString);
    procedure Set_DigitalUID(Value: UnicodeString);
    procedure Set_Format(Value: UnicodeString);
    procedure Set_FormatSubtype(Value: UnicodeString);
    procedure Set_CopiesMade(Value: Integer);
    procedure Set_CopiesAvailable(Value: Integer);
    procedure Set_NumberOfPressings(Value: Integer);
    procedure Set_PressingsDone(Value: Integer);
    procedure Set_ManufactureAmountOverride(Value: Integer);
    procedure Set_SongStartIndex(Value: Integer);
    procedure Set_SongEndIndex(Value: Integer);
    procedure Set_ReleaseDate(Value: UnicodeString);
    procedure Set_Genre(Value: UnicodeString);
    procedure Set_DemoStatus(Value: UnicodeString);
    procedure Set_DemoTarget(Value: UnicodeString);
    procedure Set_IsDemo(Value: Boolean);
    procedure Set_CompilationSeries(Value: UnicodeString);
    procedure Set_ReleaseStatus(Value: UnicodeString);
    procedure Set_CopiesSold(Value: Integer);
    procedure Set_ReleaseAlias(Value: UnicodeString);
    procedure Set_LabelHypeText(Value: UnicodeString);
    procedure Set_SubLabelName(Value: UnicodeString);
    procedure Set_JointAlias(Value: Boolean);
    procedure Set_UseOnlyJointAlias(Value: Boolean);
    procedure Set_JointAliasName(Value: UnicodeString);
    procedure Set_CoverImageFront(Value: UnicodeString);
    procedure Set_CoverImageBack(Value: UnicodeString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFinanceDataType }

  TXMLFinanceDataType = class(TXMLNodeCollection, IXMLFinanceDataType)
  protected
    { IXMLFinanceDataType }
    function Get_Sales(Index: Integer): IXMLSalesType;
    function Add: IXMLSalesType;
    function Insert(const Index: Integer): IXMLSalesType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSalesType }

  TXMLSalesType = class(TXMLNodeCollection, IXMLSalesType)
  protected
    { IXMLSalesType }
    function Get_Date: UnicodeString;
    function Get_CountryData(Index: Integer): IXMLCountryDataType;
    procedure Set_Date(Value: UnicodeString);
    function Add: IXMLCountryDataType;
    function Insert(const Index: Integer): IXMLCountryDataType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCountryDataType }

  TXMLCountryDataType = class(TXMLNode, IXMLCountryDataType)
  protected
    { IXMLCountryDataType }
    function Get_Name: UnicodeString;
    function Get_Amount: Integer;
    function Get_Units: Integer;
    procedure Set_Name(Value: UnicodeString);
    procedure Set_Amount(Value: Integer);
    procedure Set_Units(Value: Integer);
  end;

{ TXMLTracklistType }

  TXMLTracklistType = class(TXMLNodeCollection, IXMLTracklistType)
  protected
    { IXMLTracklistType }
    function Get_Disc(Index: Integer): IXMLDiscType;
    function Add: IXMLDiscType;
    function Insert(const Index: Integer): IXMLDiscType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDiscType }

  TXMLDiscType = class(TXMLNodeCollection, IXMLDiscType)
  protected
    { IXMLDiscType }
    function Get_CDIsMixed: Boolean;
    function Get_Disc_Title: UnicodeString;
    function Get_Track(Index: Integer): IXMLTrackType;
    procedure Set_CDIsMixed(Value: Boolean);
    procedure Set_Disc_Title(Value: UnicodeString);
    function Add: IXMLTrackType;
    function Insert(const Index: Integer): IXMLTrackType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTrackType }

  TXMLTrackType = class(TXMLNode, IXMLTrackType)
  protected
    { IXMLTrackType }
    function Get_Dynamictrack: Boolean;
    function Get_ExternalRemixSrcFlag: Boolean;
    function Get_ExternalRemixSrcRelease: UnicodeString;
    function Get_AliasParam: UnicodeString;
    function Get_ExternalRemixSrcTrack: Integer;
    function Get_Order: Integer;
    function Get_SongUID: UnicodeString;
    function Get_Generate: UnicodeString;
    function Get_Genreparam: UnicodeString;
    function Get_Featuring: UnicodeString;
    function Get_Mainartist: UnicodeString;
    function Get_Artistjoin: UnicodeString;
    function Get_Vocalist: UnicodeString;
    function Get_Param: UnicodeString;
    function Get_Versionparam: UnicodeString;
    function Get_Durationoverride: UnicodeString;
    function Get_Sourcetrack: Integer;
    function Get_Sourcedisc: Integer;
    procedure Set_Dynamictrack(Value: Boolean);
    procedure Set_ExternalRemixSrcFlag(Value: Boolean);
    procedure Set_ExternalRemixSrcRelease(Value: UnicodeString);
    procedure Set_AliasParam(Value: UnicodeString);
    procedure Set_ExternalRemixSrcTrack(Value: Integer);
    procedure Set_Order(Value: Integer);
    procedure Set_SongUID(Value: UnicodeString);
    procedure Set_Generate(Value: UnicodeString);
    procedure Set_Genreparam(Value: UnicodeString);
    procedure Set_Featuring(Value: UnicodeString);
    procedure Set_Mainartist(Value: UnicodeString);
    procedure Set_Artistjoin(Value: UnicodeString);
    procedure Set_Vocalist(Value: UnicodeString);
    procedure Set_Param(Value: UnicodeString);
    procedure Set_Versionparam(Value: UnicodeString);
    procedure Set_Durationoverride(Value: UnicodeString);
    procedure Set_Sourcetrack(Value: Integer);
    procedure Set_Sourcedisc(Value: Integer);
  end;

{ TXMLReleaseCreditsType }

  TXMLReleaseCreditsType = class(TXMLNodeCollection, IXMLReleaseCreditsType)
  protected
    { IXMLReleaseCreditsType }
    function Get_ReleaseCoProducer(Index: Integer): IXMLReleaseCoProducerType;
    function Add: IXMLReleaseCoProducerType;
    function Insert(const Index: Integer): IXMLReleaseCoProducerType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseCoProducerType }

  TXMLReleaseCoProducerType = class(TXMLNode, IXMLReleaseCoProducerType)
  protected
    { IXMLReleaseCoProducerType }
    function Get_Concatenation: UnicodeString;
    function Get_Artistrole: UnicodeString;
    procedure Set_Concatenation(Value: UnicodeString);
    procedure Set_Artistrole(Value: UnicodeString);
  end;

{ TXMLReviewsType }

  TXMLReviewsType = class(TXMLNodeCollection, IXMLReviewsType)
  protected
    { IXMLReviewsType }
    function Get_Reviews(Index: Integer): IXMLReviewType;
    function Add: IXMLReviewType;
    function Insert(const Index: Integer): IXMLReviewType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReviewType }

  TXMLReviewType = class(TXMLNode, IXMLReviewType)
  protected
    { IXMLReviewType }
    function Get_ReviewText: UnicodeString;
    function Get_ReviewerName: UnicodeString;
    procedure Set_ReviewText(Value: UnicodeString);
    procedure Set_ReviewerName(Value: UnicodeString);
  end;

{ Global Functions }

function GetReleaseDB(Doc: IXMLDocument): IXMLReleaseDBType;
function LoadReleaseDB(const FileName: string): IXMLReleaseDBType;
function NewReleaseDB: IXMLReleaseDBType;

const
  TargetNamespace = '';

implementation

uses Xml.xmlutil;

{ Global Functions }

function GetReleaseDB(Doc: IXMLDocument): IXMLReleaseDBType;
begin
  Result := Doc.GetDocBinding('ReleaseDB', TXMLReleaseDBType, TargetNamespace) as IXMLReleaseDBType;
end;

function LoadReleaseDB(const FileName: string): IXMLReleaseDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ReleaseDB', TXMLReleaseDBType, TargetNamespace) as IXMLReleaseDBType;
end;

function NewReleaseDB: IXMLReleaseDBType;
begin
  Result := NewXMLDocument.GetDocBinding('ReleaseDB', TXMLReleaseDBType, TargetNamespace) as IXMLReleaseDBType;
end;

{ TXMLReleaseDBType }

procedure TXMLReleaseDBType.AfterConstruction;
begin
  RegisterChildNode('Release', TXMLReleaseType);
  ItemTag := 'Release';
  ItemInterface := IXMLReleaseType;
  inherited;
end;

function TXMLReleaseDBType.Get_Release(Index: Integer): IXMLReleaseType;
begin
  Result := List[Index] as IXMLReleaseType;
end;

function TXMLReleaseDBType.Add: IXMLReleaseType;
begin
  Result := AddItem(-1) as IXMLReleaseType;
end;

function TXMLReleaseDBType.Insert(const Index: Integer): IXMLReleaseType;
begin
  Result := AddItem(Index) as IXMLReleaseType;
end;

{ TXMLReleaseType }

procedure TXMLReleaseType.AfterConstruction;
begin
  RegisterChildNode('FinanceData', TXMLFinanceDataType);
  RegisterChildNode('Tracklist', TXMLTracklistType);
  RegisterChildNode('ReleaseCredits', TXMLReleaseCreditsType);
  inherited;
end;

function TXMLReleaseType.Get_VariousArtists: Boolean;
begin
  Result := ChildNodes['VariousArtists'].NodeValue;
end;

procedure TXMLReleaseType.Set_VariousArtists(Value: Boolean);
begin
  ChildNodes['VariousArtists'].NodeValue := Value;
end;

function TXMLReleaseType.Get_Artist: UnicodeString;
begin
  Result := ChildNodes['Artist'].Text;
end;

procedure TXMLReleaseType.Set_Artist(Value: UnicodeString);
begin
  ChildNodes['Artist'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CompilationVolume: Integer;
begin
  Result := ChildNodes['CompilationVolume'].NodeValue;
end;

procedure TXMLReleaseType.Set_CompilationVolume(Value: Integer);
begin
  ChildNodes['CompilationVolume'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ReleaseNumber: Integer;
begin
  Result := ChildNodes['ReleaseNumber'].NodeValue;
end;

procedure TXMLReleaseType.Set_ReleaseNumber(Value: Integer);
begin
  ChildNodes['ReleaseNumber'].NodeValue := Value;
end;

function TXMLReleaseType.Get_RetailPrice: Extended;
begin
  Result := XmlStrToFloatExt(ChildNodes['RetailPrice'].Text);
end;

procedure TXMLReleaseType.Set_RetailPrice(Value: Extended);
begin
  ChildNodes['RetailPrice'].NodeValue := Value;
end;

function TXMLReleaseType.Get_UseSubLabel: Boolean;
begin
  Result := ChildNodes['UseSubLabel'].NodeValue;
end;

procedure TXMLReleaseType.Set_UseSubLabel(Value: Boolean);
begin
  ChildNodes['UseSubLabel'].NodeValue := Value;
end;

function TXMLReleaseType.Get_UseAlias: Boolean;
begin
  Result := ChildNodes['UseAlias'].NodeValue;
end;

procedure TXMLReleaseType.Set_UseAlias(Value: Boolean);
begin
  ChildNodes['UseAlias'].NodeValue := Value;
end;

function TXMLReleaseType.Get_Title: UnicodeString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLReleaseType.Set_Title(Value: UnicodeString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CDrFlag: Boolean;
begin
  Result := ChildNodes['CDrFlag'].NodeValue;
end;

procedure TXMLReleaseType.Set_CDrFlag(Value: Boolean);
begin
  ChildNodes['CDrFlag'].NodeValue := Value;
end;

function TXMLReleaseType.Get_RecordLabel: UnicodeString;
begin
  Result := ChildNodes['RecordLabel'].Text;
end;

procedure TXMLReleaseType.Set_RecordLabel(Value: UnicodeString);
begin
  ChildNodes['RecordLabel'].NodeValue := Value;
end;

function TXMLReleaseType.Get_VenueData: UnicodeString;
begin
  Result := ChildNodes['VenueData'].Text;
end;

procedure TXMLReleaseType.Set_VenueData(Value: UnicodeString);
begin
  ChildNodes['VenueData'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ReleaseUID: UnicodeString;
begin
  Result := ChildNodes['ReleaseUID'].Text;
end;

procedure TXMLReleaseType.Set_ReleaseUID(Value: UnicodeString);
begin
  ChildNodes['ReleaseUID'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ParentUID: UnicodeString;
begin
  Result := ChildNodes['ParentUID'].Text;
end;

procedure TXMLReleaseType.Set_ParentUID(Value: UnicodeString);
begin
  ChildNodes['ParentUID'].NodeValue := Value;
end;

function TXMLReleaseType.Get_DigitalUID: UnicodeString;
begin
  Result := ChildNodes['DigitalUID'].Text;
end;

procedure TXMLReleaseType.Set_DigitalUID(Value: UnicodeString);
begin
  ChildNodes['DigitalUID'].NodeValue := Value;
end;

function TXMLReleaseType.Get_Format: UnicodeString;
begin
  Result := ChildNodes['Format'].Text;
end;

procedure TXMLReleaseType.Set_Format(Value: UnicodeString);
begin
  ChildNodes['Format'].NodeValue := Value;
end;

function TXMLReleaseType.Get_FormatSubtype: UnicodeString;
begin
  Result := ChildNodes['FormatSubtype'].Text;
end;

procedure TXMLReleaseType.Set_FormatSubtype(Value: UnicodeString);
begin
  ChildNodes['FormatSubtype'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CopiesMade: Integer;
begin
  Result := ChildNodes['CopiesMade'].NodeValue;
end;

procedure TXMLReleaseType.Set_CopiesMade(Value: Integer);
begin
  ChildNodes['CopiesMade'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CopiesAvailable: Integer;
begin
  Result := ChildNodes['CopiesAvailable'].NodeValue;
end;

procedure TXMLReleaseType.Set_CopiesAvailable(Value: Integer);
begin
  ChildNodes['CopiesAvailable'].NodeValue := Value;
end;

function TXMLReleaseType.Get_NumberOfPressings: Integer;
begin
  Result := ChildNodes['NumberOfPressings'].NodeValue;
end;

procedure TXMLReleaseType.Set_NumberOfPressings(Value: Integer);
begin
  ChildNodes['NumberOfPressings'].NodeValue := Value;
end;

function TXMLReleaseType.Get_PressingsDone: Integer;
begin
  Result := ChildNodes['PressingsDone'].NodeValue;
end;

procedure TXMLReleaseType.Set_PressingsDone(Value: Integer);
begin
  ChildNodes['PressingsDone'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ManufactureAmountOverride: Integer;
begin
  Result := ChildNodes['ManufactureAmountOverride'].NodeValue;
end;

procedure TXMLReleaseType.Set_ManufactureAmountOverride(Value: Integer);
begin
  ChildNodes['ManufactureAmountOverride'].NodeValue := Value;
end;

function TXMLReleaseType.Get_SongStartIndex: Integer;
begin
  Result := ChildNodes['SongStartIndex'].NodeValue;
end;

procedure TXMLReleaseType.Set_SongStartIndex(Value: Integer);
begin
  ChildNodes['SongStartIndex'].NodeValue := Value;
end;

function TXMLReleaseType.Get_SongEndIndex: Integer;
begin
  Result := ChildNodes['SongEndIndex'].NodeValue;
end;

procedure TXMLReleaseType.Set_SongEndIndex(Value: Integer);
begin
  ChildNodes['SongEndIndex'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ReleaseDate: UnicodeString;
begin
  Result := ChildNodes['ReleaseDate'].Text;
end;

procedure TXMLReleaseType.Set_ReleaseDate(Value: UnicodeString);
begin
  ChildNodes['ReleaseDate'].NodeValue := Value;
end;

function TXMLReleaseType.Get_Genre: UnicodeString;
begin
  Result := ChildNodes['Genre'].Text;
end;

procedure TXMLReleaseType.Set_Genre(Value: UnicodeString);
begin
  ChildNodes['Genre'].NodeValue := Value;
end;

function TXMLReleaseType.Get_DemoStatus: UnicodeString;
begin
  Result := ChildNodes['DemoStatus'].Text;
end;

procedure TXMLReleaseType.Set_DemoStatus(Value: UnicodeString);
begin
  ChildNodes['DemoStatus'].NodeValue := Value;
end;

function TXMLReleaseType.Get_DemoTarget: UnicodeString;
begin
  Result := ChildNodes['DemoTarget'].Text;
end;

procedure TXMLReleaseType.Set_DemoTarget(Value: UnicodeString);
begin
  ChildNodes['DemoTarget'].NodeValue := Value;
end;

function TXMLReleaseType.Get_IsDemo: Boolean;
begin
  Result := ChildNodes['IsDemo'].NodeValue;
end;

procedure TXMLReleaseType.Set_IsDemo(Value: Boolean);
begin
  ChildNodes['IsDemo'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CompilationSeries: UnicodeString;
begin
  Result := ChildNodes['CompilationSeries'].Text;
end;

procedure TXMLReleaseType.Set_CompilationSeries(Value: UnicodeString);
begin
  ChildNodes['CompilationSeries'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ReleaseStatus: UnicodeString;
begin
  Result := ChildNodes['ReleaseStatus'].Text;
end;

procedure TXMLReleaseType.Set_ReleaseStatus(Value: UnicodeString);
begin
  ChildNodes['ReleaseStatus'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CopiesSold: Integer;
begin
  Result := ChildNodes['CopiesSold'].NodeValue;
end;

procedure TXMLReleaseType.Set_CopiesSold(Value: Integer);
begin
  ChildNodes['CopiesSold'].NodeValue := Value;
end;

function TXMLReleaseType.Get_FinanceData: IXMLFinanceDataType;
begin
  Result := ChildNodes['FinanceData'] as IXMLFinanceDataType;
end;

function TXMLReleaseType.Get_Tracklist: IXMLTracklistType;
begin
  Result := ChildNodes['Tracklist'] as IXMLTracklistType;
end;

function TXMLReleaseType.Get_ReleaseAlias: UnicodeString;
begin
  Result := ChildNodes['ReleaseAlias'].Text;
end;

procedure TXMLReleaseType.Set_ReleaseAlias(Value: UnicodeString);
begin
  ChildNodes['ReleaseAlias'].NodeValue := Value;
end;

function TXMLReleaseType.Get_LabelHypeText: UnicodeString;
begin
  Result := ChildNodes['LabelHypeText'].Text;
end;

procedure TXMLReleaseType.Set_LabelHypeText(Value: UnicodeString);
begin
  ChildNodes['LabelHypeText'].NodeValue := Value;
end;

function TXMLReleaseType.Get_SubLabelName: UnicodeString;
begin
  Result := ChildNodes['SubLabelName'].Text;
end;

procedure TXMLReleaseType.Set_SubLabelName(Value: UnicodeString);
begin
  ChildNodes['SubLabelName'].NodeValue := Value;
end;

function TXMLReleaseType.Get_ReleaseCredits: IXMLReleaseCreditsType;
begin
  Result := ChildNodes['ReleaseCredits'] as IXMLReleaseCreditsType;
end;

function TXMLReleaseType.Get_JointAlias: Boolean;
begin
  Result := ChildNodes['JointAlias'].NodeValue;
end;

procedure TXMLReleaseType.Set_JointAlias(Value: Boolean);
begin
  ChildNodes['JointAlias'].NodeValue := Value;
end;

function TXMLReleaseType.Get_UseOnlyJointAlias: Boolean;
begin
  Result := ChildNodes['UseOnlyJointAlias'].NodeValue;
end;

procedure TXMLReleaseType.Set_UseOnlyJointAlias(Value: Boolean);
begin
  ChildNodes['UseOnlyJointAlias'].NodeValue := Value;
end;

function TXMLReleaseType.Get_JointAliasName: UnicodeString;
begin
  Result := ChildNodes['JointAliasName'].Text;
end;

procedure TXMLReleaseType.Set_JointAliasName(Value: UnicodeString);
begin
  ChildNodes['JointAliasName'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CoverImageFront: UnicodeString;
begin
  Result := ChildNodes['CoverImageFront'].Text;
end;

procedure TXMLReleaseType.Set_CoverImageFront(Value: UnicodeString);
begin
  ChildNodes['CoverImageFront'].NodeValue := Value;
end;

function TXMLReleaseType.Get_CoverImageBack: UnicodeString;
begin
  Result := ChildNodes['CoverImageBack'].Text;
end;

procedure TXMLReleaseType.Set_CoverImageBack(Value: UnicodeString);
begin
  ChildNodes['CoverImageBack'].NodeValue := Value;
end;

{ TXMLFinanceDataType }

procedure TXMLFinanceDataType.AfterConstruction;
begin
  RegisterChildNode('Sales', TXMLSalesType);
  ItemTag := 'Sales';
  ItemInterface := IXMLSalesType;
  inherited;
end;

function TXMLFinanceDataType.Get_Sales(Index: Integer): IXMLSalesType;
begin
  Result := List[Index] as IXMLSalesType;
end;

function TXMLFinanceDataType.Add: IXMLSalesType;
begin
  Result := AddItem(-1) as IXMLSalesType;
end;

function TXMLFinanceDataType.Insert(const Index: Integer): IXMLSalesType;
begin
  Result := AddItem(Index) as IXMLSalesType;
end;

{ TXMLSalesType }

procedure TXMLSalesType.AfterConstruction;
begin
  RegisterChildNode('CountryData', TXMLCountryDataType);
  ItemTag := 'CountryData';
  ItemInterface := IXMLCountryDataType;
  inherited;
end;

function TXMLSalesType.Get_Date: UnicodeString;
begin
  Result := AttributeNodes['date'].Text;
end;

procedure TXMLSalesType.Set_Date(Value: UnicodeString);
begin
  SetAttribute('date', Value);
end;

function TXMLSalesType.Get_CountryData(Index: Integer): IXMLCountryDataType;
begin
  Result := List[Index] as IXMLCountryDataType;
end;

function TXMLSalesType.Add: IXMLCountryDataType;
begin
  Result := AddItem(-1) as IXMLCountryDataType;
end;

function TXMLSalesType.Insert(const Index: Integer): IXMLCountryDataType;
begin
  Result := AddItem(Index) as IXMLCountryDataType;
end;

{ TXMLCountryDataType }

function TXMLCountryDataType.Get_Name: UnicodeString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLCountryDataType.Set_Name(Value: UnicodeString);
begin
  SetAttribute('name', Value);
end;

function TXMLCountryDataType.Get_Amount: Integer;
begin
  Result := AttributeNodes['amount'].NodeValue;
end;

procedure TXMLCountryDataType.Set_Amount(Value: Integer);
begin
  SetAttribute('amount', Value);
end;

function TXMLCountryDataType.Get_Units: Integer;
begin
  Result := AttributeNodes['units'].NodeValue;
end;

procedure TXMLCountryDataType.Set_Units(Value: Integer);
begin
  SetAttribute('units', Value);
end;

{ TXMLTracklistType }

procedure TXMLTracklistType.AfterConstruction;
begin
  RegisterChildNode('Disc', TXMLDiscType);
  ItemTag := 'Disc';
  ItemInterface := IXMLDiscType;
  inherited;
end;

function TXMLTracklistType.Get_Disc(Index: Integer): IXMLDiscType;
begin
  Result := List[Index] as IXMLDiscType;
end;

function TXMLTracklistType.Add: IXMLDiscType;
begin
  Result := AddItem(-1) as IXMLDiscType;
end;

function TXMLTracklistType.Insert(const Index: Integer): IXMLDiscType;
begin
  Result := AddItem(Index) as IXMLDiscType;
end;

{ TXMLDiscType }

procedure TXMLDiscType.AfterConstruction;
begin
  RegisterChildNode('Track', TXMLTrackType);
  ItemTag := 'Track';
  ItemInterface := IXMLTrackType;
  inherited;
end;

function TXMLDiscType.Get_CDIsMixed: Boolean;
begin
  Result := AttributeNodes['CDIsMixed'].NodeValue;
end;

procedure TXMLDiscType.Set_CDIsMixed(Value: Boolean);
begin
  SetAttribute('CDIsMixed', Value);
end;

function TXMLDiscType.Get_Disc_Title: UnicodeString;
begin
  Result := AttributeNodes['Disc_Title'].Text;
end;

procedure TXMLDiscType.Set_Disc_Title(Value: UnicodeString);
begin
  SetAttribute('Disc_Title', Value);
end;

function TXMLDiscType.Get_Track(Index: Integer): IXMLTrackType;
begin
  Result := List[Index] as IXMLTrackType;
end;

function TXMLDiscType.Add: IXMLTrackType;
begin
  Result := AddItem(-1) as IXMLTrackType;
end;

function TXMLDiscType.Insert(const Index: Integer): IXMLTrackType;
begin
  Result := AddItem(Index) as IXMLTrackType;
end;

{ TXMLTrackType }

function TXMLTrackType.Get_Dynamictrack: Boolean;
begin
  Result := AttributeNodes['dynamictrack'].NodeValue;
end;

procedure TXMLTrackType.Set_Dynamictrack(Value: Boolean);
begin
  SetAttribute('dynamictrack', Value);
end;

function TXMLTrackType.Get_ExternalRemixSrcFlag: Boolean;
begin
  Result := AttributeNodes['ExternalRemixSrcFlag'].NodeValue;
end;

procedure TXMLTrackType.Set_ExternalRemixSrcFlag(Value: Boolean);
begin
  SetAttribute('ExternalRemixSrcFlag', Value);
end;

function TXMLTrackType.Get_ExternalRemixSrcRelease: UnicodeString;
begin
  Result := AttributeNodes['ExternalRemixSrcRelease'].Text;
end;

procedure TXMLTrackType.Set_ExternalRemixSrcRelease(Value: UnicodeString);
begin
  SetAttribute('ExternalRemixSrcRelease', Value);
end;

function TXMLTrackType.Get_AliasParam: UnicodeString;
begin
  Result := AttributeNodes['AliasParam'].Text;
end;

procedure TXMLTrackType.Set_AliasParam(Value: UnicodeString);
begin
  SetAttribute('AliasParam', Value);
end;

function TXMLTrackType.Get_ExternalRemixSrcTrack: Integer;
begin
  Result := AttributeNodes['ExternalRemixSrcTrack'].NodeValue;
end;

procedure TXMLTrackType.Set_ExternalRemixSrcTrack(Value: Integer);
begin
  SetAttribute('ExternalRemixSrcTrack', Value);
end;

function TXMLTrackType.Get_Order: Integer;
begin
  Result := AttributeNodes['order'].NodeValue;
end;

procedure TXMLTrackType.Set_Order(Value: Integer);
begin
  SetAttribute('order', Value);
end;

function TXMLTrackType.Get_SongUID: UnicodeString;
begin
  Result := AttributeNodes['SongUID'].Text;
end;

procedure TXMLTrackType.Set_SongUID(Value: UnicodeString);
begin
  SetAttribute('SongUID', Value);
end;

function TXMLTrackType.Get_Generate: UnicodeString;
begin
  Result := AttributeNodes['generate'].Text;
end;

procedure TXMLTrackType.Set_Generate(Value: UnicodeString);
begin
  SetAttribute('generate', Value);
end;

function TXMLTrackType.Get_Genreparam: UnicodeString;
begin
  Result := AttributeNodes['genreparam'].Text;
end;

procedure TXMLTrackType.Set_Genreparam(Value: UnicodeString);
begin
  SetAttribute('genreparam', Value);
end;

function TXMLTrackType.Get_Featuring: UnicodeString;
begin
  Result := AttributeNodes['featuring'].Text;
end;

procedure TXMLTrackType.Set_Featuring(Value: UnicodeString);
begin
  SetAttribute('featuring', Value);
end;

function TXMLTrackType.Get_Mainartist: UnicodeString;
begin
  Result := AttributeNodes['mainartist'].Text;
end;

procedure TXMLTrackType.Set_Mainartist(Value: UnicodeString);
begin
  SetAttribute('mainartist', Value);
end;

function TXMLTrackType.Get_Artistjoin: UnicodeString;
begin
  Result := AttributeNodes['artistjoin'].Text;
end;

procedure TXMLTrackType.Set_Artistjoin(Value: UnicodeString);
begin
  SetAttribute('artistjoin', Value);
end;

function TXMLTrackType.Get_Vocalist: UnicodeString;
begin
  Result := AttributeNodes['vocalist'].Text;
end;

procedure TXMLTrackType.Set_Vocalist(Value: UnicodeString);
begin
  SetAttribute('vocalist', Value);
end;

function TXMLTrackType.Get_Param: UnicodeString;
begin
  Result := AttributeNodes['param'].Text;
end;

procedure TXMLTrackType.Set_Param(Value: UnicodeString);
begin
  SetAttribute('param', Value);
end;

function TXMLTrackType.Get_Versionparam: UnicodeString;
begin
  Result := AttributeNodes['versionparam'].Text;
end;

procedure TXMLTrackType.Set_Versionparam(Value: UnicodeString);
begin
  SetAttribute('versionparam', Value);
end;

function TXMLTrackType.Get_Durationoverride: UnicodeString;
begin
  Result := AttributeNodes['durationoverride'].Text;
end;

procedure TXMLTrackType.Set_Durationoverride(Value: UnicodeString);
begin
  SetAttribute('durationoverride', Value);
end;

function TXMLTrackType.Get_Sourcetrack: Integer;
begin
  Result := AttributeNodes['sourcetrack'].NodeValue;
end;

procedure TXMLTrackType.Set_Sourcetrack(Value: Integer);
begin
  SetAttribute('sourcetrack', Value);
end;

function TXMLTrackType.Get_Sourcedisc: Integer;
begin
  Result := AttributeNodes['sourcedisc'].NodeValue;
end;

procedure TXMLTrackType.Set_Sourcedisc(Value: Integer);
begin
  SetAttribute('sourcedisc', Value);
end;

{ TXMLReleaseCreditsType }

procedure TXMLReleaseCreditsType.AfterConstruction;
begin
  RegisterChildNode('ReleaseCoProducer', TXMLReleaseCoProducerType);
  ItemTag := 'ReleaseCoProducer';
  ItemInterface := IXMLReleaseCoProducerType;
  inherited;
end;

function TXMLReleaseCreditsType.Get_ReleaseCoProducer(Index: Integer): IXMLReleaseCoProducerType;
begin
  Result := List[Index] as IXMLReleaseCoProducerType;
end;

function TXMLReleaseCreditsType.Add: IXMLReleaseCoProducerType;
begin
  Result := AddItem(-1) as IXMLReleaseCoProducerType;
end;

function TXMLReleaseCreditsType.Insert(const Index: Integer): IXMLReleaseCoProducerType;
begin
  Result := AddItem(Index) as IXMLReleaseCoProducerType;
end;

{ TXMLReleaseCoProducerType }

function TXMLReleaseCoProducerType.Get_Concatenation: UnicodeString;
begin
  Result := AttributeNodes['concatenation'].Text;
end;

procedure TXMLReleaseCoProducerType.Set_Concatenation(Value: UnicodeString);
begin
  SetAttribute('concatenation', Value);
end;

function TXMLReleaseCoProducerType.Get_Artistrole: UnicodeString;
begin
  Result := AttributeNodes['artistrole'].Text;
end;

procedure TXMLReleaseCoProducerType.Set_Artistrole(Value: UnicodeString);
begin
  SetAttribute('artistrole', Value);
end;

{ TXMLReviewsType }

procedure TXMLReviewsType.AfterConstruction;
begin
  RegisterChildNode('Reviews', TXMLReviewType);
  ItemTag := 'Reviews';
  ItemInterface := IXMLReviewType;
  inherited;
end;

function TXMLReviewsType.Get_Reviews(Index: Integer): IXMLReviewType;
begin
  Result := List[Index] as IXMLReviewType;
end;

function TXMLReviewsType.Add: IXMLReviewType;
begin
  Result := AddItem(-1) as IXMLReviewType;
end;

function TXMLReviewsType.Insert(const Index: Integer): IXMLReviewType;
begin
  Result := AddItem(Index) as IXMLReviewType;
end;

{ TXMLReviewType }

function TXMLReviewType.Get_ReviewText: UnicodeString;
begin
  Result := AttributeNodes['ReviewText'].Text;
end;

procedure TXMLReviewType.Set_ReviewText(Value: UnicodeString);
begin
  SetAttribute('ReviewText', Value);
end;

function TXMLReviewType.Get_ReviewerName: UnicodeString;
begin
  Result := AttributeNodes['ReviewerName'].Text;
end;

procedure TXMLReviewType.Set_ReviewerName(Value: UnicodeString);
begin
  SetAttribute('ReviewerName', Value);
end;

end.