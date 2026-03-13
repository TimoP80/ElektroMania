
{************************************************************************************************}
{                                                                                                }
{                                        XML Data Binding                                        }
{                                                                                                }
{         Generated on: 25.6.2015 18:13:32                                                       }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\PredefinedLivesets.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\PredefinedLivesets.xdb   }
{                                                                                                }
{************************************************************************************************}

unit PredefinedLivesets;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLLiveSetDBType = interface;
  IXMLLiveSetTypesType = interface;
  IXMLLSType = interface;
  IXMLLiveSetType = interface;
  IXMLLiveSetTypeList = interface;
  IXMLTrackListType = interface;
  IXMLTrackType = interface;

{ IXMLLiveSetDBType }

  IXMLLiveSetDBType = interface(IXMLNode)
    ['{B76B28B8-180D-4215-8C3F-160F1F4C26A2}']
    { Property Accessors }
    function Get_LiveSetTypes: IXMLLiveSetTypesType;
    function Get_LiveSet: IXMLLiveSetTypeList;
    { Methods & Properties }
    property LiveSetTypes: IXMLLiveSetTypesType read Get_LiveSetTypes;
    property LiveSet: IXMLLiveSetTypeList read Get_LiveSet;
  end;

{ IXMLLiveSetTypesType }

  IXMLLiveSetTypesType = interface(IXMLNodeCollection)
    ['{ADDF3D90-8E44-438C-860A-CADD3DFC1887}']
    { Property Accessors }
    function Get_LSType(Index: Integer): IXMLLSType;
    { Methods & Properties }
    function Add: IXMLLSType;
    function Insert(const Index: Integer): IXMLLSType;
    property LSType[Index: Integer]: IXMLLSType read Get_LSType; default;
  end;

{ IXMLLSType }

  IXMLLSType = interface(IXMLNode)
    ['{4484BE70-0935-42C2-9100-243A6F9AC3A1}']
    { Property Accessors }
    function Get_Displayname: WideString;
    procedure Set_Displayname(Value: WideString);
    { Methods & Properties }
    property Displayname: WideString read Get_Displayname write Set_Displayname;
  end;

{ IXMLLiveSetType }

  IXMLLiveSetType = interface(IXMLNode)
    ['{A9520422-5314-4412-B6FF-7812BB05784A}']
    { Property Accessors }
    function Get_Total_length: Integer;
    function Get_Artist: WideString;
    function Get_RadioShowID: WideString;
    function Get_Global_bpm: Integer;
    function Get_Type_: WideString;
    function Get_Name: WideString;
    function Get_PerformDate: WideString;
    function Get_VenueData: WideString;
    function Get_TrackList: IXMLTrackListType;
    procedure Set_Total_length(Value: Integer);
    procedure Set_Artist(Value: WideString);
    procedure Set_RadioShowID(Value: WideString);
    procedure Set_Global_bpm(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_PerformDate(Value: WideString);
    procedure Set_VenueData(Value: WideString);
    { Methods & Properties }
    property Total_length: Integer read Get_Total_length write Set_Total_length;
    property Artist: WideString read Get_Artist write Set_Artist;
    property RadioShowID: WideString read Get_RadioShowID write Set_RadioShowID;
    property Global_bpm: Integer read Get_Global_bpm write Set_Global_bpm;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Name: WideString read Get_Name write Set_Name;
    property PerformDate: WideString read Get_PerformDate write Set_PerformDate;
    property VenueData: WideString read Get_VenueData write Set_VenueData;
    property TrackList: IXMLTrackListType read Get_TrackList;
  end;

{ IXMLLiveSetTypeList }

  IXMLLiveSetTypeList = interface(IXMLNodeCollection)
    ['{F1C5067F-2806-4DB8-A60F-E36C9A3825C3}']
    { Methods & Properties }
    function Add: IXMLLiveSetType;
    function Insert(const Index: Integer): IXMLLiveSetType;
    function Get_Item(Index: Integer): IXMLLiveSetType;
    property Items[Index: Integer]: IXMLLiveSetType read Get_Item; default;
  end;

{ IXMLTrackListType }

  IXMLTrackListType = interface(IXMLNodeCollection)
    ['{55129086-3377-4ED0-945D-DCC32F778FD9}']
    { Property Accessors }
    function Get_Track(Index: Integer): IXMLTrackType;
    { Methods & Properties }
    function Add: IXMLTrackType;
    function Insert(const Index: Integer): IXMLTrackType;
    property Track[Index: Integer]: IXMLTrackType read Get_Track; default;
  end;

{ IXMLTrackType }

  IXMLTrackType = interface(IXMLNode)
    ['{0183564D-44B0-4BE5-8859-34D7E6AADB57}']
    { Property Accessors }
    function Get_Originalduration: Integer;
    function Get_Playdurationpercentage: Integer;
    function Get_Cdr: Boolean;
    function Get_ReleaseUID: WideString;
    function Get_SongUID: WideString;
    function Get_ExtraInfo: WideString;
    function Get_Recordlabel: WideString;
    function Get_Transitionquality: Integer;
    function Get_Originalbpm: Integer;
    procedure Set_Originalduration(Value: Integer);
    procedure Set_Playdurationpercentage(Value: Integer);
    procedure Set_Cdr(Value: Boolean);
    procedure Set_ReleaseUID(Value: WideString);
    procedure Set_SongUID(Value: WideString);
    procedure Set_ExtraInfo(Value: WideString);
    procedure Set_Recordlabel(Value: WideString);
    procedure Set_Transitionquality(Value: Integer);
    procedure Set_Originalbpm(Value: Integer);
    { Methods & Properties }
    property Originalduration: Integer read Get_Originalduration write Set_Originalduration;
    property Playdurationpercentage: Integer read Get_Playdurationpercentage write Set_Playdurationpercentage;
    property Cdr: Boolean read Get_Cdr write Set_Cdr;
    property ReleaseUID: WideString read Get_ReleaseUID write Set_ReleaseUID;
    property SongUID: WideString read Get_SongUID write Set_SongUID;
    property ExtraInfo: WideString read Get_ExtraInfo write Set_ExtraInfo;
    property Recordlabel: WideString read Get_Recordlabel write Set_Recordlabel;
    property Transitionquality: Integer read Get_Transitionquality write Set_Transitionquality;
    property Originalbpm: Integer read Get_Originalbpm write Set_Originalbpm;
  end;

{ Forward Decls }

  TXMLLiveSetDBType = class;
  TXMLLiveSetTypesType = class;
  TXMLLSType = class;
  TXMLLiveSetType = class;
  TXMLLiveSetTypeList = class;
  TXMLTrackListType = class;
  TXMLTrackType = class;

{ TXMLLiveSetDBType }

  TXMLLiveSetDBType = class(TXMLNode, IXMLLiveSetDBType)
  private
    FLiveSet: IXMLLiveSetTypeList;
  protected
    { IXMLLiveSetDBType }
    function Get_LiveSetTypes: IXMLLiveSetTypesType;
    function Get_LiveSet: IXMLLiveSetTypeList;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLiveSetTypesType }

  TXMLLiveSetTypesType = class(TXMLNodeCollection, IXMLLiveSetTypesType)
  protected
    { IXMLLiveSetTypesType }
    function Get_LSType(Index: Integer): IXMLLSType;
    function Add: IXMLLSType;
    function Insert(const Index: Integer): IXMLLSType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLSType }

  TXMLLSType = class(TXMLNode, IXMLLSType)
  protected
    { IXMLLSType }
    function Get_Displayname: WideString;
    procedure Set_Displayname(Value: WideString);
  end;

{ TXMLLiveSetType }

  TXMLLiveSetType = class(TXMLNode, IXMLLiveSetType)
  protected
    { IXMLLiveSetType }
    function Get_Total_length: Integer;
    function Get_Artist: WideString;
    function Get_RadioShowID: WideString;
    function Get_Global_bpm: Integer;
    function Get_Type_: WideString;
    function Get_Name: WideString;
    function Get_PerformDate: WideString;
    function Get_VenueData: WideString;
    function Get_TrackList: IXMLTrackListType;
    procedure Set_Total_length(Value: Integer);
    procedure Set_Artist(Value: WideString);
    procedure Set_RadioShowID(Value: WideString);
    procedure Set_Global_bpm(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Name(Value: WideString);
    procedure Set_PerformDate(Value: WideString);
    procedure Set_VenueData(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLiveSetTypeList }

  TXMLLiveSetTypeList = class(TXMLNodeCollection, IXMLLiveSetTypeList)
  protected
    { IXMLLiveSetTypeList }
    function Add: IXMLLiveSetType;
    function Insert(const Index: Integer): IXMLLiveSetType;
    function Get_Item(Index: Integer): IXMLLiveSetType;
  end;

{ TXMLTrackListType }

  TXMLTrackListType = class(TXMLNodeCollection, IXMLTrackListType)
  protected
    { IXMLTrackListType }
    function Get_Track(Index: Integer): IXMLTrackType;
    function Add: IXMLTrackType;
    function Insert(const Index: Integer): IXMLTrackType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLTrackType }

  TXMLTrackType = class(TXMLNode, IXMLTrackType)
  protected
    { IXMLTrackType }
    function Get_Originalduration: Integer;
    function Get_Playdurationpercentage: Integer;
    function Get_Cdr: Boolean;
    function Get_ReleaseUID: WideString;
    function Get_SongUID: WideString;
    function Get_ExtraInfo: WideString;
    function Get_Recordlabel: WideString;
    function Get_Transitionquality: Integer;
    function Get_Originalbpm: Integer;
    procedure Set_Originalduration(Value: Integer);
    procedure Set_Playdurationpercentage(Value: Integer);
    procedure Set_Cdr(Value: Boolean);
    procedure Set_ReleaseUID(Value: WideString);
    procedure Set_SongUID(Value: WideString);
    procedure Set_ExtraInfo(Value: WideString);
    procedure Set_Recordlabel(Value: WideString);
    procedure Set_Transitionquality(Value: Integer);
    procedure Set_Originalbpm(Value: Integer);
  end;

{ Global Functions }

function GetLiveSetDB(Doc: IXMLDocument): IXMLLiveSetDBType;
function LoadLiveSetDB(const FileName: WideString): IXMLLiveSetDBType;
function NewLiveSetDB: IXMLLiveSetDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetLiveSetDB(Doc: IXMLDocument): IXMLLiveSetDBType;
begin
  Result := Doc.GetDocBinding('LiveSetDB', TXMLLiveSetDBType, TargetNamespace) as IXMLLiveSetDBType;
end;

function LoadLiveSetDB(const FileName: WideString): IXMLLiveSetDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('LiveSetDB', TXMLLiveSetDBType, TargetNamespace) as IXMLLiveSetDBType;
end;

function NewLiveSetDB: IXMLLiveSetDBType;
begin
  Result := NewXMLDocument.GetDocBinding('LiveSetDB', TXMLLiveSetDBType, TargetNamespace) as IXMLLiveSetDBType;
end;

{ TXMLLiveSetDBType }

procedure TXMLLiveSetDBType.AfterConstruction;
begin
  RegisterChildNode('LiveSetTypes', TXMLLiveSetTypesType);
  RegisterChildNode('LiveSet', TXMLLiveSetType);
  FLiveSet := CreateCollection(TXMLLiveSetTypeList, IXMLLiveSetType, 'LiveSet') as IXMLLiveSetTypeList;
  inherited;
end;

function TXMLLiveSetDBType.Get_LiveSetTypes: IXMLLiveSetTypesType;
begin
  Result := ChildNodes['LiveSetTypes'] as IXMLLiveSetTypesType;
end;

function TXMLLiveSetDBType.Get_LiveSet: IXMLLiveSetTypeList;
begin
  Result := FLiveSet;
end;

{ TXMLLiveSetTypesType }

procedure TXMLLiveSetTypesType.AfterConstruction;
begin
  RegisterChildNode('LSType', TXMLLSType);
  ItemTag := 'LSType';
  ItemInterface := IXMLLSType;
  inherited;
end;

function TXMLLiveSetTypesType.Get_LSType(Index: Integer): IXMLLSType;
begin
  Result := List[Index] as IXMLLSType;
end;

function TXMLLiveSetTypesType.Add: IXMLLSType;
begin
  Result := AddItem(-1) as IXMLLSType;
end;

function TXMLLiveSetTypesType.Insert(const Index: Integer): IXMLLSType;
begin
  Result := AddItem(Index) as IXMLLSType;
end;

{ TXMLLSType }

function TXMLLSType.Get_Displayname: WideString;
begin
  Result := AttributeNodes['displayname'].Text;
end;

procedure TXMLLSType.Set_Displayname(Value: WideString);
begin
  SetAttribute('displayname', Value);
end;

{ TXMLLiveSetType }

procedure TXMLLiveSetType.AfterConstruction;
begin
  RegisterChildNode('TrackList', TXMLTrackListType);
  inherited;
end;

function TXMLLiveSetType.Get_Total_length: Integer;
begin
  Result := AttributeNodes['total_length'].NodeValue;
end;

procedure TXMLLiveSetType.Set_Total_length(Value: Integer);
begin
  SetAttribute('total_length', Value);
end;

function TXMLLiveSetType.Get_Artist: WideString;
begin
  Result := AttributeNodes['artist'].Text;
end;

procedure TXMLLiveSetType.Set_Artist(Value: WideString);
begin
  SetAttribute('artist', Value);
end;

function TXMLLiveSetType.Get_RadioShowID: WideString;
begin
  Result := AttributeNodes['RadioShowID'].Text;
end;

procedure TXMLLiveSetType.Set_RadioShowID(Value: WideString);
begin
  SetAttribute('RadioShowID', Value);
end;

function TXMLLiveSetType.Get_Global_bpm: Integer;
begin
  Result := AttributeNodes['global_bpm'].NodeValue;
end;

procedure TXMLLiveSetType.Set_Global_bpm(Value: Integer);
begin
  SetAttribute('global_bpm', Value);
end;

function TXMLLiveSetType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLLiveSetType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLLiveSetType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLLiveSetType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLLiveSetType.Get_PerformDate: WideString;
begin
  Result := AttributeNodes['PerformDate'].Text;
end;

procedure TXMLLiveSetType.Set_PerformDate(Value: WideString);
begin
  SetAttribute('PerformDate', Value);
end;

function TXMLLiveSetType.Get_VenueData: WideString;
begin
  Result := AttributeNodes['VenueData'].Text;
end;

procedure TXMLLiveSetType.Set_VenueData(Value: WideString);
begin
  SetAttribute('VenueData', Value);
end;

function TXMLLiveSetType.Get_TrackList: IXMLTrackListType;
begin
  Result := ChildNodes['TrackList'] as IXMLTrackListType;
end;

{ TXMLLiveSetTypeList }

function TXMLLiveSetTypeList.Add: IXMLLiveSetType;
begin
  Result := AddItem(-1) as IXMLLiveSetType;
end;

function TXMLLiveSetTypeList.Insert(const Index: Integer): IXMLLiveSetType;
begin
  Result := AddItem(Index) as IXMLLiveSetType;
end;
function TXMLLiveSetTypeList.Get_Item(Index: Integer): IXMLLiveSetType;
begin
  Result := List[Index] as IXMLLiveSetType;
end;

{ TXMLTrackListType }

procedure TXMLTrackListType.AfterConstruction;
begin
  RegisterChildNode('Track', TXMLTrackType);
  ItemTag := 'Track';
  ItemInterface := IXMLTrackType;
  inherited;
end;

function TXMLTrackListType.Get_Track(Index: Integer): IXMLTrackType;
begin
  Result := List[Index] as IXMLTrackType;
end;

function TXMLTrackListType.Add: IXMLTrackType;
begin
  Result := AddItem(-1) as IXMLTrackType;
end;

function TXMLTrackListType.Insert(const Index: Integer): IXMLTrackType;
begin
  Result := AddItem(Index) as IXMLTrackType;
end;

{ TXMLTrackType }

function TXMLTrackType.Get_Originalduration: Integer;
begin
  Result := AttributeNodes['originalduration'].NodeValue;
end;

procedure TXMLTrackType.Set_Originalduration(Value: Integer);
begin
  SetAttribute('originalduration', Value);
end;

function TXMLTrackType.Get_Playdurationpercentage: Integer;
begin
  Result := AttributeNodes['playdurationpercentage'].NodeValue;
end;

procedure TXMLTrackType.Set_Playdurationpercentage(Value: Integer);
begin
  SetAttribute('playdurationpercentage', Value);
end;

function TXMLTrackType.Get_Cdr: Boolean;
begin
  Result := AttributeNodes['cdr'].NodeValue;
end;

procedure TXMLTrackType.Set_Cdr(Value: Boolean);
begin
  SetAttribute('cdr', Value);
end;

function TXMLTrackType.Get_ReleaseUID: WideString;
begin
  Result := AttributeNodes['ReleaseUID'].Text;
end;

procedure TXMLTrackType.Set_ReleaseUID(Value: WideString);
begin
  SetAttribute('ReleaseUID', Value);
end;

function TXMLTrackType.Get_SongUID: WideString;
begin
  Result := AttributeNodes['SongUID'].Text;
end;

procedure TXMLTrackType.Set_SongUID(Value: WideString);
begin
  SetAttribute('SongUID', Value);
end;

function TXMLTrackType.Get_ExtraInfo: WideString;
begin
  Result := AttributeNodes['ExtraInfo'].Text;
end;

procedure TXMLTrackType.Set_ExtraInfo(Value: WideString);
begin
  SetAttribute('ExtraInfo', Value);
end;

function TXMLTrackType.Get_Recordlabel: WideString;
begin
  Result := AttributeNodes['recordlabel'].Text;
end;

procedure TXMLTrackType.Set_Recordlabel(Value: WideString);
begin
  SetAttribute('recordlabel', Value);
end;

function TXMLTrackType.Get_Transitionquality: Integer;
begin
  Result := AttributeNodes['transitionquality'].NodeValue;
end;

procedure TXMLTrackType.Set_Transitionquality(Value: Integer);
begin
  SetAttribute('transitionquality', Value);
end;

function TXMLTrackType.Get_Originalbpm: Integer;
begin
  Result := AttributeNodes['originalbpm'].NodeValue;
end;

procedure TXMLTrackType.Set_Originalbpm(Value: Integer);
begin
  SetAttribute('originalbpm', Value);
end;

end. 