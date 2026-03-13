
{**************************************************************************}
{                                                                          }
{                             XML Data Binding                             }
{                                                                          }
{         Generated on: 13.5.2008 13:14:32                                 }
{       Generated from: C:\CodeProjects\ElektroMania\data\XML\Genres.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\XML\Genres.xdb   }
{                                                                          }
{**************************************************************************}

unit Genres;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLGenrelistType = interface;
  IXMLGenreType = interface;
  IXMLSubgenreType = interface;
  IXMLBPMType = interface;
  IXMLLengthType = interface;
  IXMLPopularityType = interface;
  IXMLGenreAttributesType = interface;

{ IXMLGenrelistType }

  IXMLGenrelistType = interface(IXMLNodeCollection)
    ['{801099A5-DA3A-47B8-8D92-D3BD196B3BDF}']
    { Property Accessors }
    function Get_Genre(Index: Integer): IXMLGenreType;
    { Methods & Properties }
    function Add: IXMLGenreType;
    function Insert(const Index: Integer): IXMLGenreType;
    property Genre[Index: Integer]: IXMLGenreType read Get_Genre; default;
  end;

{ IXMLGenreType }

  IXMLGenreType = interface(IXMLNodeCollection)
    ['{6ECB851E-08A6-432B-AF37-464832A3E70A}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Subgenre(Index: Integer): IXMLSubgenreType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    function Add: IXMLSubgenreType;
    function Insert(const Index: Integer): IXMLSubgenreType;
    property Name: WideString read Get_Name write Set_Name;
    property Subgenre[Index: Integer]: IXMLSubgenreType read Get_Subgenre; default;
  end;

{ IXMLSubgenreType }

  IXMLSubgenreType = interface(IXMLNode)
    ['{AF29C775-2E10-4346-8236-0ACA01F037C4}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_BPM: IXMLBPMType;
    function Get_Length: IXMLLengthType;
    function Get_Popularity: IXMLPopularityType;
    function Get_GenreAttributes: IXMLGenreAttributesType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property BPM: IXMLBPMType read Get_BPM;
    property Length: IXMLLengthType read Get_Length;
    property Popularity: IXMLPopularityType read Get_Popularity;
    property GenreAttributes: IXMLGenreAttributesType read Get_GenreAttributes;
  end;

{ IXMLBPMType }

  IXMLBPMType = interface(IXMLNode)
    ['{543C3F6C-1D55-4969-B8D9-6905CEFAEF24}']
    { Property Accessors }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
    { Methods & Properties }
    property Min: Integer read Get_Min write Set_Min;
    property Max: Integer read Get_Max write Set_Max;
  end;

{ IXMLLengthType }

  IXMLLengthType = interface(IXMLNode)
    ['{9D177E3F-3A3B-4497-9163-7B38ED253BCA}']
    { Property Accessors }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
    { Methods & Properties }
    property Min: Integer read Get_Min write Set_Min;
    property Max: Integer read Get_Max write Set_Max;
  end;

{ IXMLPopularityType }

  IXMLPopularityType = interface(IXMLNode)
    ['{7C58F209-3745-4287-B888-8946B8B06FA0}']
    { Property Accessors }
    function Get_Modifier: Integer;
    procedure Set_Modifier(Value: Integer);
    { Methods & Properties }
    property Modifier: Integer read Get_Modifier write Set_Modifier;
  end;

{ IXMLGenreAttributesType }

  IXMLGenreAttributesType = interface(IXMLNodeCollection)
    ['{310E4F12-5F5A-4E7A-AFA1-3963D9307653}']
    { Property Accessors }
    function Get_Attrib(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Attrib: WideString): IXMLNode;
    function Insert(const Index: Integer; const Attrib: WideString): IXMLNode;
    property Attrib[Index: Integer]: WideString read Get_Attrib; default;
  end;

{ Forward Decls }

  TXMLGenrelistType = class;
  TXMLGenreType = class;
  TXMLSubgenreType = class;
  TXMLBPMType = class;
  TXMLLengthType = class;
  TXMLPopularityType = class;
  TXMLGenreAttributesType = class;

{ TXMLGenrelistType }

  TXMLGenrelistType = class(TXMLNodeCollection, IXMLGenrelistType)
  protected
    { IXMLGenrelistType }
    function Get_Genre(Index: Integer): IXMLGenreType;
    function Add: IXMLGenreType;
    function Insert(const Index: Integer): IXMLGenreType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLGenreType }

  TXMLGenreType = class(TXMLNodeCollection, IXMLGenreType)
  protected
    { IXMLGenreType }
    function Get_Name: WideString;
    function Get_Subgenre(Index: Integer): IXMLSubgenreType;
    procedure Set_Name(Value: WideString);
    function Add: IXMLSubgenreType;
    function Insert(const Index: Integer): IXMLSubgenreType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSubgenreType }

  TXMLSubgenreType = class(TXMLNode, IXMLSubgenreType)
  protected
    { IXMLSubgenreType }
    function Get_Name: WideString;
    function Get_BPM: IXMLBPMType;
    function Get_Length: IXMLLengthType;
    function Get_Popularity: IXMLPopularityType;
    function Get_GenreAttributes: IXMLGenreAttributesType;
    procedure Set_Name(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLBPMType }

  TXMLBPMType = class(TXMLNode, IXMLBPMType)
  protected
    { IXMLBPMType }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
  end;

{ TXMLLengthType }

  TXMLLengthType = class(TXMLNode, IXMLLengthType)
  protected
    { IXMLLengthType }
    function Get_Min: Integer;
    function Get_Max: Integer;
    procedure Set_Min(Value: Integer);
    procedure Set_Max(Value: Integer);
  end;

{ TXMLPopularityType }

  TXMLPopularityType = class(TXMLNode, IXMLPopularityType)
  protected
    { IXMLPopularityType }
    function Get_Modifier: Integer;
    procedure Set_Modifier(Value: Integer);
  end;

{ TXMLGenreAttributesType }

  TXMLGenreAttributesType = class(TXMLNodeCollection, IXMLGenreAttributesType)
  protected
    { IXMLGenreAttributesType }
    function Get_Attrib(Index: Integer): WideString;
    function Add(const Attrib: WideString): IXMLNode;
    function Insert(const Index: Integer; const Attrib: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetGenrelist(Doc: IXMLDocument): IXMLGenrelistType;
function LoadGenrelist(const FileName: WideString): IXMLGenrelistType;
function NewGenrelist: IXMLGenrelistType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetGenrelist(Doc: IXMLDocument): IXMLGenrelistType;
begin
  Result := Doc.GetDocBinding('Genrelist', TXMLGenrelistType, TargetNamespace) as IXMLGenrelistType;
end;

function LoadGenrelist(const FileName: WideString): IXMLGenrelistType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('Genrelist', TXMLGenrelistType, TargetNamespace) as IXMLGenrelistType;
end;

function NewGenrelist: IXMLGenrelistType;
begin
  Result := NewXMLDocument.GetDocBinding('Genrelist', TXMLGenrelistType, TargetNamespace) as IXMLGenrelistType;
end;

{ TXMLGenrelistType }

procedure TXMLGenrelistType.AfterConstruction;
begin
  RegisterChildNode('Genre', TXMLGenreType);
  ItemTag := 'Genre';
  ItemInterface := IXMLGenreType;
  inherited;
end;

function TXMLGenrelistType.Get_Genre(Index: Integer): IXMLGenreType;
begin
  Result := List[Index] as IXMLGenreType;
end;

function TXMLGenrelistType.Add: IXMLGenreType;
begin
  Result := AddItem(-1) as IXMLGenreType;
end;

function TXMLGenrelistType.Insert(const Index: Integer): IXMLGenreType;
begin
  Result := AddItem(Index) as IXMLGenreType;
end;

{ TXMLGenreType }

procedure TXMLGenreType.AfterConstruction;
begin
  RegisterChildNode('Subgenre', TXMLSubgenreType);
  ItemTag := 'Subgenre';
  ItemInterface := IXMLSubgenreType;
  inherited;
end;

function TXMLGenreType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLGenreType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLGenreType.Get_Subgenre(Index: Integer): IXMLSubgenreType;
begin
  Result := List[Index] as IXMLSubgenreType;
end;

function TXMLGenreType.Add: IXMLSubgenreType;
begin
  Result := AddItem(-1) as IXMLSubgenreType;
end;

function TXMLGenreType.Insert(const Index: Integer): IXMLSubgenreType;
begin
  Result := AddItem(Index) as IXMLSubgenreType;
end;

{ TXMLSubgenreType }

procedure TXMLSubgenreType.AfterConstruction;
begin
  RegisterChildNode('BPM', TXMLBPMType);
  RegisterChildNode('Length', TXMLLengthType);
  RegisterChildNode('Popularity', TXMLPopularityType);
  RegisterChildNode('GenreAttributes', TXMLGenreAttributesType);
  inherited;
end;

function TXMLSubgenreType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLSubgenreType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLSubgenreType.Get_BPM: IXMLBPMType;
begin
  Result := ChildNodes['BPM'] as IXMLBPMType;
end;

function TXMLSubgenreType.Get_Length: IXMLLengthType;
begin
  Result := ChildNodes['Length'] as IXMLLengthType;
end;

function TXMLSubgenreType.Get_Popularity: IXMLPopularityType;
begin
  Result := ChildNodes['Popularity'] as IXMLPopularityType;
end;

function TXMLSubgenreType.Get_GenreAttributes: IXMLGenreAttributesType;
begin
  Result := ChildNodes['GenreAttributes'] as IXMLGenreAttributesType;
end;

{ TXMLBPMType }

function TXMLBPMType.Get_Min: Integer;
begin
  Result := ChildNodes['min'].NodeValue;
end;

procedure TXMLBPMType.Set_Min(Value: Integer);
begin
  ChildNodes['min'].NodeValue := Value;
end;

function TXMLBPMType.Get_Max: Integer;
begin
  Result := ChildNodes['max'].NodeValue;
end;

procedure TXMLBPMType.Set_Max(Value: Integer);
begin
  ChildNodes['max'].NodeValue := Value;
end;

{ TXMLLengthType }

function TXMLLengthType.Get_Min: Integer;
begin
  Result := ChildNodes['min'].NodeValue;
end;

procedure TXMLLengthType.Set_Min(Value: Integer);
begin
  ChildNodes['min'].NodeValue := Value;
end;

function TXMLLengthType.Get_Max: Integer;
begin
  Result := ChildNodes['max'].NodeValue;
end;

procedure TXMLLengthType.Set_Max(Value: Integer);
begin
  ChildNodes['max'].NodeValue := Value;
end;

{ TXMLPopularityType }

function TXMLPopularityType.Get_Modifier: Integer;
begin
  Result := AttributeNodes['modifier'].NodeValue;
end;

procedure TXMLPopularityType.Set_Modifier(Value: Integer);
begin
  SetAttribute('modifier', Value);
end;

{ TXMLGenreAttributesType }

procedure TXMLGenreAttributesType.AfterConstruction;
begin
  ItemTag := 'Attrib';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLGenreAttributesType.Get_Attrib(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLGenreAttributesType.Add(const Attrib: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Attrib;
end;

function TXMLGenreAttributesType.Insert(const Index: Integer; const Attrib: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Attrib;
end;

end. 