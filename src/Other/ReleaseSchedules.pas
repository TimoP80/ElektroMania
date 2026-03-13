
{**********************************************************************************************}
{                                                                                              }
{                                       XML Data Binding                                       }
{                                                                                              }
{         Generated on: 23.2.2014 4:43:41                                                      }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\ReleaseSchedules.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\ReleaseSchedules.xdb   }
{                                                                                              }
{**********************************************************************************************}

unit ReleaseSchedules;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLReleaseScheduleDBType = interface;
  IXMLScheduleType = interface;
  IXMLGenReleaseType = interface;
  IXMLDiscInfoType = interface;
  IXMLInfoEntryType = interface;

{ IXMLReleaseScheduleDBType }

  IXMLReleaseScheduleDBType = interface(IXMLNodeCollection)
    ['{2C27F24F-4BBE-4D0C-98E2-E2F14C433F46}']
    { Property Accessors }
    function Get_Schedule(Index: Integer): IXMLScheduleType;
    { Methods & Properties }
    function Add: IXMLScheduleType;
    function Insert(const Index: Integer): IXMLScheduleType;
    property Schedule[Index: Integer]: IXMLScheduleType read Get_Schedule; default;
  end;

{ IXMLScheduleType }

  IXMLScheduleType = interface(IXMLNodeCollection)
    ['{DA9B115A-FCE6-4B4A-83BF-455DE1E13527}']
    { Property Accessors }
    function Get_Label_: WideString;
    function Get_GenRelease(Index: Integer): IXMLGenReleaseType;
    procedure Set_Label_(Value: WideString);
    { Methods & Properties }
    function Add: IXMLGenReleaseType;
    function Insert(const Index: Integer): IXMLGenReleaseType;
    property Label_: WideString read Get_Label_ write Set_Label_;
    property GenRelease[Index: Integer]: IXMLGenReleaseType read Get_GenRelease; default;
  end;

{ IXMLGenReleaseType }

  IXMLGenReleaseType = interface(IXMLNode)
    ['{EBF8988B-9CD2-4A42-9B5D-64194F494E54}']
    { Property Accessors }
    function Get_Labelsamplerflag: Boolean;
    function Get_Rlstype: WideString;
    function Get_Date: WideString;
    function Get_Nameoverride: WideString;
    function Get_Mintracks: Integer;
    function Get_Maxtracks: Integer;
    function Get_Max_exclusives: Integer;
    function Get_Promoonlyflag: Boolean;
    function Get_ReleaseDateMinDays: Integer;
    function Get_ReleaseDateMaxDays: Integer;
    function Get_Formatoverride: WideString;
    function Get_CoverImageFront: WideString;
    function Get_CoverImageBack: WideString;
    function Get_IsTriggered: Boolean;
    function Get_Disccount: Integer;
    function Get_Generatemixedcompilation: Boolean;
    function Get_HypeText: WideString;
    function Get_DiscInfo: IXMLDiscInfoType;
    procedure Set_Labelsamplerflag(Value: Boolean);
    procedure Set_Rlstype(Value: WideString);
    procedure Set_Date(Value: WideString);
    procedure Set_Nameoverride(Value: WideString);
    procedure Set_Mintracks(Value: Integer);
    procedure Set_Maxtracks(Value: Integer);
    procedure Set_Max_exclusives(Value: Integer);
    procedure Set_Promoonlyflag(Value: Boolean);
    procedure Set_ReleaseDateMinDays(Value: Integer);
    procedure Set_ReleaseDateMaxDays(Value: Integer);
    procedure Set_Formatoverride(Value: WideString);
    procedure Set_CoverImageFront(Value: WideString);
    procedure Set_CoverImageBack(Value: WideString);
    procedure Set_IsTriggered(Value: Boolean);
    procedure Set_Disccount(Value: Integer);
    procedure Set_Generatemixedcompilation(Value: Boolean);
    procedure Set_HypeText(Value: WideString);
    { Methods & Properties }
    property Labelsamplerflag: Boolean read Get_Labelsamplerflag write Set_Labelsamplerflag;
    property Rlstype: WideString read Get_Rlstype write Set_Rlstype;
    property Date: WideString read Get_Date write Set_Date;
    property Nameoverride: WideString read Get_Nameoverride write Set_Nameoverride;
    property Mintracks: Integer read Get_Mintracks write Set_Mintracks;
    property Maxtracks: Integer read Get_Maxtracks write Set_Maxtracks;
    property Max_exclusives: Integer read Get_Max_exclusives write Set_Max_exclusives;
    property Promoonlyflag: Boolean read Get_Promoonlyflag write Set_Promoonlyflag;
    property ReleaseDateMinDays: Integer read Get_ReleaseDateMinDays write Set_ReleaseDateMinDays;
    property ReleaseDateMaxDays: Integer read Get_ReleaseDateMaxDays write Set_ReleaseDateMaxDays;
    property Formatoverride: WideString read Get_Formatoverride write Set_Formatoverride;
    property CoverImageFront: WideString read Get_CoverImageFront write Set_CoverImageFront;
    property CoverImageBack: WideString read Get_CoverImageBack write Set_CoverImageBack;
    property IsTriggered: Boolean read Get_IsTriggered write Set_IsTriggered;
    property Disccount: Integer read Get_Disccount write Set_Disccount;
    property Generatemixedcompilation: Boolean read Get_Generatemixedcompilation write Set_Generatemixedcompilation;
    property HypeText: WideString read Get_HypeText write Set_HypeText;
    property DiscInfo: IXMLDiscInfoType read Get_DiscInfo;
  end;

{ IXMLDiscInfoType }

  IXMLDiscInfoType = interface(IXMLNodeCollection)
    ['{AD31EDB1-C2BD-45E9-8138-40B66476CD17}']
    { Property Accessors }
    function Get_InfoEntry(Index: Integer): IXMLInfoEntryType;
    { Methods & Properties }
    function Add: IXMLInfoEntryType;
    function Insert(const Index: Integer): IXMLInfoEntryType;
    property InfoEntry[Index: Integer]: IXMLInfoEntryType read Get_InfoEntry; default;
  end;

{ IXMLInfoEntryType }

  IXMLInfoEntryType = interface(IXMLNode)
    ['{E3FB705E-9B90-4379-9829-846526BFE65E}']
    { Property Accessors }
    function Get_Disc: Integer;
    function Get_Band: WideString;
    procedure Set_Disc(Value: Integer);
    procedure Set_Band(Value: WideString);
    { Methods & Properties }
    property Disc: Integer read Get_Disc write Set_Disc;
    property Band: WideString read Get_Band write Set_Band;
  end;

{ Forward Decls }

  TXMLReleaseScheduleDBType = class;
  TXMLScheduleType = class;
  TXMLGenReleaseType = class;
  TXMLDiscInfoType = class;
  TXMLInfoEntryType = class;

{ TXMLReleaseScheduleDBType }

  TXMLReleaseScheduleDBType = class(TXMLNodeCollection, IXMLReleaseScheduleDBType)
  protected
    { IXMLReleaseScheduleDBType }
    function Get_Schedule(Index: Integer): IXMLScheduleType;
    function Add: IXMLScheduleType;
    function Insert(const Index: Integer): IXMLScheduleType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLScheduleType }

  TXMLScheduleType = class(TXMLNodeCollection, IXMLScheduleType)
  protected
    { IXMLScheduleType }
    function Get_Label_: WideString;
    function Get_GenRelease(Index: Integer): IXMLGenReleaseType;
    procedure Set_Label_(Value: WideString);
    function Add: IXMLGenReleaseType;
    function Insert(const Index: Integer): IXMLGenReleaseType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGenReleaseType }

  TXMLGenReleaseType = class(TXMLNode, IXMLGenReleaseType)
  protected
    { IXMLGenReleaseType }
    function Get_Labelsamplerflag: Boolean;
    function Get_Rlstype: WideString;
    function Get_Date: WideString;
    function Get_Nameoverride: WideString;
    function Get_Mintracks: Integer;
    function Get_Maxtracks: Integer;
    function Get_Max_exclusives: Integer;
    function Get_Promoonlyflag: Boolean;
    function Get_ReleaseDateMinDays: Integer;
    function Get_ReleaseDateMaxDays: Integer;
    function Get_Formatoverride: WideString;
    function Get_CoverImageFront: WideString;
    function Get_CoverImageBack: WideString;
    function Get_IsTriggered: Boolean;
    function Get_Disccount: Integer;
    function Get_Generatemixedcompilation: Boolean;
    function Get_HypeText: WideString;
    function Get_DiscInfo: IXMLDiscInfoType;
    procedure Set_Labelsamplerflag(Value: Boolean);
    procedure Set_Rlstype(Value: WideString);
    procedure Set_Date(Value: WideString);
    procedure Set_Nameoverride(Value: WideString);
    procedure Set_Mintracks(Value: Integer);
    procedure Set_Maxtracks(Value: Integer);
    procedure Set_Max_exclusives(Value: Integer);
    procedure Set_Promoonlyflag(Value: Boolean);
    procedure Set_ReleaseDateMinDays(Value: Integer);
    procedure Set_ReleaseDateMaxDays(Value: Integer);
    procedure Set_Formatoverride(Value: WideString);
    procedure Set_CoverImageFront(Value: WideString);
    procedure Set_CoverImageBack(Value: WideString);
    procedure Set_IsTriggered(Value: Boolean);
    procedure Set_Disccount(Value: Integer);
    procedure Set_Generatemixedcompilation(Value: Boolean);
    procedure Set_HypeText(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDiscInfoType }

  TXMLDiscInfoType = class(TXMLNodeCollection, IXMLDiscInfoType)
  protected
    { IXMLDiscInfoType }
    function Get_InfoEntry(Index: Integer): IXMLInfoEntryType;
    function Add: IXMLInfoEntryType;
    function Insert(const Index: Integer): IXMLInfoEntryType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLInfoEntryType }

  TXMLInfoEntryType = class(TXMLNode, IXMLInfoEntryType)
  protected
    { IXMLInfoEntryType }
    function Get_Disc: Integer;
    function Get_Band: WideString;
    procedure Set_Disc(Value: Integer);
    procedure Set_Band(Value: WideString);
  end;

{ Global Functions }

function GetReleaseScheduleDB(Doc: IXMLDocument): IXMLReleaseScheduleDBType;
function LoadReleaseScheduleDB(const FileName: WideString): IXMLReleaseScheduleDBType;
function NewReleaseScheduleDB: IXMLReleaseScheduleDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetReleaseScheduleDB(Doc: IXMLDocument): IXMLReleaseScheduleDBType;
begin
  Result := Doc.GetDocBinding('ReleaseScheduleDB', TXMLReleaseScheduleDBType, TargetNamespace) as IXMLReleaseScheduleDBType;
end;

function LoadReleaseScheduleDB(const FileName: WideString): IXMLReleaseScheduleDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ReleaseScheduleDB', TXMLReleaseScheduleDBType, TargetNamespace) as IXMLReleaseScheduleDBType;
end;

function NewReleaseScheduleDB: IXMLReleaseScheduleDBType;
begin
  Result := NewXMLDocument.GetDocBinding('ReleaseScheduleDB', TXMLReleaseScheduleDBType, TargetNamespace) as IXMLReleaseScheduleDBType;
end;

{ TXMLReleaseScheduleDBType }

procedure TXMLReleaseScheduleDBType.AfterConstruction;
begin
  RegisterChildNode('Schedule', TXMLScheduleType);
  ItemTag := 'Schedule';
  ItemInterface := IXMLScheduleType;
  inherited;
end;

function TXMLReleaseScheduleDBType.Get_Schedule(Index: Integer): IXMLScheduleType;
begin
  Result := List[Index] as IXMLScheduleType;
end;

function TXMLReleaseScheduleDBType.Add: IXMLScheduleType;
begin
  Result := AddItem(-1) as IXMLScheduleType;
end;

function TXMLReleaseScheduleDBType.Insert(const Index: Integer): IXMLScheduleType;
begin
  Result := AddItem(Index) as IXMLScheduleType;
end;

{ TXMLScheduleType }

procedure TXMLScheduleType.AfterConstruction;
begin
  RegisterChildNode('GenRelease', TXMLGenReleaseType);
  ItemTag := 'GenRelease';
  ItemInterface := IXMLGenReleaseType;
  inherited;
end;

function TXMLScheduleType.Get_Label_: WideString;
begin
  Result := AttributeNodes['label'].Text;
end;

procedure TXMLScheduleType.Set_Label_(Value: WideString);
begin
  SetAttribute('label', Value);
end;

function TXMLScheduleType.Get_GenRelease(Index: Integer): IXMLGenReleaseType;
begin
  Result := List[Index] as IXMLGenReleaseType;
end;

function TXMLScheduleType.Add: IXMLGenReleaseType;
begin
  Result := AddItem(-1) as IXMLGenReleaseType;
end;

function TXMLScheduleType.Insert(const Index: Integer): IXMLGenReleaseType;
begin
  Result := AddItem(Index) as IXMLGenReleaseType;
end;

{ TXMLGenReleaseType }

procedure TXMLGenReleaseType.AfterConstruction;
begin
  RegisterChildNode('DiscInfo', TXMLDiscInfoType);
  inherited;
end;

function TXMLGenReleaseType.Get_Labelsamplerflag: Boolean;
begin
  Result := AttributeNodes['labelsamplerflag'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Labelsamplerflag(Value: Boolean);
begin
  SetAttribute('labelsamplerflag', Value);
end;

function TXMLGenReleaseType.Get_Rlstype: WideString;
begin
  Result := AttributeNodes['rlstype'].Text;
end;

procedure TXMLGenReleaseType.Set_Rlstype(Value: WideString);
begin
  SetAttribute('rlstype', Value);
end;

function TXMLGenReleaseType.Get_Date: WideString;
begin
  Result := AttributeNodes['date'].Text;
end;

procedure TXMLGenReleaseType.Set_Date(Value: WideString);
begin
  SetAttribute('date', Value);
end;

function TXMLGenReleaseType.Get_Nameoverride: WideString;
begin
  Result := AttributeNodes['nameoverride'].Text;
end;

procedure TXMLGenReleaseType.Set_Nameoverride(Value: WideString);
begin
  SetAttribute('nameoverride', Value);
end;

function TXMLGenReleaseType.Get_Mintracks: Integer;
begin
  Result := AttributeNodes['mintracks'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Mintracks(Value: Integer);
begin
  SetAttribute('mintracks', Value);
end;

function TXMLGenReleaseType.Get_Maxtracks: Integer;
begin
  Result := AttributeNodes['maxtracks'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Maxtracks(Value: Integer);
begin
  SetAttribute('maxtracks', Value);
end;

function TXMLGenReleaseType.Get_Max_exclusives: Integer;
begin
  Result := AttributeNodes['max_exclusives'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Max_exclusives(Value: Integer);
begin
  SetAttribute('max_exclusives', Value);
end;

function TXMLGenReleaseType.Get_Promoonlyflag: Boolean;
begin
  Result := AttributeNodes['promoonlyflag'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Promoonlyflag(Value: Boolean);
begin
  SetAttribute('promoonlyflag', Value);
end;

function TXMLGenReleaseType.Get_ReleaseDateMinDays: Integer;
begin
  Result := AttributeNodes['ReleaseDateMinDays'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_ReleaseDateMinDays(Value: Integer);
begin
  SetAttribute('ReleaseDateMinDays', Value);
end;

function TXMLGenReleaseType.Get_ReleaseDateMaxDays: Integer;
begin
  Result := AttributeNodes['ReleaseDateMaxDays'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_ReleaseDateMaxDays(Value: Integer);
begin
  SetAttribute('ReleaseDateMaxDays', Value);
end;

function TXMLGenReleaseType.Get_Formatoverride: WideString;
begin
  Result := AttributeNodes['formatoverride'].Text;
end;

procedure TXMLGenReleaseType.Set_Formatoverride(Value: WideString);
begin
  SetAttribute('formatoverride', Value);
end;

function TXMLGenReleaseType.Get_CoverImageFront: WideString;
begin
  Result := AttributeNodes['CoverImageFront'].Text;
end;

procedure TXMLGenReleaseType.Set_CoverImageFront(Value: WideString);
begin
  SetAttribute('CoverImageFront', Value);
end;

function TXMLGenReleaseType.Get_CoverImageBack: WideString;
begin
  Result := AttributeNodes['CoverImageBack'].Text;
end;

procedure TXMLGenReleaseType.Set_CoverImageBack(Value: WideString);
begin
  SetAttribute('CoverImageBack', Value);
end;

function TXMLGenReleaseType.Get_IsTriggered: Boolean;
begin
  Result := AttributeNodes['IsTriggered'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_IsTriggered(Value: Boolean);
begin
  SetAttribute('IsTriggered', Value);
end;

function TXMLGenReleaseType.Get_Disccount: Integer;
begin
  Result := AttributeNodes['disccount'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Disccount(Value: Integer);
begin
  SetAttribute('disccount', Value);
end;

function TXMLGenReleaseType.Get_Generatemixedcompilation: Boolean;
begin
  Result := AttributeNodes['generatemixedcompilation'].NodeValue;
end;

procedure TXMLGenReleaseType.Set_Generatemixedcompilation(Value: Boolean);
begin
  SetAttribute('generatemixedcompilation', Value);
end;

function TXMLGenReleaseType.Get_HypeText: WideString;
begin
  Result := ChildNodes['HypeText'].Text;
end;

procedure TXMLGenReleaseType.Set_HypeText(Value: WideString);
begin
  ChildNodes['HypeText'].NodeValue := Value;
end;

function TXMLGenReleaseType.Get_DiscInfo: IXMLDiscInfoType;
begin
  Result := ChildNodes['DiscInfo'] as IXMLDiscInfoType;
end;

{ TXMLDiscInfoType }

procedure TXMLDiscInfoType.AfterConstruction;
begin
  RegisterChildNode('InfoEntry', TXMLInfoEntryType);
  ItemTag := 'InfoEntry';
  ItemInterface := IXMLInfoEntryType;
  inherited;
end;

function TXMLDiscInfoType.Get_InfoEntry(Index: Integer): IXMLInfoEntryType;
begin
  Result := List[Index] as IXMLInfoEntryType;
end;

function TXMLDiscInfoType.Add: IXMLInfoEntryType;
begin
  Result := AddItem(-1) as IXMLInfoEntryType;
end;

function TXMLDiscInfoType.Insert(const Index: Integer): IXMLInfoEntryType;
begin
  Result := AddItem(Index) as IXMLInfoEntryType;
end;

{ TXMLInfoEntryType }

function TXMLInfoEntryType.Get_Disc: Integer;
begin
  Result := AttributeNodes['disc'].NodeValue;
end;

procedure TXMLInfoEntryType.Set_Disc(Value: Integer);
begin
  SetAttribute('disc', Value);
end;

function TXMLInfoEntryType.Get_Band: WideString;
begin
  Result := AttributeNodes['band'].Text;
end;

procedure TXMLInfoEntryType.Set_Band(Value: WideString);
begin
  SetAttribute('band', Value);
end;

end. 