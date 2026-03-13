
{*************************************************************}
{                                                             }
{                      XML Data Binding                       }
{                                                             }
{         Generated on: 30.8.2011 17:57:46                    }
{       Generated from: G:\Music\Hiphop\DiscoGSResponse.xsd   }
{   Settings stored in: G:\Music\Hiphop\DiscoGSResponse.xdb   }
{                                                             }
{*************************************************************}

unit DiscoGSResponse;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLResp = interface;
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

{ IXMLResp }

  IXMLResp = interface(IXMLNode)
    ['{A4009EF0-8537-4C1D-92E7-D44F0E9080AA}']
    { Property Accessors }
    function Get_Stat: WideString;
    function Get_Version: Single;
    function Get_Requests: Integer;
    function Get_Artist: IXMLArtistDetails;
    function Get_Label_: IXMLLabelDetails;
    function Get_Release: IXMLReleaseDetails;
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
    property Release: IXMLReleaseDetails read Get_Release;
    property Exactresults: IXMLSearchResultList read Get_Exactresults;
    property Searchresults: IXMLSearchResultList read Get_Searchresults;
  end;

{ IXMLArtistDetails }

  IXMLArtistDetails = interface(IXMLNode)
    ['{65CD9B40-271E-4C4B-AA4B-07660A13120F}']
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
    ['{3370D7BC-C71B-4097-BEE5-C5267686AE98}']
    { Property Accessors }
    function Get_Image(Index: Integer): IXMLImageInfo;
    { Methods & Properties }
    function Add: IXMLImageInfo;
    function Insert(const Index: Integer): IXMLImageInfo;
    property Image[Index: Integer]: IXMLImageInfo read Get_Image; default;
  end;

{ IXMLImageInfo }

  IXMLImageInfo = interface(IXMLNode)
    ['{F44EB1EB-9841-44A5-93D6-013DB4CD989B}']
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
    ['{71F51D55-4286-4BE5-A98F-2FE3C96DA9CD}']
    { Property Accessors }
    function Get_Url(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Url: WideString): IXMLNode;
    function Insert(const Index: Integer; const Url: WideString): IXMLNode;
    property Url[Index: Integer]: WideString read Get_Url; default;
  end;

{ IXMLNamevariationNameList }

  IXMLNamevariationNameList = interface(IXMLNodeCollection)
    ['{ABF1F515-04AE-49FF-A0A8-90D2CA879370}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLAliasNameList }

  IXMLAliasNameList = interface(IXMLNodeCollection)
    ['{9C053C0E-74FB-4802-ABAE-5B645CBA22F8}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLGroupNameList }

  IXMLGroupNameList = interface(IXMLNodeCollection)
    ['{66A3F2D4-D1F3-4A64-8B6A-579317115164}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLMemberNameList }

  IXMLMemberNameList = interface(IXMLNodeCollection)
    ['{6ECF421A-6493-4972-B4F3-F96FAF46440E}']
    { Property Accessors }
    function Get_Name(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLReleaseInfoList }

  IXMLReleaseInfoList = interface(IXMLNodeCollection)
    ['{4589776B-AEA4-4564-B7C6-F206FB150479}']
    { Property Accessors }
    function Get_Release(Index: Integer): IXMLReleaseInfo;
    { Methods & Properties }
    function Add: IXMLReleaseInfo;
    function Insert(const Index: Integer): IXMLReleaseInfo;
    property Release[Index: Integer]: IXMLReleaseInfo read Get_Release; default;
  end;

{ IXMLReleaseInfo }

  IXMLReleaseInfo = interface(IXMLNode)
    ['{1BF59ACD-9F29-4579-82A3-4D7CFA4AAB02}']
    { Property Accessors }
    function Get_Id: Integer;
    function Get_Status: WideString;
    function Get_Role: WideString;
    function Get_Catno: WideString;
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Trackinfo: WideString;
    function Get_Format: WideString;
    function Get_Thumb: WideString;
    function Get_Label_: WideString;
    function Get_Year: Integer;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Role(Value: WideString);
    procedure Set_Catno(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Trackinfo(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Thumb(Value: WideString);
    procedure Set_Label_(Value: WideString);
    procedure Set_Year(Value: Integer);
    { Methods & Properties }
    property Id: Integer read Get_Id write Set_Id;
    property Status: WideString read Get_Status write Set_Status;
    property Role: WideString read Get_Role write Set_Role;
    property Catno: WideString read Get_Catno write Set_Catno;
    property Artist: WideString read Get_Artist write Set_Artist;
    property Title: WideString read Get_Title write Set_Title;
    property Trackinfo: WideString read Get_Trackinfo write Set_Trackinfo;
    property Format: WideString read Get_Format write Set_Format;
    property Thumb: WideString read Get_Thumb write Set_Thumb;
    property Label_: WideString read Get_Label_ write Set_Label_;
    property Year: Integer read Get_Year write Set_Year;
  end;

{ IXMLLabelDetails }

  IXMLLabelDetails = interface(IXMLNode)
    ['{E52A97FB-2581-41CC-8FE3-D6559BE1D649}']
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
    ['{DDCDA5BD-056E-4AE4-80B0-391E412D93CE}']
    { Property Accessors }
    function Get_Label_(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Label_: WideString): IXMLNode;
    function Insert(const Index: Integer; const Label_: WideString): IXMLNode;
    property Label_[Index: Integer]: WideString read Get_Label_; default;
  end;

{ IXMLReleaseDetails }

  IXMLReleaseDetails = interface(IXMLNode)
    ['{92BCCDD2-1EAF-4D7D-BA83-43C0596A592C}']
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

{ IXMLArtistInfoList }

  IXMLArtistInfoList = interface(IXMLNodeCollection)
    ['{390803DA-3897-4C7C-B979-6EC5E08913F5}']
    { Property Accessors }
    function Get_Artist(Index: Integer): IXMLArtistInfo;
    { Methods & Properties }
    function Add: IXMLArtistInfo;
    function Insert(const Index: Integer): IXMLArtistInfo;
    property Artist[Index: Integer]: IXMLArtistInfo read Get_Artist; default;
  end;

{ IXMLArtistInfo }

  IXMLArtistInfo = interface(IXMLNode)
    ['{62B16DE3-C6BC-4AC9-961F-843CC19670A6}']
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
    ['{74F2F46C-53B3-4672-A541-306FD661E5FF}']
    { Property Accessors }
    function Get_Label_(Index: Integer): IXMLLabelInfo;
    { Methods & Properties }
    function Add: IXMLLabelInfo;
    function Insert(const Index: Integer): IXMLLabelInfo;
    property Label_[Index: Integer]: IXMLLabelInfo read Get_Label_; default;
  end;

{ IXMLLabelInfo }

  IXMLLabelInfo = interface(IXMLNode)
    ['{A3ED67B8-33D0-45BE-9154-B41439FA4B88}']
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
    ['{EED1EC46-F514-47AA-9660-D4F4533F4D42}']
    { Property Accessors }
    function Get_Format(Index: Integer): IXMLFormatInfo;
    { Methods & Properties }
    function Add: IXMLFormatInfo;
    function Insert(const Index: Integer): IXMLFormatInfo;
    property Format[Index: Integer]: IXMLFormatInfo read Get_Format; default;
  end;

{ IXMLFormatInfo }

  IXMLFormatInfo = interface(IXMLNodeCollection)
    ['{2D643106-3333-4B17-AAD7-061C6EEF7ADB}']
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
    ['{9FA4A583-B15A-44BD-A313-8CF9B3B2FA3F}']
    { Property Accessors }
    function Get_Description(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Description: WideString): IXMLNode;
    function Insert(const Index: Integer; const Description: WideString): IXMLNode;
    property Description[Index: Integer]: WideString read Get_Description; default;
  end;

{ IXMLGenreList }

  IXMLGenreList = interface(IXMLNodeCollection)
    ['{B9B901CC-1883-45E2-A4E3-064999D516E6}']
    { Property Accessors }
    function Get_Genre(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Genre: WideString): IXMLNode;
    function Insert(const Index: Integer; const Genre: WideString): IXMLNode;
    property Genre[Index: Integer]: WideString read Get_Genre; default;
  end;

{ IXMLStyleList }

  IXMLStyleList = interface(IXMLNodeCollection)
    ['{10857338-ADF8-4DFA-8489-3E3B67695C9E}']
    { Property Accessors }
    function Get_Style(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Style: WideString): IXMLNode;
    function Insert(const Index: Integer; const Style: WideString): IXMLNode;
    property Style[Index: Integer]: WideString read Get_Style; default;
  end;

{ IXMLTrackInfoList }

  IXMLTrackInfoList = interface(IXMLNodeCollection)
    ['{FBFF5AEA-BBA6-423D-84DB-3949DA45183F}']
    { Property Accessors }
    function Get_Track(Index: Integer): IXMLTrackInfo;
    { Methods & Properties }
    function Add: IXMLTrackInfo;
    function Insert(const Index: Integer): IXMLTrackInfo;
    property Track[Index: Integer]: IXMLTrackInfo read Get_Track; default;
  end;

{ IXMLTrackInfo }

  IXMLTrackInfo = interface(IXMLNode)
    ['{FEBF86F0-213E-45C8-97A1-C12372717596}']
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
    ['{A37B869A-E7E6-45F2-8AAC-054ACD313C70}']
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
    ['{1AB3FA09-6784-48DE-A5DD-07100180AF3A}']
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

  TXMLResp = class(TXMLNode, IXMLResp)
  protected
    { IXMLResp }
    function Get_Stat: WideString;
    function Get_Version: Single;
    function Get_Requests: Integer;
    function Get_Artist: IXMLArtistDetails;
    function Get_Label_: IXMLLabelDetails;
    function Get_Release: IXMLReleaseDetails;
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
    function Get_Role: WideString;
    function Get_Catno: WideString;
    function Get_Artist: WideString;
    function Get_Title: WideString;
    function Get_Trackinfo: WideString;
    function Get_Format: WideString;
    function Get_Thumb: WideString;
    function Get_Label_: WideString;
    function Get_Year: Integer;
    procedure Set_Id(Value: Integer);
    procedure Set_Status(Value: WideString);
    procedure Set_Role(Value: WideString);
    procedure Set_Catno(Value: WideString);
    procedure Set_Artist(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Trackinfo(Value: WideString);
    procedure Set_Format(Value: WideString);
    procedure Set_Thumb(Value: WideString);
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

function Getresp(Doc: IXMLDocument): IXMLResp;
function Loadresp(const FileName: WideString): IXMLResp;
function Newresp: IXMLResp;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function Getresp(Doc: IXMLDocument): IXMLResp;
begin
  Result := Doc.GetDocBinding('resp', TXMLResp, TargetNamespace) as IXMLResp;
end;

function Loadresp(const FileName: WideString): IXMLResp;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('resp', TXMLResp, TargetNamespace) as IXMLResp;
end;

function Newresp: IXMLResp;
begin
  Result := NewXMLDocument.GetDocBinding('resp', TXMLResp, TargetNamespace) as IXMLResp;
end;

{ TXMLResp }

procedure TXMLResp.AfterConstruction;
begin
  RegisterChildNode('artist', TXMLArtistDetails);
  RegisterChildNode('label', TXMLLabelDetails);
  RegisterChildNode('release', TXMLReleaseDetails);
  RegisterChildNode('exactresults', TXMLSearchResultList);
  RegisterChildNode('searchresults', TXMLSearchResultList);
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

function TXMLResp.Get_Release: IXMLReleaseDetails;
begin
  Result := ChildNodes['release'] as IXMLReleaseDetails;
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

function TXMLReleaseInfo.Get_Role: WideString;
begin
  Result := AttributeNodes['role'].Text;
end;

procedure TXMLReleaseInfo.Set_Role(Value: WideString);
begin
  SetAttribute('role', Value);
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

function TXMLReleaseInfo.Get_Thumb: WideString;
begin
  Result := ChildNodes['thumb'].Text;
end;

procedure TXMLReleaseInfo.Set_Thumb(Value: WideString);
begin
  ChildNodes['thumb'].NodeValue := Value;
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