
{***********************************************************}
{                                                           }
{                     XML Data Binding                      }
{                                                           }
{         Generated on: 19.7.2010 8:59:54                   }
{       Generated from: G:\Music\Hiphop\XMLExportData.xsd   }
{   Settings stored in: G:\Music\Hiphop\XMLExportData.xdb   }
{                                                           }
{***********************************************************}

unit XMLExportData;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLDataRoot = interface;
  IXMLArtistDetails = interface;
  IXMLImageInfoList = interface;
  IXMLImageInfo = interface;
  IXMLUrlList = interface;
  IXMLNamevariationNameList = interface;
  IXMLAliasNameList = interface;
  IXMLGroupNameList = interface;
  IXMLMemberNameList = interface;
  IXMLReleaseInfoList = interface;
  IXMLReleaseInfo = interface;
  IXMLLabelDetails = interface;
  IXMLLabelList = interface;
  IXMLReleaseDetails = interface;
  IXMLReleaseDetailsList = interface;
  IXMLArtistInfoList = interface;
  IXMLArtistInfo = interface;
  IXMLLabelInfoList = interface;
  IXMLLabelInfo = interface;
  IXMLFormatInfoList = interface;
  IXMLFormatInfo = interface;
  IXMLFormatDescription = interface;
  IXMLGenreList = interface;
  IXMLStyleList = interface;
  IXMLTrackInfoList = interface;
  IXMLTrackInfo = interface;
  IXMLSearchResultList = interface;
  IXMLSearchResult = interface;

{ IXMLDataRoot }

  IXMLDataRoot = interface(IXMLNode)
    ['{97B13A18-624E-40D0-9D48-8B4E3488FE24}']
    { Property Accessors }
    function Get_Stat: WideString;
    function Get_Version: Single;
    function Get_Requests: Integer;
    function Get_Artist: IXMLArtistDetails;
    function Get_Label_: IXMLLabelDetails;
    function Get_Release: IXMLReleaseDetailsList;
    function Get_Exactresults: IXMLSearchResultList;
    function Get_Searchresults: IXMLSearchResultList;
    procedure Set_Stat(Value: WideString);
    procedure Set_Version(Value: Single);
    procedure Set_Requests(Value: Integer);
    { Methods & Properties }
    property Stat: WideString read Get_Stat write Set_Stat;
    property Version: Single read Get_Version write Set_Version;
    property Requests: Integer read Get_Requests write Set_Requests;
    property Artist: IXMLArtistDetails read Get_Artist;
    property Label_: IXMLLabelDetails read Get_Label_;
    property Release: IXMLReleaseDetailsList read Get_Release;
    property Exactresults: IXMLSearchResultList read Get_Exactresults;
    property Searchresults: IXMLSearchResultList read Get_Searchresults;
  end;

{ IXMLArtistDetails }

  IXMLArtistDetails = interface(IXMLNode)
    ['{DC0F4F4A-E01C-47EF-AABC-8F7C1C61F20D}']
    { Property Accessors }
    function Get_Images: IXMLImageInfoList;
    function Get_Name: WideString;
    function Get_Realname: WideString;
    function Get_Profile: WideString;
    function Get_Urls: IXMLUrlList;
    function Get_Namevariations: IXMLNamevariationNameList;
    function Get_Aliases: IXMLAliasNameList;
    function Get_Groups: IXMLGroupNameList;
    function Get_Members: IXMLMemberNameList;
    function Get_Releases: IXMLReleaseInfoList;
    procedure Set_Name(Value: WideString);
    procedure Set_Realname(Value: WideString);
    procedure Set_Profile(Value: WideString);
    { Methods & Properties }
    property Images: IXMLImageInfoList read Get_Images;
    property Name: WideString read Get_Name write Set_Name;
    property Realname: WideString read Get_Realname write Set_Realname;
    property Profile: WideString read Get_Profile write Set_Profile;
    property Urls: IXMLUrlList read Get_Urls;
    property Namevariations: IXMLNamevariationNameList read Get_Namevariations;
    property Aliases: IXMLAliasNameList read Get_Aliases;
    property Groups: IXMLGroupNameList read Get_Groups;
    property Members: IXMLMemberNameList read Get_Members;
    property Releases: IXMLReleaseInfoList read Get_Releases;
  end;

{ IXMLImageInfoList }

  IXMLImageInfoList = interface(IXMLNodeCollection)
    ['{3525F5BA-6C9D-47C0-98C4-3EE745415637}']
    { Property Accessors }
    function Get_Image(Index: Integer): IXMLImageInfo;
    { Methods & Properties }
    function Add: IXMLImageInfo;
    function Insert(const Index: Integer): IXMLImageInfo;
    property Image[Index: Integer]: IXMLImageInfo read Get_Image; default;
  end;

{ IXMLImageInfo }

  IXMLImageInfo = interface(IXMLNode)
    ['{D134C4FF-B543-4052-A3F2-30D62E11EB85}']
    { Property Accessors }
    function Get_Height: Integer;
    function Get_Type_: WideString;
    function Get_Uri: WideString;
    function Get_Uri150: WideString;
    function Get_Width: Integer;
    procedure Set_Height(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Uri150(Value: WideString);
    procedure Set_Width(Value: Integer);
    { Methods & Properties }
    property Height: Integer read Get_Height write Set_Height;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Uri: WideString read Get_Uri write Set_Uri;
    property Uri150: WideString read Get_Uri150 write Set_Uri150;
    property Width: Integer read Get_Width write Set_Width;
  end;

{ IXMLUrlList }

  IXMLUrlList = interface(IXMLNodeCollection)
    ['{5EED5F2F-631B-403D-9A17-A17AA201FA48}']
    { Property Accessors }
    function Get_Url(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Url: WideString): IXMLNode;
    function Insert(const Index: Integer; const Url: WideString): IXMLNode;
    property Url[Index: Integer]: WideString read Get_Url; default;
  end;

{ IXMLNamevariationNameList }

  IXMLNamevariationNameList = interface(IXMLNodeCollection)
    ['{25791526-014C-4F22-BBB6-9F7263FEA2BA}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLAliasNameList }

  IXMLAliasNameList = interface(IXMLNodeCollection)
    ['{E548AF65-9596-433B-B6F9-67FC4CC6989A}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLGroupNameList }

  IXMLGroupNameList = interface(IXMLNodeCollection)
    ['{E9C3A39D-F9CC-47C2-91E3-CA7075C5F1A3}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLMemberNameList }

  IXMLMemberNameList = interface(IXMLNodeCollection)
    ['{9C866074-EECC-4319-BB72-2E0ABCA4D69D}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLReleaseInfoList }

  IXMLReleaseInfoList = interface(IXMLNodeCollection)
    ['{32185332-7340-4A8F-B28C-1320CD0E15EB}']
    { Property Accessors }
    function Get_Release(Index: Integer): IXMLReleaseInfo;
    { Methods & Properties }
    function Add: IXMLReleaseInfo;
    function Insert(const Index: Integer): IXMLReleaseInfo;
    property Release[Index: Integer]: IXMLReleaseInfo read Get_Release; default;
  end;

{ IXMLReleaseInfo }

  IXMLReleaseInfo = interface(IXMLNode)
    ['{D1590B28-03FF-4CA3-8292-DCFB59139A8A}']
    { Property Accessors }
    function Get_Id: Integer;
    function Get_Status: WideString;
    function Get_Type_: WideString;
    function Get_Catno: WideString;
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Trackinfo: WideString;
    function Get_Format: WideString;
    function Get_Label_: WideString;
    function Get_Year: Integer;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Type_(Value: WideString);
    procedure Set_Catno(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Trackinfo(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Label_(Value: WideString);
    procedure Set_Year(Value: Integer);
    { Methods & Properties }
    property Id: Integer read Get_Id write Set_Id;
    property Status: WideString read Get_Status write Set_Status;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Catno: WideString read Get_Catno write Set_Catno;
    property Artist: WideString read Get_Artist write Set_Artist;
    property Title: WideString read Get_Title write Set_Title;
    property Trackinfo: WideString read Get_Trackinfo write Set_Trackinfo;
    property Format: WideString read Get_Format write Set_Format;
    property Label_: WideString read Get_Label_ write Set_Label_;
    property Year: Integer read Get_Year write Set_Year;
  end;

{ IXMLLabelDetails }

  IXMLLabelDetails = interface(IXMLNode)
    ['{FA5C668F-B06C-4651-BBD7-11820CF26BCD}']
    { Property Accessors }
    function Get_Images: IXMLImageInfoList;
    function Get_Name: WideString;
    function Get_Contactinfo: WideString;
    function Get_Profile: WideString;
    function Get_ParentLabel: WideString;
    function Get_Urls: IXMLUrlList;
    function Get_Sublabels: IXMLLabelList;
    function Get_Releases: IXMLReleaseInfoList;
    procedure Set_Name(Value: WideString);
    procedure Set_Contactinfo(Value: WideString);
    procedure Set_Profile(Value: WideString);
    procedure Set_ParentLabel(Value: WideString);
    { Methods & Properties }
    property Images: IXMLImageInfoList read Get_Images;
    property Name: WideString read Get_Name write Set_Name;
    property Contactinfo: WideString read Get_Contactinfo write Set_Contactinfo;
    property Profile: WideString read Get_Profile write Set_Profile;
    property ParentLabel: WideString read Get_ParentLabel write Set_ParentLabel;
    property Urls: IXMLUrlList read Get_Urls;
    property Sublabels: IXMLLabelList read Get_Sublabels;
    property Releases: IXMLReleaseInfoList read Get_Releases;
  end;

{ IXMLLabelList }

  IXMLLabelList = interface(IXMLNodeCollection)
    ['{23BCA5A6-57B4-426E-A926-9C0AA5FF92A4}']
    { Property Accessors }
    function Get_Label_(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Label_: WideString): IXMLNode;
    function Insert(const Index: Integer; const Label_: WideString): IXMLNode;
    property Label_[Index: Integer]: WideString read Get_Label_; default;
  end;

{ IXMLReleaseDetails }

  IXMLReleaseDetails = interface(IXMLNode)
    ['{2C5B0926-9351-4A94-B4AD-E70FEB089BBE}']
    { Property Accessors }
    function Get_Id: Integer;
    function Get_Status: WideString;
    function Get_Images: IXMLImageInfoList;
    function Get_Artists: IXMLArtistInfoList;
    function Get_Title: WideString;
    function Get_Labels: IXMLLabelInfoList;
    function Get_Extraartists: IXMLArtistInfoList;
    function Get_Formats: IXMLFormatInfoList;
    function Get_Genres: IXMLGenreList;
    function Get_Styles: IXMLStyleList;
    function Get_Country: WideString;
    function Get_Released: WideString;
    function Get_Notes: WideString;
    function Get_Tracklist: IXMLTrackInfoList;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Country(Value: WideString);
    procedure Set_Released(Value: WideString);
    procedure Set_Notes(Value: WideString);
    { Methods & Properties }
    property Id: Integer read Get_Id write Set_Id;
    property Status: WideString read Get_Status write Set_Status;
    property Images: IXMLImageInfoList read Get_Images;
    property Artists: IXMLArtistInfoList read Get_Artists;
    property Title: WideString read Get_Title write Set_Title;
    property Labels: IXMLLabelInfoList read Get_Labels;
    property Extraartists: IXMLArtistInfoList read Get_Extraartists;
    property Formats: IXMLFormatInfoList read Get_Formats;
    property Genres: IXMLGenreList read Get_Genres;
    property Styles: IXMLStyleList read Get_Styles;
    property Country: WideString read Get_Country write Set_Country;
    property Released: WideString read Get_Released write Set_Released;
    property Notes: WideString read Get_Notes write Set_Notes;
    property Tracklist: IXMLTrackInfoList read Get_Tracklist;
  end;

{ IXMLReleaseDetailsList }

  IXMLReleaseDetailsList = interface(IXMLNodeCollection)
    ['{E29C578B-7E96-442F-A808-C30E51021509}']
    { Methods & Properties }
    function Add: IXMLReleaseDetails;
    function Insert(const Index: Integer): IXMLReleaseDetails;
    function Get_Item(Index: Integer): IXMLReleaseDetails;
    property Items[Index: Integer]: IXMLReleaseDetails read Get_Item; default;
  end;

{ IXMLArtistInfoList }

  IXMLArtistInfoList = interface(IXMLNodeCollection)
    ['{DD7949E1-B025-4478-BFC2-B1604D0FC71C}']
    { Property Accessors }
    function Get_Artist(Index: Integer): IXMLArtistInfo;
    { Methods & Properties }
    function Add: IXMLArtistInfo;
    function Insert(const Index: Integer): IXMLArtistInfo;
    property Artist[Index: Integer]: IXMLArtistInfo read Get_Artist; default;
  end;

{ IXMLArtistInfo }

  IXMLArtistInfo = interface(IXMLNode)
    ['{05DB7141-C6BD-4A9E-8971-BB3AF8F45B53}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Anv: WideString;
    function Get_Role: WideString;
    function Get_Tracks: WideString;
    function Get_Join: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Anv(Value: WideString);
    procedure Set_Role(Value: WideString);
    procedure Set_Tracks(Value: WideString);
    procedure Set_Join(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Anv: WideString read Get_Anv write Set_Anv;
    property Role: WideString read Get_Role write Set_Role;
    property Tracks: WideString read Get_Tracks write Set_Tracks;
    property Join: WideString read Get_Join write Set_Join;
  end;

{ IXMLLabelInfoList }

  IXMLLabelInfoList = interface(IXMLNodeCollection)
    ['{9A6D5B64-2268-4066-93C9-A369420E76DB}']
    { Property Accessors }
    function Get_Label_(Index: Integer): IXMLLabelInfo;
    { Methods & Properties }
    function Add: IXMLLabelInfo;
    function Insert(const Index: Integer): IXMLLabelInfo;
    property Label_[Index: Integer]: IXMLLabelInfo read Get_Label_; default;
  end;

{ IXMLLabelInfo }

  IXMLLabelInfo = interface(IXMLNode)
    ['{2154C33A-5C3C-4A11-9866-E77ADE566107}']
    { Property Accessors }
    function Get_Catno: WideString;
    function Get_Name: WideString;
    procedure Set_Catno(Value: WideString);
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    property Catno: WideString read Get_Catno write Set_Catno;
    property Name: WideString read Get_Name write Set_Name;
  end;

{ IXMLFormatInfoList }

  IXMLFormatInfoList = interface(IXMLNodeCollection)
    ['{E3952920-0DFC-4844-AA28-08E0D83A9FDC}']
    { Property Accessors }
    function Get_Format(Index: Integer): IXMLFormatInfo;
    { Methods & Properties }
    function Add: IXMLFormatInfo;
    function Insert(const Index: Integer): IXMLFormatInfo;
    property Format[Index: Integer]: IXMLFormatInfo read Get_Format; default;
  end;

{ IXMLFormatInfo }

  IXMLFormatInfo = interface(IXMLNodeCollection)
    ['{E91EF9CA-7B3C-43A1-A58D-71D8E9839789}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Qty: Integer;
    function Get_Descriptions(Index: Integer): IXMLFormatDescription;
    procedure Set_Name(Value: WideString);
    procedure Set_Qty(Value: Integer);
    { Methods & Properties }
    function Add: IXMLFormatDescription;
    function Insert(const Index: Integer): IXMLFormatDescription;
    property Name: WideString read Get_Name write Set_Name;
    property Qty: Integer read Get_Qty write Set_Qty;
    property Descriptions[Index: Integer]: IXMLFormatDescription read Get_Descriptions; default;
  end;

{ IXMLFormatDescription }

  IXMLFormatDescription = interface(IXMLNodeCollection)
    ['{843981C8-8BE7-47B2-B233-1A675F9A8B77}']
    { Property Accessors }
    function Get_Description(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Description: WideString): IXMLNode;
    function Insert(const Index: Integer; const Description: WideString): IXMLNode;
    property Description[Index: Integer]: WideString read Get_Description; default;
  end;

{ IXMLGenreList }

  IXMLGenreList = interface(IXMLNodeCollection)
    ['{EAA42DFE-694A-48DD-9AA6-1B31A1456989}']
    { Property Accessors }
    function Get_Genre(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Genre: WideString): IXMLNode;
    function Insert(const Index: Integer; const Genre: WideString): IXMLNode;
    property Genre[Index: Integer]: WideString read Get_Genre; default;
  end;

{ IXMLStyleList }

  IXMLStyleList = interface(IXMLNodeCollection)
    ['{1DA64E06-CE36-4CE8-AC5C-CA853C26590F}']
    { Property Accessors }
    function Get_Style(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Style: WideString): IXMLNode;
    function Insert(const Index: Integer; const Style: WideString): IXMLNode;
    property Style[Index: Integer]: WideString read Get_Style; default;
  end;

{ IXMLTrackInfoList }

  IXMLTrackInfoList = interface(IXMLNodeCollection)
    ['{8D322121-6022-4B04-B850-6B9AF8ED2040}']
    { Property Accessors }
    function Get_Track(Index: Integer): IXMLTrackInfo;
    { Methods & Properties }
    function Add: IXMLTrackInfo;
    function Insert(const Index: Integer): IXMLTrackInfo;
    property Track[Index: Integer]: IXMLTrackInfo read Get_Track; default;
  end;

{ IXMLTrackInfo }

  IXMLTrackInfo = interface(IXMLNode)
    ['{A71AA39F-ED8E-4E98-86E0-0EACA20751F8}']
    { Property Accessors }
    function Get_Position: WideString;
    function Get_Artists: IXMLArtistInfoList;
    function Get_Title: WideString;
    function Get_Extraartists: IXMLArtistInfoList;
    function Get_Duration: WideString;
    procedure Set_Position(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Duration(Value: WideString);
    { Methods & Properties }
    property Position: WideString read Get_Position write Set_Position;
    property Artists: IXMLArtistInfoList read Get_Artists;
    property Title: WideString read Get_Title write Set_Title;
    property Extraartists: IXMLArtistInfoList read Get_Extraartists;
    property Duration: WideString read Get_Duration write Set_Duration;
  end;

{ IXMLSearchResultList }

  IXMLSearchResultList = interface(IXMLNodeCollection)
    ['{2B9FA3CA-D17C-43D5-9067-F54425AA6143}']
    { Property Accessors }
    function Get_End_: Integer;
    function Get_NumResults: Integer;
    function Get_Start: Integer;
    function Get_Result(Index: Integer): IXMLSearchResult;
    procedure Set_End_(Value: Integer);
    procedure Set_NumResults(Value: Integer);
    procedure Set_Start(Value: Integer);
    { Methods & Properties }
    function Add: IXMLSearchResult;
    function Insert(const Index: Integer): IXMLSearchResult;
    property End_: Integer read Get_End_ write Set_End_;
    property NumResults: Integer read Get_NumResults write Set_NumResults;
    property Start: Integer read Get_Start write Set_Start;
    property Result[Index: Integer]: IXMLSearchResult read Get_Result; default;
  end;

{ IXMLSearchResult }

  IXMLSearchResult = interface(IXMLNode)
    ['{1CCBC60E-ECA5-4FEF-8F5B-B33D31C2D20E}']
    { Property Accessors }
    function Get_Num: Integer;
    function Get_Type_: WideString;
    function Get_Title: WideString;
    function Get_Anv: WideString;
    function Get_Uri: WideString;
    function Get_Summary: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Anv(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Summary(Value: WideString);
    { Methods & Properties }
    property Num: Integer read Get_Num write Set_Num;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Title: WideString read Get_Title write Set_Title;
    property Anv: WideString read Get_Anv write Set_Anv;
    property Uri: WideString read Get_Uri write Set_Uri;
    property Summary: WideString read Get_Summary write Set_Summary;
  end;

{ Forward Decls }

  TXMLResp = class;
  TXMLArtistDetails = class;
  TXMLImageInfoList = class;
  TXMLImageInfo = class;
  TXMLUrlList = class;
  TXMLNamevariationNameList = class;
  TXMLAliasNameList = class;
  TXMLGroupNameList = class;
  TXMLMemberNameList = class;
  TXMLReleaseInfoList = class;
  TXMLReleaseInfo = class;
  TXMLLabelDetails = class;
  TXMLLabelList = class;
  TXMLReleaseDetails = class;
  TXMLReleaseDetailsList = class;
  TXMLArtistInfoList = class;
  TXMLArtistInfo = class;
  TXMLLabelInfoList = class;
  TXMLLabelInfo = class;
  TXMLFormatInfoList = class;
  TXMLFormatInfo = class;
  TXMLFormatDescription = class;
  TXMLGenreList = class;
  TXMLStyleList = class;
  TXMLTrackInfoList = class;
  TXMLTrackInfo = class;
  TXMLSearchResultList = class;
  TXMLSearchResult = class;

{ TXMLResp }

  TXMLResp = class(TXMLNode, IXMLDataRoot)
  private
    FRelease: IXMLReleaseDetailsList;
  protected
    { IXMLDataRoot }
    function Get_Stat: WideString;
    function Get_Version: Single;
    function Get_Requests: Integer;
    function Get_Artist: IXMLArtistDetails;
    function Get_Label_: IXMLLabelDetails;
    function Get_Release: IXMLReleaseDetailsList;
    function Get_Exactresults: IXMLSearchResultList;
    function Get_Searchresults: IXMLSearchResultList;
    procedure Set_Stat(Value: WideString);
    procedure Set_Version(Value: Single);
    procedure Set_Requests(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLArtistDetails }

  TXMLArtistDetails = class(TXMLNode, IXMLArtistDetails)
  protected
    { IXMLArtistDetails }
    function Get_Images: IXMLImageInfoList;
    function Get_Name: WideString;
    function Get_Realname: WideString;
    function Get_Profile: WideString;
    function Get_Urls: IXMLUrlList;
    function Get_Namevariations: IXMLNamevariationNameList;
    function Get_Aliases: IXMLAliasNameList;
    function Get_Groups: IXMLGroupNameList;
    function Get_Members: IXMLMemberNameList;
    function Get_Releases: IXMLReleaseInfoList;
    procedure Set_Name(Value: WideString);
    procedure Set_Realname(Value: WideString);
    procedure Set_Profile(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLImageInfoList }

  TXMLImageInfoList = class(TXMLNodeCollection, IXMLImageInfoList)
  protected
    { IXMLImageInfoList }
    function Get_Image(Index: Integer): IXMLImageInfo;
    function Add: IXMLImageInfo;
    function Insert(const Index: Integer): IXMLImageInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLImageInfo }

  TXMLImageInfo = class(TXMLNode, IXMLImageInfo)
  protected
    { IXMLImageInfo }
    function Get_Height: Integer;
    function Get_Type_: WideString;
    function Get_Uri: WideString;
    function Get_Uri150: WideString;
    function Get_Width: Integer;
    procedure Set_Height(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Uri150(Value: WideString);
    procedure Set_Width(Value: Integer);
  end;

{ TXMLUrlList }

  TXMLUrlList = class(TXMLNodeCollection, IXMLUrlList)
  protected
    { IXMLUrlList }
    function Get_Url(Index: Integer): WideString;
    function Add(const Url: WideString): IXMLNode;
    function Insert(const Index: Integer; const Url: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNamevariationNameList }

  TXMLNamevariationNameList = class(TXMLNodeCollection, IXMLNamevariationNameList)
  protected
    { IXMLNamevariationNameList }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAliasNameList }

  TXMLAliasNameList = class(TXMLNodeCollection, IXMLAliasNameList)
  protected
    { IXMLAliasNameList }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGroupNameList }

  TXMLGroupNameList = class(TXMLNodeCollection, IXMLGroupNameList)
  protected
    { IXMLGroupNameList }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMemberNameList }

  TXMLMemberNameList = class(TXMLNodeCollection, IXMLMemberNameList)
  protected
    { IXMLMemberNameList }
    function Get_Name(Index: Integer): WideString;
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseInfoList }

  TXMLReleaseInfoList = class(TXMLNodeCollection, IXMLReleaseInfoList)
  protected
    { IXMLReleaseInfoList }
    function Get_Release(Index: Integer): IXMLReleaseInfo;
    function Add: IXMLReleaseInfo;
    function Insert(const Index: Integer): IXMLReleaseInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseInfo }

  TXMLReleaseInfo = class(TXMLNode, IXMLReleaseInfo)
  protected
    { IXMLReleaseInfo }
    function Get_Id: Integer;
    function Get_Status: WideString;
    function Get_Type_: WideString;
    function Get_Catno: WideString;
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Trackinfo: WideString;
    function Get_Format: WideString;
    function Get_Label_: WideString;
    function Get_Year: Integer;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Type_(Value: WideString);
    procedure Set_Catno(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Trackinfo(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Label_(Value: WideString);
    procedure Set_Year(Value: Integer);
  end;

{ TXMLLabelDetails }

  TXMLLabelDetails = class(TXMLNode, IXMLLabelDetails)
  protected
    { IXMLLabelDetails }
    function Get_Images: IXMLImageInfoList;
    function Get_Name: WideString;
    function Get_Contactinfo: WideString;
    function Get_Profile: WideString;
    function Get_ParentLabel: WideString;
    function Get_Urls: IXMLUrlList;
    function Get_Sublabels: IXMLLabelList;
    function Get_Releases: IXMLReleaseInfoList;
    procedure Set_Name(Value: WideString);
    procedure Set_Contactinfo(Value: WideString);
    procedure Set_Profile(Value: WideString);
    procedure Set_ParentLabel(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLabelList }

  TXMLLabelList = class(TXMLNodeCollection, IXMLLabelList)
  protected
    { IXMLLabelList }
    function Get_Label_(Index: Integer): WideString;
    function Add(const Label_: WideString): IXMLNode;
    function Insert(const Index: Integer; const Label_: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseDetails }

  TXMLReleaseDetails = class(TXMLNode, IXMLReleaseDetails)
  protected
    { IXMLReleaseDetails }
    function Get_Id: Integer;
    function Get_Status: WideString;
    function Get_Images: IXMLImageInfoList;
    function Get_Artists: IXMLArtistInfoList;
    function Get_Title: WideString;
    function Get_Labels: IXMLLabelInfoList;
    function Get_Extraartists: IXMLArtistInfoList;
    function Get_Formats: IXMLFormatInfoList;
    function Get_Genres: IXMLGenreList;
    function Get_Styles: IXMLStyleList;
    function Get_Country: WideString;
    function Get_Released: WideString;
    function Get_Notes: WideString;
    function Get_Tracklist: IXMLTrackInfoList;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Country(Value: WideString);
    procedure Set_Released(Value: WideString);
    procedure Set_Notes(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseDetailsList }

  TXMLReleaseDetailsList = class(TXMLNodeCollection, IXMLReleaseDetailsList)
  protected
    { IXMLReleaseDetailsList }
    function Add: IXMLReleaseDetails;
    function Insert(const Index: Integer): IXMLReleaseDetails;
    function Get_Item(Index: Integer): IXMLReleaseDetails;
  end;

{ TXMLArtistInfoList }

  TXMLArtistInfoList = class(TXMLNodeCollection, IXMLArtistInfoList)
  protected
    { IXMLArtistInfoList }
    function Get_Artist(Index: Integer): IXMLArtistInfo;
    function Add: IXMLArtistInfo;
    function Insert(const Index: Integer): IXMLArtistInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLArtistInfo }

  TXMLArtistInfo = class(TXMLNode, IXMLArtistInfo)
  protected
    { IXMLArtistInfo }
    function Get_Name: WideString;
    function Get_Anv: WideString;
    function Get_Role: WideString;
    function Get_Tracks: WideString;
    function Get_Join: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Anv(Value: WideString);
    procedure Set_Role(Value: WideString);
    procedure Set_Tracks(Value: WideString);
    procedure Set_Join(Value: WideString);
  end;

{ TXMLLabelInfoList }

  TXMLLabelInfoList = class(TXMLNodeCollection, IXMLLabelInfoList)
  protected
    { IXMLLabelInfoList }
    function Get_Label_(Index: Integer): IXMLLabelInfo;
    function Add: IXMLLabelInfo;
    function Insert(const Index: Integer): IXMLLabelInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLabelInfo }

  TXMLLabelInfo = class(TXMLNode, IXMLLabelInfo)
  protected
    { IXMLLabelInfo }
    function Get_Catno: WideString;
    function Get_Name: WideString;
    procedure Set_Catno(Value: WideString);
    procedure Set_Name(Value: WideString);
  end;

{ TXMLFormatInfoList }

  TXMLFormatInfoList = class(TXMLNodeCollection, IXMLFormatInfoList)
  protected
    { IXMLFormatInfoList }
    function Get_Format(Index: Integer): IXMLFormatInfo;
    function Add: IXMLFormatInfo;
    function Insert(const Index: Integer): IXMLFormatInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFormatInfo }

  TXMLFormatInfo = class(TXMLNodeCollection, IXMLFormatInfo)
  protected
    { IXMLFormatInfo }
    function Get_Name: WideString;
    function Get_Qty: Integer;
    function Get_Descriptions(Index: Integer): IXMLFormatDescription;
    procedure Set_Name(Value: WideString);
    procedure Set_Qty(Value: Integer);
    function Add: IXMLFormatDescription;
    function Insert(const Index: Integer): IXMLFormatDescription;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFormatDescription }

  TXMLFormatDescription = class(TXMLNodeCollection, IXMLFormatDescription)
  protected
    { IXMLFormatDescription }
    function Get_Description(Index: Integer): WideString;
    function Add(const Description: WideString): IXMLNode;
    function Insert(const Index: Integer; const Description: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGenreList }

  TXMLGenreList = class(TXMLNodeCollection, IXMLGenreList)
  protected
    { IXMLGenreList }
    function Get_Genre(Index: Integer): WideString;
    function Add(const Genre: WideString): IXMLNode;
    function Insert(const Index: Integer; const Genre: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLStyleList }

  TXMLStyleList = class(TXMLNodeCollection, IXMLStyleList)
  protected
    { IXMLStyleList }
    function Get_Style(Index: Integer): WideString;
    function Add(const Style: WideString): IXMLNode;
    function Insert(const Index: Integer; const Style: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTrackInfoList }

  TXMLTrackInfoList = class(TXMLNodeCollection, IXMLTrackInfoList)
  protected
    { IXMLTrackInfoList }
    function Get_Track(Index: Integer): IXMLTrackInfo;
    function Add: IXMLTrackInfo;
    function Insert(const Index: Integer): IXMLTrackInfo;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTrackInfo }

  TXMLTrackInfo = class(TXMLNode, IXMLTrackInfo)
  protected
    { IXMLTrackInfo }
    function Get_Position: WideString;
    function Get_Artists: IXMLArtistInfoList;
    function Get_Title: WideString;
    function Get_Extraartists: IXMLArtistInfoList;
    function Get_Duration: WideString;
    procedure Set_Position(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Duration(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSearchResultList }

  TXMLSearchResultList = class(TXMLNodeCollection, IXMLSearchResultList)
  protected
    { IXMLSearchResultList }
    function Get_End_: Integer;
    function Get_NumResults: Integer;
    function Get_Start: Integer;
    function Get_Result(Index: Integer): IXMLSearchResult;
    procedure Set_End_(Value: Integer);
    procedure Set_NumResults(Value: Integer);
    procedure Set_Start(Value: Integer);
    function Add: IXMLSearchResult;
    function Insert(const Index: Integer): IXMLSearchResult;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSearchResult }

  TXMLSearchResult = class(TXMLNode, IXMLSearchResult)
  protected
    { IXMLSearchResult }
    function Get_Num: Integer;
    function Get_Type_: WideString;
    function Get_Title: WideString;
    function Get_Anv: WideString;
    function Get_Uri: WideString;
    function Get_Summary: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Anv(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Summary(Value: WideString);
  end;

{ Global Functions }

function GetDataRoot(Doc: IXMLDocument): IXMLDataRoot;
function LoadDataRoot(const FileName: WideString): IXMLDataRoot;
function NewDataRoot: IXMLDataRoot;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetDataRoot(Doc: IXMLDocument): IXMLDataRoot;
begin
  Result := Doc.GetDocBinding('DataRoot', TXMLResp, TargetNamespace) as IXMLDataRoot;
end;

function LoadDataRoot(const FileName: WideString): IXMLDataRoot;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('DataRoot', TXMLResp, TargetNamespace) as IXMLDataRoot;
end;

function NewDataRoot: IXMLDataRoot;
begin
  Result := NewXMLDocument.GetDocBinding('DataRoot', TXMLResp, TargetNamespace) as IXMLDataRoot;
end;

{ TXMLResp }

procedure TXMLResp.AfterConstruction;
begin
  RegisterChildNode('artist', TXMLArtistDetails);
  RegisterChildNode('label', TXMLLabelDetails);
  RegisterChildNode('release', TXMLReleaseDetails);
  RegisterChildNode('exactresults', TXMLSearchResultList);
  RegisterChildNode('searchresults', TXMLSearchResultList);
  FRelease := CreateCollection(TXMLReleaseDetailsList, IXMLReleaseDetails, 'release') as IXMLReleaseDetailsList;
  inherited;
end;

function TXMLResp.Get_Stat: WideString;
begin
  Result := AttributeNodes['stat'].Text;
end;

procedure TXMLResp.Set_Stat(Value: WideString);
begin
  SetAttribute('stat', Value);
end;

function TXMLResp.Get_Version: Single;
begin
  Result := AttributeNodes['version'].NodeValue;
end;

procedure TXMLResp.Set_Version(Value: Single);
begin
  SetAttribute('version', Value);
end;

function TXMLResp.Get_Requests: Integer;
begin
  Result := AttributeNodes['requests'].NodeValue;
end;

procedure TXMLResp.Set_Requests(Value: Integer);
begin
  SetAttribute('requests', Value);
end;

function TXMLResp.Get_Artist: IXMLArtistDetails;
begin
  Result := ChildNodes['artist'] as IXMLArtistDetails;
end;

function TXMLResp.Get_Label_: IXMLLabelDetails;
begin
  Result := ChildNodes['label'] as IXMLLabelDetails;
end;

function TXMLResp.Get_Release: IXMLReleaseDetailsList;
begin
  Result := FRelease;
end;

function TXMLResp.Get_Exactresults: IXMLSearchResultList;
begin
  Result := ChildNodes['exactresults'] as IXMLSearchResultList;
end;

function TXMLResp.Get_Searchresults: IXMLSearchResultList;
begin
  Result := ChildNodes['searchresults'] as IXMLSearchResultList;
end;

{ TXMLArtistDetails }

procedure TXMLArtistDetails.AfterConstruction;
begin
  RegisterChildNode('images', TXMLImageInfoList);
  RegisterChildNode('urls', TXMLUrlList);
  RegisterChildNode('namevariations', TXMLNamevariationNameList);
  RegisterChildNode('aliases', TXMLAliasNameList);
  RegisterChildNode('groups', TXMLGroupNameList);
  RegisterChildNode('members', TXMLMemberNameList);
  RegisterChildNode('releases', TXMLReleaseInfoList);
  inherited;
end;

function TXMLArtistDetails.Get_Images: IXMLImageInfoList;
begin
  Result := ChildNodes['images'] as IXMLImageInfoList;
end;

function TXMLArtistDetails.Get_Name: WideString;
begin
  Result := ChildNodes['name'].Text;
end;

procedure TXMLArtistDetails.Set_Name(Value: WideString);
begin
  ChildNodes['name'].NodeValue := Value;
end;

function TXMLArtistDetails.Get_Realname: WideString;
begin
  Result := ChildNodes['realname'].Text;
end;

procedure TXMLArtistDetails.Set_Realname(Value: WideString);
begin
  ChildNodes['realname'].NodeValue := Value;
end;

function TXMLArtistDetails.Get_Profile: WideString;
begin
  Result := ChildNodes['profile'].Text;
end;

procedure TXMLArtistDetails.Set_Profile(Value: WideString);
begin
  ChildNodes['profile'].NodeValue := Value;
end;

function TXMLArtistDetails.Get_Urls: IXMLUrlList;
begin
  Result := ChildNodes['urls'] as IXMLUrlList;
end;

function TXMLArtistDetails.Get_Namevariations: IXMLNamevariationNameList;
begin
  Result := ChildNodes['namevariations'] as IXMLNamevariationNameList;
end;

function TXMLArtistDetails.Get_Aliases: IXMLAliasNameList;
begin
  Result := ChildNodes['aliases'] as IXMLAliasNameList;
end;

function TXMLArtistDetails.Get_Groups: IXMLGroupNameList;
begin
  Result := ChildNodes['groups'] as IXMLGroupNameList;
end;

function TXMLArtistDetails.Get_Members: IXMLMemberNameList;
begin
  Result := ChildNodes['members'] as IXMLMemberNameList;
end;

function TXMLArtistDetails.Get_Releases: IXMLReleaseInfoList;
begin
  Result := ChildNodes['releases'] as IXMLReleaseInfoList;
end;

{ TXMLImageInfoList }

procedure TXMLImageInfoList.AfterConstruction;
begin
  RegisterChildNode('image', TXMLImageInfo);
  ItemTag := 'image';
  ItemInterface := IXMLImageInfo;
  inherited;
end;

function TXMLImageInfoList.Get_Image(Index: Integer): IXMLImageInfo;
begin
  Result := List[Index] as IXMLImageInfo;
end;

function TXMLImageInfoList.Add: IXMLImageInfo;
begin
  Result := AddItem(-1) as IXMLImageInfo;
end;

function TXMLImageInfoList.Insert(const Index: Integer): IXMLImageInfo;
begin
  Result := AddItem(Index) as IXMLImageInfo;
end;

{ TXMLImageInfo }

function TXMLImageInfo.Get_Height: Integer;
begin
  Result := AttributeNodes['height'].NodeValue;
end;

procedure TXMLImageInfo.Set_Height(Value: Integer);
begin
  SetAttribute('height', Value);
end;

function TXMLImageInfo.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLImageInfo.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLImageInfo.Get_Uri: WideString;
begin
  Result := AttributeNodes['uri'].Text;
end;

procedure TXMLImageInfo.Set_Uri(Value: WideString);
begin
  SetAttribute('uri', Value);
end;

function TXMLImageInfo.Get_Uri150: WideString;
begin
  Result := AttributeNodes['uri150'].Text;
end;

procedure TXMLImageInfo.Set_Uri150(Value: WideString);
begin
  SetAttribute('uri150', Value);
end;

function TXMLImageInfo.Get_Width: Integer;
begin
  Result := AttributeNodes['width'].NodeValue;
end;

procedure TXMLImageInfo.Set_Width(Value: Integer);
begin
  SetAttribute('width', Value);
end;

{ TXMLUrlList }

procedure TXMLUrlList.AfterConstruction;
begin
  ItemTag := 'url';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLUrlList.Get_Url(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLUrlList.Add(const Url: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Url;
end;

function TXMLUrlList.Insert(const Index: Integer; const Url: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Url;
end;

{ TXMLNamevariationNameList }

procedure TXMLNamevariationNameList.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLNamevariationNameList.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLNamevariationNameList.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLNamevariationNameList.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLAliasNameList }

procedure TXMLAliasNameList.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLAliasNameList.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLAliasNameList.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLAliasNameList.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLGroupNameList }

procedure TXMLGroupNameList.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLGroupNameList.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLGroupNameList.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLGroupNameList.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLMemberNameList }

procedure TXMLMemberNameList.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLMemberNameList.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLMemberNameList.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLMemberNameList.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLReleaseInfoList }

procedure TXMLReleaseInfoList.AfterConstruction;
begin
  RegisterChildNode('release', TXMLReleaseInfo);
  ItemTag := 'release';
  ItemInterface := IXMLReleaseInfo;
  inherited;
end;

function TXMLReleaseInfoList.Get_Release(Index: Integer): IXMLReleaseInfo;
begin
  Result := List[Index] as IXMLReleaseInfo;
end;

function TXMLReleaseInfoList.Add: IXMLReleaseInfo;
begin
  Result := AddItem(-1) as IXMLReleaseInfo;
end;

function TXMLReleaseInfoList.Insert(const Index: Integer): IXMLReleaseInfo;
begin
  Result := AddItem(Index) as IXMLReleaseInfo;
end;

{ TXMLReleaseInfo }

function TXMLReleaseInfo.Get_Id: Integer;
begin
  Result := AttributeNodes['id'].NodeValue;
end;

procedure TXMLReleaseInfo.Set_Id(Value: Integer);
begin
  SetAttribute('id', Value);
end;

function TXMLReleaseInfo.Get_Status: WideString;
begin
  Result := AttributeNodes['status'].Text;
end;

procedure TXMLReleaseInfo.Set_Status(Value: WideString);
begin
  SetAttribute('status', Value);
end;

function TXMLReleaseInfo.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLReleaseInfo.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLReleaseInfo.Get_Catno: WideString;
begin
  Result := ChildNodes['catno'].Text;
end;

procedure TXMLReleaseInfo.Set_Catno(Value: WideString);
begin
  ChildNodes['catno'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Artist: WideString;
begin
  Result := ChildNodes['artist'].Text;
end;

procedure TXMLReleaseInfo.Set_Artist(Value: WideString);
begin
  ChildNodes['artist'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Title: WideString;
begin
  Result := ChildNodes['title'].Text;
end;

procedure TXMLReleaseInfo.Set_Title(Value: WideString);
begin
  ChildNodes['title'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Trackinfo: WideString;
begin
  Result := ChildNodes['trackinfo'].Text;
end;

procedure TXMLReleaseInfo.Set_Trackinfo(Value: WideString);
begin
  ChildNodes['trackinfo'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Format: WideString;
begin
  Result := ChildNodes['format'].Text;
end;

procedure TXMLReleaseInfo.Set_Format(Value: WideString);
begin
  ChildNodes['format'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Label_: WideString;
begin
  Result := ChildNodes['label'].Text;
end;

procedure TXMLReleaseInfo.Set_Label_(Value: WideString);
begin
  ChildNodes['label'].NodeValue := Value;
end;

function TXMLReleaseInfo.Get_Year: Integer;
begin
  Result := ChildNodes['year'].NodeValue;
end;

procedure TXMLReleaseInfo.Set_Year(Value: Integer);
begin
  ChildNodes['year'].NodeValue := Value;
end;

{ TXMLLabelDetails }

procedure TXMLLabelDetails.AfterConstruction;
begin
  RegisterChildNode('images', TXMLImageInfoList);
  RegisterChildNode('urls', TXMLUrlList);
  RegisterChildNode('sublabels', TXMLLabelList);
  RegisterChildNode('releases', TXMLReleaseInfoList);
  inherited;
end;

function TXMLLabelDetails.Get_Images: IXMLImageInfoList;
begin
  Result := ChildNodes['images'] as IXMLImageInfoList;
end;

function TXMLLabelDetails.Get_Name: WideString;
begin
  Result := ChildNodes['name'].Text;
end;

procedure TXMLLabelDetails.Set_Name(Value: WideString);
begin
  ChildNodes['name'].NodeValue := Value;
end;

function TXMLLabelDetails.Get_Contactinfo: WideString;
begin
  Result := ChildNodes['contactinfo'].Text;
end;

procedure TXMLLabelDetails.Set_Contactinfo(Value: WideString);
begin
  ChildNodes['contactinfo'].NodeValue := Value;
end;

function TXMLLabelDetails.Get_Profile: WideString;
begin
  Result := ChildNodes['profile'].Text;
end;

procedure TXMLLabelDetails.Set_Profile(Value: WideString);
begin
  ChildNodes['profile'].NodeValue := Value;
end;

function TXMLLabelDetails.Get_ParentLabel: WideString;
begin
  Result := ChildNodes['parentLabel'].Text;
end;

procedure TXMLLabelDetails.Set_ParentLabel(Value: WideString);
begin
  ChildNodes['parentLabel'].NodeValue := Value;
end;

function TXMLLabelDetails.Get_Urls: IXMLUrlList;
begin
  Result := ChildNodes['urls'] as IXMLUrlList;
end;

function TXMLLabelDetails.Get_Sublabels: IXMLLabelList;
begin
  Result := ChildNodes['sublabels'] as IXMLLabelList;
end;

function TXMLLabelDetails.Get_Releases: IXMLReleaseInfoList;
begin
  Result := ChildNodes['releases'] as IXMLReleaseInfoList;
end;

{ TXMLLabelList }

procedure TXMLLabelList.AfterConstruction;
begin
  ItemTag := 'label';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLLabelList.Get_Label_(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLLabelList.Add(const Label_: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Label_;
end;

function TXMLLabelList.Insert(const Index: Integer; const Label_: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Label_;
end;

{ TXMLReleaseDetails }

procedure TXMLReleaseDetails.AfterConstruction;
begin
  RegisterChildNode('images', TXMLImageInfoList);
  RegisterChildNode('artists', TXMLArtistInfoList);
  RegisterChildNode('labels', TXMLLabelInfoList);
  RegisterChildNode('extraartists', TXMLArtistInfoList);
  RegisterChildNode('formats', TXMLFormatInfoList);
  RegisterChildNode('genres', TXMLGenreList);
  RegisterChildNode('styles', TXMLStyleList);
  RegisterChildNode('tracklist', TXMLTrackInfoList);
  inherited;
end;

function TXMLReleaseDetails.Get_Id: Integer;
begin
  Result := AttributeNodes['id'].NodeValue;
end;

procedure TXMLReleaseDetails.Set_Id(Value: Integer);
begin
  SetAttribute('id', Value);
end;

function TXMLReleaseDetails.Get_Status: WideString;
begin
  Result := AttributeNodes['status'].Text;
end;

procedure TXMLReleaseDetails.Set_Status(Value: WideString);
begin
  SetAttribute('status', Value);
end;

function TXMLReleaseDetails.Get_Images: IXMLImageInfoList;
begin
  Result := ChildNodes['images'] as IXMLImageInfoList;
end;

function TXMLReleaseDetails.Get_Artists: IXMLArtistInfoList;
begin
  Result := ChildNodes['artists'] as IXMLArtistInfoList;
end;

function TXMLReleaseDetails.Get_Title: WideString;
begin
  Result := ChildNodes['title'].Text;
end;

procedure TXMLReleaseDetails.Set_Title(Value: WideString);
begin
  ChildNodes['title'].NodeValue := Value;
end;

function TXMLReleaseDetails.Get_Labels: IXMLLabelInfoList;
begin
  Result := ChildNodes['labels'] as IXMLLabelInfoList;
end;

function TXMLReleaseDetails.Get_Extraartists: IXMLArtistInfoList;
begin
  Result := ChildNodes['extraartists'] as IXMLArtistInfoList;
end;

function TXMLReleaseDetails.Get_Formats: IXMLFormatInfoList;
begin
  Result := ChildNodes['formats'] as IXMLFormatInfoList;
end;

function TXMLReleaseDetails.Get_Genres: IXMLGenreList;
begin
  Result := ChildNodes['genres'] as IXMLGenreList;
end;

function TXMLReleaseDetails.Get_Styles: IXMLStyleList;
begin
  Result := ChildNodes['styles'] as IXMLStyleList;
end;

function TXMLReleaseDetails.Get_Country: WideString;
begin
  Result := ChildNodes['country'].Text;
end;

procedure TXMLReleaseDetails.Set_Country(Value: WideString);
begin
  ChildNodes['country'].NodeValue := Value;
end;

function TXMLReleaseDetails.Get_Released: WideString;
begin
  Result := ChildNodes['released'].Text;
end;

procedure TXMLReleaseDetails.Set_Released(Value: WideString);
begin
  ChildNodes['released'].NodeValue := Value;
end;

function TXMLReleaseDetails.Get_Notes: WideString;
begin
  Result := ChildNodes['notes'].Text;
end;

procedure TXMLReleaseDetails.Set_Notes(Value: WideString);
begin
  ChildNodes['notes'].NodeValue := Value;
end;

function TXMLReleaseDetails.Get_Tracklist: IXMLTrackInfoList;
begin
  Result := ChildNodes['tracklist'] as IXMLTrackInfoList;
end;

{ TXMLReleaseDetailsList }

function TXMLReleaseDetailsList.Add: IXMLReleaseDetails;
begin
  Result := AddItem(-1) as IXMLReleaseDetails;
end;

function TXMLReleaseDetailsList.Insert(const Index: Integer): IXMLReleaseDetails;
begin
  Result := AddItem(Index) as IXMLReleaseDetails;
end;
function TXMLReleaseDetailsList.Get_Item(Index: Integer): IXMLReleaseDetails;
begin
  Result := List[Index] as IXMLReleaseDetails;
end;

{ TXMLArtistInfoList }

procedure TXMLArtistInfoList.AfterConstruction;
begin
  RegisterChildNode('artist', TXMLArtistInfo);
  ItemTag := 'artist';
  ItemInterface := IXMLArtistInfo;
  inherited;
end;

function TXMLArtistInfoList.Get_Artist(Index: Integer): IXMLArtistInfo;
begin
  Result := List[Index] as IXMLArtistInfo;
end;

function TXMLArtistInfoList.Add: IXMLArtistInfo;
begin
  Result := AddItem(-1) as IXMLArtistInfo;
end;

function TXMLArtistInfoList.Insert(const Index: Integer): IXMLArtistInfo;
begin
  Result := AddItem(Index) as IXMLArtistInfo;
end;

{ TXMLArtistInfo }

function TXMLArtistInfo.Get_Name: WideString;
begin
  Result := ChildNodes['name'].Text;
end;

procedure TXMLArtistInfo.Set_Name(Value: WideString);
begin
  ChildNodes['name'].NodeValue := Value;
end;

function TXMLArtistInfo.Get_Anv: WideString;
begin
  Result := ChildNodes['anv'].Text;
end;

procedure TXMLArtistInfo.Set_Anv(Value: WideString);
begin
  ChildNodes['anv'].NodeValue := Value;
end;

function TXMLArtistInfo.Get_Role: WideString;
begin
  Result := ChildNodes['role'].Text;
end;

procedure TXMLArtistInfo.Set_Role(Value: WideString);
begin
  ChildNodes['role'].NodeValue := Value;
end;

function TXMLArtistInfo.Get_Tracks: WideString;
begin
  Result := ChildNodes['tracks'].Text;
end;

procedure TXMLArtistInfo.Set_Tracks(Value: WideString);
begin
  ChildNodes['tracks'].NodeValue := Value;
end;

function TXMLArtistInfo.Get_Join: WideString;
begin
  Result := ChildNodes['join'].Text;
end;

procedure TXMLArtistInfo.Set_Join(Value: WideString);
begin
  ChildNodes['join'].NodeValue := Value;
end;

{ TXMLLabelInfoList }

procedure TXMLLabelInfoList.AfterConstruction;
begin
  RegisterChildNode('label', TXMLLabelInfo);
  ItemTag := 'label';
  ItemInterface := IXMLLabelInfo;
  inherited;
end;

function TXMLLabelInfoList.Get_Label_(Index: Integer): IXMLLabelInfo;
begin
  Result := List[Index] as IXMLLabelInfo;
end;

function TXMLLabelInfoList.Add: IXMLLabelInfo;
begin
  Result := AddItem(-1) as IXMLLabelInfo;
end;

function TXMLLabelInfoList.Insert(const Index: Integer): IXMLLabelInfo;
begin
  Result := AddItem(Index) as IXMLLabelInfo;
end;

{ TXMLLabelInfo }

function TXMLLabelInfo.Get_Catno: WideString;
begin
  Result := AttributeNodes['catno'].Text;
end;

procedure TXMLLabelInfo.Set_Catno(Value: WideString);
begin
  SetAttribute('catno', Value);
end;

function TXMLLabelInfo.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLLabelInfo.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

{ TXMLFormatInfoList }

procedure TXMLFormatInfoList.AfterConstruction;
begin
  RegisterChildNode('format', TXMLFormatInfo);
  ItemTag := 'format';
  ItemInterface := IXMLFormatInfo;
  inherited;
end;

function TXMLFormatInfoList.Get_Format(Index: Integer): IXMLFormatInfo;
begin
  Result := List[Index] as IXMLFormatInfo;
end;

function TXMLFormatInfoList.Add: IXMLFormatInfo;
begin
  Result := AddItem(-1) as IXMLFormatInfo;
end;

function TXMLFormatInfoList.Insert(const Index: Integer): IXMLFormatInfo;
begin
  Result := AddItem(Index) as IXMLFormatInfo;
end;

{ TXMLFormatInfo }

procedure TXMLFormatInfo.AfterConstruction;
begin
  RegisterChildNode('descriptions', TXMLFormatDescription);
  ItemTag := 'descriptions';
  ItemInterface := IXMLFormatDescription;
  inherited;
end;

function TXMLFormatInfo.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLFormatInfo.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLFormatInfo.Get_Qty: Integer;
begin
  Result := AttributeNodes['qty'].NodeValue;
end;

procedure TXMLFormatInfo.Set_Qty(Value: Integer);
begin
  SetAttribute('qty', Value);
end;

function TXMLFormatInfo.Get_Descriptions(Index: Integer): IXMLFormatDescription;
begin
  Result := List[Index] as IXMLFormatDescription;
end;

function TXMLFormatInfo.Add: IXMLFormatDescription;
begin
  Result := AddItem(-1) as IXMLFormatDescription;
end;

function TXMLFormatInfo.Insert(const Index: Integer): IXMLFormatDescription;
begin
  Result := AddItem(Index) as IXMLFormatDescription;
end;

{ TXMLFormatDescription }

procedure TXMLFormatDescription.AfterConstruction;
begin
  ItemTag := 'description';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLFormatDescription.Get_Description(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLFormatDescription.Add(const Description: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Description;
end;

function TXMLFormatDescription.Insert(const Index: Integer; const Description: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Description;
end;

{ TXMLGenreList }

procedure TXMLGenreList.AfterConstruction;
begin
  ItemTag := 'genre';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLGenreList.Get_Genre(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLGenreList.Add(const Genre: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Genre;
end;

function TXMLGenreList.Insert(const Index: Integer; const Genre: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Genre;
end;

{ TXMLStyleList }

procedure TXMLStyleList.AfterConstruction;
begin
  ItemTag := 'style';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLStyleList.Get_Style(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLStyleList.Add(const Style: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Style;
end;

function TXMLStyleList.Insert(const Index: Integer; const Style: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Style;
end;

{ TXMLTrackInfoList }

procedure TXMLTrackInfoList.AfterConstruction;
begin
  RegisterChildNode('track', TXMLTrackInfo);
  ItemTag := 'track';
  ItemInterface := IXMLTrackInfo;
  inherited;
end;

function TXMLTrackInfoList.Get_Track(Index: Integer): IXMLTrackInfo;
begin
  Result := List[Index] as IXMLTrackInfo;
end;

function TXMLTrackInfoList.Add: IXMLTrackInfo;
begin
  Result := AddItem(-1) as IXMLTrackInfo;
end;

function TXMLTrackInfoList.Insert(const Index: Integer): IXMLTrackInfo;
begin
  Result := AddItem(Index) as IXMLTrackInfo;
end;

{ TXMLTrackInfo }

procedure TXMLTrackInfo.AfterConstruction;
begin
  RegisterChildNode('artists', TXMLArtistInfoList);
  RegisterChildNode('extraartists', TXMLArtistInfoList);
  inherited;
end;

function TXMLTrackInfo.Get_Position: WideString;
begin
  Result := ChildNodes['position'].Text;
end;

procedure TXMLTrackInfo.Set_Position(Value: WideString);
begin
  ChildNodes['position'].NodeValue := Value;
end;

function TXMLTrackInfo.Get_Artists: IXMLArtistInfoList;
begin
  Result := ChildNodes['artists'] as IXMLArtistInfoList;
end;

function TXMLTrackInfo.Get_Title: WideString;
begin
  Result := ChildNodes['title'].Text;
end;

procedure TXMLTrackInfo.Set_Title(Value: WideString);
begin
  ChildNodes['title'].NodeValue := Value;
end;

function TXMLTrackInfo.Get_Extraartists: IXMLArtistInfoList;
begin
  Result := ChildNodes['extraartists'] as IXMLArtistInfoList;
end;

function TXMLTrackInfo.Get_Duration: WideString;
begin
  Result := ChildNodes['duration'].Text;
end;

procedure TXMLTrackInfo.Set_Duration(Value: WideString);
begin
  ChildNodes['duration'].NodeValue := Value;
end;

{ TXMLSearchResultList }

procedure TXMLSearchResultList.AfterConstruction;
begin
  RegisterChildNode('result', TXMLSearchResult);
  ItemTag := 'result';
  ItemInterface := IXMLSearchResult;
  inherited;
end;

function TXMLSearchResultList.Get_End_: Integer;
begin
  Result := AttributeNodes['end'].NodeValue;
end;

procedure TXMLSearchResultList.Set_End_(Value: Integer);
begin
  SetAttribute('end', Value);
end;

function TXMLSearchResultList.Get_NumResults: Integer;
begin
  Result := AttributeNodes['numResults'].NodeValue;
end;

procedure TXMLSearchResultList.Set_NumResults(Value: Integer);
begin
  SetAttribute('numResults', Value);
end;

function TXMLSearchResultList.Get_Start: Integer;
begin
  Result := AttributeNodes['start'].NodeValue;
end;

procedure TXMLSearchResultList.Set_Start(Value: Integer);
begin
  SetAttribute('start', Value);
end;

function TXMLSearchResultList.Get_Result(Index: Integer): IXMLSearchResult;
begin
  Result := List[Index] as IXMLSearchResult;
end;

function TXMLSearchResultList.Add: IXMLSearchResult;
begin
  Result := AddItem(-1) as IXMLSearchResult;
end;

function TXMLSearchResultList.Insert(const Index: Integer): IXMLSearchResult;
begin
  Result := AddItem(Index) as IXMLSearchResult;
end;

{ TXMLSearchResult }

function TXMLSearchResult.Get_Num: Integer;
begin
  Result := AttributeNodes['num'].NodeValue;
end;

procedure TXMLSearchResult.Set_Num(Value: Integer);
begin
  SetAttribute('num', Value);
end;

function TXMLSearchResult.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLSearchResult.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLSearchResult.Get_Title: WideString;
begin
  Result := ChildNodes['title'].Text;
end;

procedure TXMLSearchResult.Set_Title(Value: WideString);
begin
  ChildNodes['title'].NodeValue := Value;
end;

function TXMLSearchResult.Get_Anv: WideString;
begin
  Result := ChildNodes['anv'].Text;
end;

procedure TXMLSearchResult.Set_Anv(Value: WideString);
begin
  ChildNodes['anv'].NodeValue := Value;
end;

function TXMLSearchResult.Get_Uri: WideString;
begin
  Result := ChildNodes['uri'].Text;
end;

procedure TXMLSearchResult.Set_Uri(Value: WideString);
begin
  ChildNodes['uri'].NodeValue := Value;
end;

function TXMLSearchResult.Get_Summary: WideString;
begin
  Result := ChildNodes['summary'].Text;
end;

procedure TXMLSearchResult.Set_Summary(Value: WideString);
begin
  ChildNodes['summary'].NodeValue := Value;
end;

end. 