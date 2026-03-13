
{****************************************************************}
{                                                                }
{                        XML Data Binding                        }
{                                                                }
{         Generated on: 6.11.2009 1:37:17                        }
{       Generated from: C:\CodeProjects\DiscoGSSearchQuery.xml   }
{   Settings stored in: C:\CodeProjects\DiscoGSSearchQuery.xdb   }
{                                                                }
{****************************************************************}

unit DiscoGSSearchQuery;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;
                       
type

{ Forward Decls }

  IXMLRespType = interface;
  IXMLExactresultsType = interface;
  IXMLResultType = interface;
  IXMLResultTypeList = interface;
  IXMLSearchresultsType = interface;

{ IXMLRespType }

  IXMLRespType = interface(IXMLNode)
    ['{BCBC8D73-F976-46B7-924C-F67953C5EF10}']
    { Property Accessors }
    function Get_Requests: Integer;
    function Get_Stat: WideString;
    function Get_Version: WideString;
    function Get_Exactresults: IXMLExactresultsType;
    function Get_Searchresults: IXMLSearchresultsType;
    procedure Set_Requests(Value: Integer);
    procedure Set_Stat(Value: WideString);
    procedure Set_Version(Value: WideString);
    { Methods & Properties }
    property Requests: Integer read Get_Requests write Set_Requests;
    property Stat: WideString read Get_Stat write Set_Stat;
    property Version: WideString read Get_Version write Set_Version;
    property Exactresults: IXMLExactresultsType read Get_Exactresults;
    property Searchresults: IXMLSearchresultsType read Get_Searchresults;
  end;

{ IXMLExactresultsType }

  IXMLExactresultsType = interface(IXMLNodeCollection)
    ['{547DE3D5-3B9C-41D4-B8FE-939650022DAC}']
    { Property Accessors }
    function Get_Result(Index: Integer): IXMLResultType;
    { Methods & Properties }
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
    property Result[Index: Integer]: IXMLResultType read Get_Result; default;
  end;

{ IXMLResultType }

  IXMLResultType = interface(IXMLNode)
    ['{708D83D9-C7FB-4EDD-94E3-40E60A4766F8}']
    { Property Accessors }
    function Get_Num: Integer;
    function Get_Type_: WideString;
    function Get_Title: WideString;
    function Get_Uri: WideString;
    function Get_Summary: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Summary(Value: WideString);
    { Methods & Properties }
    property Num: Integer read Get_Num write Set_Num;
    property Type_: WideString read Get_Type_ write Set_Type_;
    property Title: WideString read Get_Title write Set_Title;
    property Uri: WideString read Get_Uri write Set_Uri;
    property Summary: WideString read Get_Summary write Set_Summary;
  end;

{ IXMLResultTypeList }

  IXMLResultTypeList = interface(IXMLNodeCollection)
    ['{B5AE27C0-C2EF-4FD4-BDED-951EC8EACE76}']
    { Methods & Properties }
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
    function Get_Item(Index: Integer): IXMLResultType;
    property Items[Index: Integer]: IXMLResultType read Get_Item; default;
  end;

{ IXMLSearchresultsType }

  IXMLSearchresultsType = interface(IXMLNodeCollection)
    ['{EEC081D2-6347-4D08-8DBC-1DB7ADC11EDD}']
    { Property Accessors }
    function Get_End_: Integer;
    function Get_NumResults: Integer;
    function Get_Start: Integer;
    function Get_Result(Index: Integer): IXMLResultType;
    procedure Set_End_(Value: Integer);
    procedure Set_NumResults(Value: Integer);
    procedure Set_Start(Value: Integer);
    { Methods & Properties }
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
    property End_: Integer read Get_End_ write Set_End_;
    property NumResults: Integer read Get_NumResults write Set_NumResults;
    property Start: Integer read Get_Start write Set_Start;
    property Result[Index: Integer]: IXMLResultType read Get_Result; default;
  end;

{ Forward Decls }

  TXMLRespType = class;
  TXMLExactresultsType = class;
  TXMLResultType = class;
  TXMLResultTypeList = class;
  TXMLSearchresultsType = class;

{ TXMLRespType }

  TXMLRespType = class(TXMLNode, IXMLRespType)
  protected
    { IXMLRespType }
    function Get_Requests: Integer;
    function Get_Stat: WideString;
    function Get_Version: WideString;
    function Get_Exactresults: IXMLExactresultsType;
    function Get_Searchresults: IXMLSearchresultsType;
    procedure Set_Requests(Value: Integer);
    procedure Set_Stat(Value: WideString);
    procedure Set_Version(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLExactresultsType }

  TXMLExactresultsType = class(TXMLNodeCollection, IXMLExactresultsType)
  protected
    { IXMLExactresultsType }
    function Get_Result(Index: Integer): IXMLResultType;
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLResultType }

  TXMLResultType = class(TXMLNode, IXMLResultType)
  protected
    { IXMLResultType }
    function Get_Num: Integer;
    function Get_Type_: WideString;
    function Get_Title: WideString;
    function Get_Uri: WideString;
    function Get_Summary: WideString;
    procedure Set_Num(Value: Integer);
    procedure Set_Type_(Value: WideString);
    procedure Set_Title(Value: WideString);
    procedure Set_Uri(Value: WideString);
    procedure Set_Summary(Value: WideString);
  end;

{ TXMLResultTypeList }

  TXMLResultTypeList = class(TXMLNodeCollection, IXMLResultTypeList)
  protected
    { IXMLResultTypeList }
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
    function Get_Item(Index: Integer): IXMLResultType;
  end;

{ TXMLSearchresultsType }

  TXMLSearchresultsType = class(TXMLNodeCollection, IXMLSearchresultsType)
  protected
    { IXMLSearchresultsType }
    function Get_End_: Integer;
    function Get_NumResults: Integer;
    function Get_Start: Integer;
    function Get_Result(Index: Integer): IXMLResultType;
    procedure Set_End_(Value: Integer);
    procedure Set_NumResults(Value: Integer);
    procedure Set_Start(Value: Integer);
    function Add: IXMLResultType;
    function Insert(const Index: Integer): IXMLResultType;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function Getresp(Doc: IXMLDocument): IXMLRespType;
function Loadresp(const FileName: WideString): IXMLRespType;
function Newresp: IXMLRespType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function Getresp(Doc: IXMLDocument): IXMLRespType;
begin
  Result := Doc.GetDocBinding('resp', TXMLRespType, TargetNamespace) as IXMLRespType;
end;

function Loadresp(const FileName: WideString): IXMLRespType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('resp', TXMLRespType, TargetNamespace) as IXMLRespType;
end;

function Newresp: IXMLRespType;
begin
  Result := NewXMLDocument.GetDocBinding('resp', TXMLRespType, TargetNamespace) as IXMLRespType;
end;

{ TXMLRespType }

procedure TXMLRespType.AfterConstruction;
begin
  RegisterChildNode('exactresults', TXMLExactresultsType);
  RegisterChildNode('searchresults', TXMLSearchresultsType);
  inherited;
end;

function TXMLRespType.Get_Requests: Integer;
begin
  Result := AttributeNodes['requests'].NodeValue;
end;

procedure TXMLRespType.Set_Requests(Value: Integer);
begin
  SetAttribute('requests', Value);
end;

function TXMLRespType.Get_Stat: WideString;
begin
  Result := AttributeNodes['stat'].Text;
end;

procedure TXMLRespType.Set_Stat(Value: WideString);
begin
  SetAttribute('stat', Value);
end;

function TXMLRespType.Get_Version: WideString;
begin
  Result := AttributeNodes['version'].Text;
end;

procedure TXMLRespType.Set_Version(Value: WideString);
begin
  SetAttribute('version', Value);
end;

function TXMLRespType.Get_Exactresults: IXMLExactresultsType;
begin
  Result := ChildNodes['exactresults'] as IXMLExactresultsType;
end;

function TXMLRespType.Get_Searchresults: IXMLSearchresultsType;
begin
  Result := ChildNodes['searchresults'] as IXMLSearchresultsType;
end;

{ TXMLExactresultsType }

procedure TXMLExactresultsType.AfterConstruction;
begin
  RegisterChildNode('result', TXMLResultType);
  ItemTag := 'result';
  ItemInterface := IXMLResultType;
  inherited;
end;

function TXMLExactresultsType.Get_Result(Index: Integer): IXMLResultType;
begin
  Result := List[Index] as IXMLResultType;
end;

function TXMLExactresultsType.Add: IXMLResultType;
begin
  Result := AddItem(-1) as IXMLResultType;
end;

function TXMLExactresultsType.Insert(const Index: Integer): IXMLResultType;
begin
  Result := AddItem(Index) as IXMLResultType;
end;

{ TXMLResultType }

function TXMLResultType.Get_Num: Integer;
begin
  Result := AttributeNodes['num'].NodeValue;
end;

procedure TXMLResultType.Set_Num(Value: Integer);
begin
  SetAttribute('num', Value);
end;

function TXMLResultType.Get_Type_: WideString;
begin
  Result := AttributeNodes['type'].Text;
end;

procedure TXMLResultType.Set_Type_(Value: WideString);
begin
  SetAttribute('type', Value);
end;

function TXMLResultType.Get_Title: WideString;
begin
  Result := ChildNodes['title'].Text;
end;

procedure TXMLResultType.Set_Title(Value: WideString);
begin
  ChildNodes['title'].NodeValue := Value;
end;

function TXMLResultType.Get_Uri: WideString;
begin
  Result := ChildNodes['uri'].Text;
end;

procedure TXMLResultType.Set_Uri(Value: WideString);
begin
  ChildNodes['uri'].NodeValue := Value;
end;

function TXMLResultType.Get_Summary: WideString;
begin
  Result := ChildNodes['summary'].Text;
end;

procedure TXMLResultType.Set_Summary(Value: WideString);
begin
  ChildNodes['summary'].NodeValue := Value;
end;

{ TXMLResultTypeList }

function TXMLResultTypeList.Add: IXMLResultType;
begin
  Result := AddItem(-1) as IXMLResultType;
end;

function TXMLResultTypeList.Insert(const Index: Integer): IXMLResultType;
begin
  Result := AddItem(Index) as IXMLResultType;
end;
function TXMLResultTypeList.Get_Item(Index: Integer): IXMLResultType;
begin
  Result := List[Index] as IXMLResultType;
end;

{ TXMLSearchresultsType }

procedure TXMLSearchresultsType.AfterConstruction;
begin
  RegisterChildNode('result', TXMLResultType);
  ItemTag := 'result';
  ItemInterface := IXMLResultType;
  inherited;
end;

function TXMLSearchresultsType.Get_End_: Integer;
begin
  Result := AttributeNodes['end'].NodeValue;
end;

procedure TXMLSearchresultsType.Set_End_(Value: Integer);
begin
  SetAttribute('end', Value);
end;

function TXMLSearchresultsType.Get_NumResults: Integer;
begin
  Result := AttributeNodes['numResults'].NodeValue;
end;

procedure TXMLSearchresultsType.Set_NumResults(Value: Integer);
begin
  SetAttribute('numResults', Value);
end;

function TXMLSearchresultsType.Get_Start: Integer;
begin
  Result := AttributeNodes['start'].NodeValue;
end;

procedure TXMLSearchresultsType.Set_Start(Value: Integer);
begin
  SetAttribute('start', Value);
end;

function TXMLSearchresultsType.Get_Result(Index: Integer): IXMLResultType;
begin
  Result := List[Index] as IXMLResultType;
end;

function TXMLSearchresultsType.Add: IXMLResultType;
begin
  Result := AddItem(-1) as IXMLResultType;
end;

function TXMLSearchresultsType.Insert(const Index: Integer): IXMLResultType;
begin
  Result := AddItem(Index) as IXMLResultType;
end;

end. 