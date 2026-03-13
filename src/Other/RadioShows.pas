
{****************************************************************************************}
{                                                                                        }
{                                    XML Data Binding                                    }
{                                                                                        }
{         Generated on: 24.6.2015 12:37:44                                               }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\RadioShows.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\RadioShows.xdb   }
{                                                                                        }
{****************************************************************************************}

unit RadioShows;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLRadioShowDBType = interface;
  IXMLRadioShowListType = interface;
  IXMLRadioShowType = interface;
  IXMLRadioShowTypeList = interface;
  IXMLAiringSettingsType = interface;
  IXMLValidGenresType = interface;
  IXMLAiringListType = interface;
  IXMLEpisodeType = interface;

{ IXMLRadioShowDBType }

  IXMLRadioShowDBType = interface(IXMLNodeCollection)
    ['{7B921A1D-9692-49E6-801D-D5A762130F02}']
    { Property Accessors }
    function Get_RadioShowList(Index: Integer): IXMLRadioShowListType;
    { Methods & Properties }
    function Add: IXMLRadioShowListType;
    function Insert(const Index: Integer): IXMLRadioShowListType;
    property RadioShowList[Index: Integer]: IXMLRadioShowListType read Get_RadioShowList; default;
  end;

{ IXMLRadioShowListType }

  IXMLRadioShowListType = interface(IXMLNodeCollection)
    ['{52C89286-EAD4-4489-A230-CBB0FC73489B}']
    { Property Accessors }
    function Get_Artist: WideString;
    function Get_RadioShow(Index: Integer): IXMLRadioShowType;
    procedure Set_Artist(Value: WideString);
    { Methods & Properties }
    function Add: IXMLRadioShowType;
    function Insert(const Index: Integer): IXMLRadioShowType;
    property Artist: WideString read Get_Artist write Set_Artist;
    property RadioShow[Index: Integer]: IXMLRadioShowType read Get_RadioShow; default;
  end;

{ IXMLRadioShowType }

  IXMLRadioShowType = interface(IXMLNode)
    ['{40BC749F-836E-41C3-98AD-E9B3AB638859}']
    { Property Accessors }
    function Get_ShowName: WideString;
    function Get_Description: WideString;
    function Get_UniqueID: WideString;
    function Get_AiringSettings: IXMLAiringSettingsType;
    procedure Set_ShowName(Value: WideString);
    procedure Set_Description(Value: WideString);
    procedure Set_UniqueID(Value: WideString);
    { Methods & Properties }
    property ShowName: WideString read Get_ShowName write Set_ShowName;
    property Description: WideString read Get_Description write Set_Description;
    property UniqueID: WideString read Get_UniqueID write Set_UniqueID;
    property AiringSettings: IXMLAiringSettingsType read Get_AiringSettings;
  end;

{ IXMLRadioShowTypeList }

  IXMLRadioShowTypeList = interface(IXMLNodeCollection)
    ['{B2B72E10-C04D-4D8C-A1C2-B93509C62343}']
    { Methods & Properties }
    function Add: IXMLRadioShowType;
    function Insert(const Index: Integer): IXMLRadioShowType;
    function Get_Item(Index: Integer): IXMLRadioShowType;
    property Items[Index: Integer]: IXMLRadioShowType read Get_Item; default;
  end;

{ IXMLAiringSettingsType }

  IXMLAiringSettingsType = interface(IXMLNode)
    ['{2270F166-83B8-4A81-81B3-FCA2546AE874}']
    { Property Accessors }
    function Get_AiringPeriod: Integer;
    function Get_Channel: WideString;
    function Get_Weekday: WideString;
    function Get_FirstShow: WideString;
    function Get_LastShow: WideString;
    function Get_EpisodeLength: Integer;
    function Get_ValidGenres: IXMLValidGenresType;
    function Get_AiringList: IXMLAiringListType;
    procedure Set_AiringPeriod(Value: Integer);
    procedure Set_Channel(Value: WideString);
    procedure Set_Weekday(Value: WideString);
    procedure Set_FirstShow(Value: WideString);
    procedure Set_LastShow(Value: WideString);
    procedure Set_EpisodeLength(Value: Integer);
    { Methods & Properties }
    property AiringPeriod: Integer read Get_AiringPeriod write Set_AiringPeriod;
    property Channel: WideString read Get_Channel write Set_Channel;
    property Weekday: WideString read Get_Weekday write Set_Weekday;
    property FirstShow: WideString read Get_FirstShow write Set_FirstShow;
    property LastShow: WideString read Get_LastShow write Set_LastShow;
    property EpisodeLength: Integer read Get_EpisodeLength write Set_EpisodeLength;
    property ValidGenres: IXMLValidGenresType read Get_ValidGenres;
    property AiringList: IXMLAiringListType read Get_AiringList;
  end;

{ IXMLValidGenresType }

  IXMLValidGenresType = interface(IXMLNodeCollection)
    ['{C201E5B1-7FED-4B31-A276-8BBBE4564943}']
    { Property Accessors }
    function Get_ValidGenre(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const ValidGenre: WideString): IXMLNode;
    function Insert(const Index: Integer; const ValidGenre: WideString): IXMLNode;
    property ValidGenre[Index: Integer]: WideString read Get_ValidGenre; default;
  end;

{ IXMLAiringListType }

  IXMLAiringListType = interface(IXMLNodeCollection)
    ['{8BE4A8CB-1FC5-4DCF-8996-A39F668B2592}']
    { Property Accessors }
    function Get_Episode(Index: Integer): IXMLEpisodeType;
    { Methods & Properties }
    function Add: IXMLEpisodeType;
    function Insert(const Index: Integer): IXMLEpisodeType;
    property Episode[Index: Integer]: IXMLEpisodeType read Get_Episode; default;
  end;

{ IXMLEpisodeType }

  IXMLEpisodeType = interface(IXMLNode)
    ['{562F2ED0-C5EB-46E0-8068-B967D09B02C4}']
    { Property Accessors }
    function Get_Num: Integer;
    function Get_Lengthoverride: Integer;
    function Get_Title: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Lengthoverride(Value: Integer);
    procedure Set_Title(Value: WideString);
    { Methods & Properties }
    property Num: Integer read Get_Num write Set_Num;
    property Lengthoverride: Integer read Get_Lengthoverride write Set_Lengthoverride;
    property Title: WideString read Get_Title write Set_Title;
  end;

{ Forward Decls }

  TXMLRadioShowDBType = class;
  TXMLRadioShowListType = class;
  TXMLRadioShowType = class;
  TXMLRadioShowTypeList = class;
  TXMLAiringSettingsType = class;
  TXMLValidGenresType = class;
  TXMLAiringListType = class;
  TXMLEpisodeType = class;

{ TXMLRadioShowDBType }

  TXMLRadioShowDBType = class(TXMLNodeCollection, IXMLRadioShowDBType)
  protected
    { IXMLRadioShowDBType }
    function Get_RadioShowList(Index: Integer): IXMLRadioShowListType;
    function Add: IXMLRadioShowListType;
    function Insert(const Index: Integer): IXMLRadioShowListType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRadioShowListType }

  TXMLRadioShowListType = class(TXMLNodeCollection, IXMLRadioShowListType)
  protected
    { IXMLRadioShowListType }
    function Get_Artist: WideString;
    function Get_RadioShow(Index: Integer): IXMLRadioShowType;
    procedure Set_Artist(Value: WideString);
    function Add: IXMLRadioShowType;
    function Insert(const Index: Integer): IXMLRadioShowType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRadioShowType }

  TXMLRadioShowType = class(TXMLNode, IXMLRadioShowType)
  protected
    { IXMLRadioShowType }
    function Get_ShowName: WideString;
    function Get_Description: WideString;
    function Get_UniqueID: WideString;
    function Get_AiringSettings: IXMLAiringSettingsType;
    procedure Set_ShowName(Value: WideString);
    procedure Set_Description(Value: WideString);
    procedure Set_UniqueID(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRadioShowTypeList }

  TXMLRadioShowTypeList = class(TXMLNodeCollection, IXMLRadioShowTypeList)
  protected
    { IXMLRadioShowTypeList }
    function Add: IXMLRadioShowType;
    function Insert(const Index: Integer): IXMLRadioShowType;
    function Get_Item(Index: Integer): IXMLRadioShowType;
  end;

{ TXMLAiringSettingsType }

  TXMLAiringSettingsType = class(TXMLNode, IXMLAiringSettingsType)
  protected
    { IXMLAiringSettingsType }
    function Get_AiringPeriod: Integer;
    function Get_Channel: WideString;
    function Get_Weekday: WideString;
    function Get_FirstShow: WideString;
    function Get_LastShow: WideString;
    function Get_EpisodeLength: Integer;
    function Get_ValidGenres: IXMLValidGenresType;
    function Get_AiringList: IXMLAiringListType;
    procedure Set_AiringPeriod(Value: Integer);
    procedure Set_Channel(Value: WideString);
    procedure Set_Weekday(Value: WideString);
    procedure Set_FirstShow(Value: WideString);
    procedure Set_LastShow(Value: WideString);
    procedure Set_EpisodeLength(Value: Integer);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLValidGenresType }

  TXMLValidGenresType = class(TXMLNodeCollection, IXMLValidGenresType)
  protected
    { IXMLValidGenresType }
    function Get_ValidGenre(Index: Integer): WideString;
    function Add(const ValidGenre: WideString): IXMLNode;
    function Insert(const Index: Integer; const ValidGenre: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLAiringListType }

  TXMLAiringListType = class(TXMLNodeCollection, IXMLAiringListType)
  protected
    { IXMLAiringListType }
    function Get_Episode(Index: Integer): IXMLEpisodeType;
    function Add: IXMLEpisodeType;
    function Insert(const Index: Integer): IXMLEpisodeType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLEpisodeType }

  TXMLEpisodeType = class(TXMLNode, IXMLEpisodeType)
  protected
    { IXMLEpisodeType }
    function Get_Num: Integer;
    function Get_Lengthoverride: Integer;
    function Get_Title: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Lengthoverride(Value: Integer);
    procedure Set_Title(Value: WideString);
  end;

{ Global Functions }

function GetRadioShowDB(Doc: IXMLDocument): IXMLRadioShowDBType;
function LoadRadioShowDB(const FileName: WideString): IXMLRadioShowDBType;
function NewRadioShowDB: IXMLRadioShowDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetRadioShowDB(Doc: IXMLDocument): IXMLRadioShowDBType;
begin
  Result := Doc.GetDocBinding('RadioShowDB', TXMLRadioShowDBType, TargetNamespace) as IXMLRadioShowDBType;
end;

function LoadRadioShowDB(const FileName: WideString): IXMLRadioShowDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('RadioShowDB', TXMLRadioShowDBType, TargetNamespace) as IXMLRadioShowDBType;
end;

function NewRadioShowDB: IXMLRadioShowDBType;
begin
  Result := NewXMLDocument.GetDocBinding('RadioShowDB', TXMLRadioShowDBType, TargetNamespace) as IXMLRadioShowDBType;
end;

{ TXMLRadioShowDBType }

procedure TXMLRadioShowDBType.AfterConstruction;
begin
  RegisterChildNode('RadioShowList', TXMLRadioShowListType);
  ItemTag := 'RadioShowList';
  ItemInterface := IXMLRadioShowListType;
  inherited;
end;

function TXMLRadioShowDBType.Get_RadioShowList(Index: Integer): IXMLRadioShowListType;
begin
  Result := List[Index] as IXMLRadioShowListType;
end;

function TXMLRadioShowDBType.Add: IXMLRadioShowListType;
begin
  Result := AddItem(-1) as IXMLRadioShowListType;
end;

function TXMLRadioShowDBType.Insert(const Index: Integer): IXMLRadioShowListType;
begin
  Result := AddItem(Index) as IXMLRadioShowListType;
end;

{ TXMLRadioShowListType }

procedure TXMLRadioShowListType.AfterConstruction;
begin
  RegisterChildNode('RadioShow', TXMLRadioShowType);
  ItemTag := 'RadioShow';
  ItemInterface := IXMLRadioShowType;
  inherited;
end;

function TXMLRadioShowListType.Get_Artist: WideString;
begin
  Result := AttributeNodes['Artist'].Text;
end;

procedure TXMLRadioShowListType.Set_Artist(Value: WideString);
begin
  SetAttribute('Artist', Value);
end;

function TXMLRadioShowListType.Get_RadioShow(Index: Integer): IXMLRadioShowType;
begin
  Result := List[Index] as IXMLRadioShowType;
end;

function TXMLRadioShowListType.Add: IXMLRadioShowType;
begin
  Result := AddItem(-1) as IXMLRadioShowType;
end;

function TXMLRadioShowListType.Insert(const Index: Integer): IXMLRadioShowType;
begin
  Result := AddItem(Index) as IXMLRadioShowType;
end;

{ TXMLRadioShowType }

procedure TXMLRadioShowType.AfterConstruction;
begin
  RegisterChildNode('AiringSettings', TXMLAiringSettingsType);
  inherited;
end;

function TXMLRadioShowType.Get_ShowName: WideString;
begin
  Result := ChildNodes['ShowName'].Text;
end;

procedure TXMLRadioShowType.Set_ShowName(Value: WideString);
begin
  ChildNodes['ShowName'].NodeValue := Value;
end;

function TXMLRadioShowType.Get_Description: WideString;
begin
  Result := ChildNodes['Description'].Text;
end;

procedure TXMLRadioShowType.Set_Description(Value: WideString);
begin
  ChildNodes['Description'].NodeValue := Value;
end;

function TXMLRadioShowType.Get_UniqueID: WideString;
begin
  Result := ChildNodes['UniqueID'].Text;
end;

procedure TXMLRadioShowType.Set_UniqueID(Value: WideString);
begin
  ChildNodes['UniqueID'].NodeValue := Value;
end;

function TXMLRadioShowType.Get_AiringSettings: IXMLAiringSettingsType;
begin
  Result := ChildNodes['AiringSettings'] as IXMLAiringSettingsType;
end;

{ TXMLRadioShowTypeList }

function TXMLRadioShowTypeList.Add: IXMLRadioShowType;
begin
  Result := AddItem(-1) as IXMLRadioShowType;
end;

function TXMLRadioShowTypeList.Insert(const Index: Integer): IXMLRadioShowType;
begin
  Result := AddItem(Index) as IXMLRadioShowType;
end;
function TXMLRadioShowTypeList.Get_Item(Index: Integer): IXMLRadioShowType;
begin
  Result := List[Index] as IXMLRadioShowType;
end;

{ TXMLAiringSettingsType }

procedure TXMLAiringSettingsType.AfterConstruction;
begin
  RegisterChildNode('ValidGenres', TXMLValidGenresType);
  RegisterChildNode('AiringList', TXMLAiringListType);
  inherited;
end;

function TXMLAiringSettingsType.Get_AiringPeriod: Integer;
begin
  Result := ChildNodes['AiringPeriod'].NodeValue;
end;

procedure TXMLAiringSettingsType.Set_AiringPeriod(Value: Integer);
begin
  ChildNodes['AiringPeriod'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_Channel: WideString;
begin
  Result := ChildNodes['Channel'].Text;
end;

procedure TXMLAiringSettingsType.Set_Channel(Value: WideString);
begin
  ChildNodes['Channel'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_Weekday: WideString;
begin
  Result := ChildNodes['Weekday'].Text;
end;

procedure TXMLAiringSettingsType.Set_Weekday(Value: WideString);
begin
  ChildNodes['Weekday'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_FirstShow: WideString;
begin
  Result := ChildNodes['FirstShow'].Text;
end;

procedure TXMLAiringSettingsType.Set_FirstShow(Value: WideString);
begin
  ChildNodes['FirstShow'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_LastShow: WideString;
begin
  Result := ChildNodes['LastShow'].Text;
end;

procedure TXMLAiringSettingsType.Set_LastShow(Value: WideString);
begin
  ChildNodes['LastShow'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_EpisodeLength: Integer;
begin
  Result := ChildNodes['EpisodeLength'].NodeValue;
end;

procedure TXMLAiringSettingsType.Set_EpisodeLength(Value: Integer);
begin
  ChildNodes['EpisodeLength'].NodeValue := Value;
end;

function TXMLAiringSettingsType.Get_ValidGenres: IXMLValidGenresType;
begin
  Result := ChildNodes['ValidGenres'] as IXMLValidGenresType;
end;

function TXMLAiringSettingsType.Get_AiringList: IXMLAiringListType;
begin
  Result := ChildNodes['AiringList'] as IXMLAiringListType;
end;

{ TXMLValidGenresType }

procedure TXMLValidGenresType.AfterConstruction;
begin
  ItemTag := 'ValidGenre';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLValidGenresType.Get_ValidGenre(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLValidGenresType.Add(const ValidGenre: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := ValidGenre;
end;

function TXMLValidGenresType.Insert(const Index: Integer; const ValidGenre: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := ValidGenre;
end;

{ TXMLAiringListType }

procedure TXMLAiringListType.AfterConstruction;
begin
  RegisterChildNode('Episode', TXMLEpisodeType);
  ItemTag := 'Episode';
  ItemInterface := IXMLEpisodeType;
  inherited;
end;

function TXMLAiringListType.Get_Episode(Index: Integer): IXMLEpisodeType;
begin
  Result := List[Index] as IXMLEpisodeType;
end;

function TXMLAiringListType.Add: IXMLEpisodeType;
begin
  Result := AddItem(-1) as IXMLEpisodeType;
end;

function TXMLAiringListType.Insert(const Index: Integer): IXMLEpisodeType;
begin
  Result := AddItem(Index) as IXMLEpisodeType;
end;

{ TXMLEpisodeType }

function TXMLEpisodeType.Get_Num: Integer;
begin
  Result := AttributeNodes['num'].NodeValue;
end;

procedure TXMLEpisodeType.Set_Num(Value: Integer);
begin
  SetAttribute('num', Value);
end;

function TXMLEpisodeType.Get_Lengthoverride: Integer;
begin
  Result := AttributeNodes['lengthoverride'].NodeValue;
end;

procedure TXMLEpisodeType.Set_Lengthoverride(Value: Integer);
begin
  SetAttribute('lengthoverride', Value);
end;

function TXMLEpisodeType.Get_Title: WideString;
begin
  Result := AttributeNodes['title'].Text;
end;

procedure TXMLEpisodeType.Set_Title(Value: WideString);
begin
  SetAttribute('title', Value);
end;

end. 