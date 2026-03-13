
{**********************************************************************************************}
{                                                                                              }
{                                       XML Data Binding                                       }
{                                                                                              }
{         Generated on: 4.6.2012 0:41:35                                                       }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\CompilationNames.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\CompilationNames.xdb   }
{                                                                                              }
{**********************************************************************************************}

unit CompilationNames;

interface

uses xmldom, XMLDoc, XMLIntf;

type

{ Forward Decls }

  IXMLCompilationNamesType = interface;
  IXMLCompNameGroupType = interface;
  IXMLLabelNamePoolType = interface;
  IXMLCompilationType = interface;
  IXMLCompilationTypeList = interface;

{ IXMLCompilationNamesType }

  IXMLCompilationNamesType = interface(IXMLNodeCollection)
    ['{32B8F983-A0BB-4750-8239-21F278D37559}']
    { Property Accessors }
    function Get_CompNameGroup(Index: Integer): IXMLCompNameGroupType;
    { Methods & Properties }
    function Add: IXMLCompNameGroupType;
    function Insert(const Index: Integer): IXMLCompNameGroupType;
    property CompNameGroup[Index: Integer]: IXMLCompNameGroupType read Get_CompNameGroup; default;
  end;

{ IXMLCompNameGroupType }

  IXMLCompNameGroupType = interface(IXMLNodeCollection)
    ['{6400A24E-AC9E-4C5B-9E10-E724AE706116}']
    { Property Accessors }
    function Get_Genre: WideString;
    function Get_Subgenre: WideString;
    function Get_LabelNamePool(Index: Integer): IXMLLabelNamePoolType;
    procedure Set_Genre(Value: WideString);
    procedure Set_Subgenre(Value: WideString);
    { Methods & Properties }
    function Add: IXMLLabelNamePoolType;
    function Insert(const Index: Integer): IXMLLabelNamePoolType;
    property Genre: WideString read Get_Genre write Set_Genre;
    property Subgenre: WideString read Get_Subgenre write Set_Subgenre;
    property LabelNamePool[Index: Integer]: IXMLLabelNamePoolType read Get_LabelNamePool; default;
  end;

{ IXMLLabelNamePoolType }

  IXMLLabelNamePoolType = interface(IXMLNodeCollection)
    ['{F03ACDF4-5846-4685-8F0A-668972E4B081}']
    { Property Accessors }
    function Get_Reclabel: WideString;
    function Get_Compilation(Index: Integer): IXMLCompilationType;
    procedure Set_Reclabel(Value: WideString);
    { Methods & Properties }
    function Add: IXMLCompilationType;
    function Insert(const Index: Integer): IXMLCompilationType;
    property Reclabel: WideString read Get_Reclabel write Set_Reclabel;
    property Compilation[Index: Integer]: IXMLCompilationType read Get_Compilation; default;
  end;

{ IXMLCompilationType }

  IXMLCompilationType = interface(IXMLNode)
    ['{258FC13F-D1C2-400A-A203-A50054FE33A5}']
    { Property Accessors }
    function Get_Labelsamplerflag: Boolean;
    function Get_Oneshotcomp: Boolean;
    function Get_Vol_format: WideString;
    function Get_Minimum_tracks: Integer;
    function Get_Maximum_tracks: Integer;
    function Get_Allowexclusives: Boolean;
    function Get_Max_exclusives: Integer;
    function Get_Cover_image: WideString;
    function Get_Cover_filepattern: WideString;
    procedure Set_Labelsamplerflag(Value: Boolean);
    procedure Set_Oneshotcomp(Value: Boolean);
    procedure Set_Vol_format(Value: WideString);
    procedure Set_Minimum_tracks(Value: Integer);
    procedure Set_Maximum_tracks(Value: Integer);
    procedure Set_Allowexclusives(Value: Boolean);
    procedure Set_Max_exclusives(Value: Integer);
    procedure Set_Cover_image(Value: WideString);
    procedure Set_Cover_filepattern(Value: WideString);
    { Methods & Properties }
    property Labelsamplerflag: Boolean read Get_Labelsamplerflag write Set_Labelsamplerflag;
    property Oneshotcomp: Boolean read Get_Oneshotcomp write Set_Oneshotcomp;
    property Vol_format: WideString read Get_Vol_format write Set_Vol_format;
    property Minimum_tracks: Integer read Get_Minimum_tracks write Set_Minimum_tracks;
    property Maximum_tracks: Integer read Get_Maximum_tracks write Set_Maximum_tracks;
    property Allowexclusives: Boolean read Get_Allowexclusives write Set_Allowexclusives;
    property Max_exclusives: Integer read Get_Max_exclusives write Set_Max_exclusives;
    property Cover_image: WideString read Get_Cover_image write Set_Cover_image;
    property Cover_filepattern: WideString read Get_Cover_filepattern write Set_Cover_filepattern;
  end;

{ IXMLCompilationTypeList }

  IXMLCompilationTypeList = interface(IXMLNodeCollection)
    ['{89F475C8-8BE0-41BE-834F-E44CADB81978}']
    { Methods & Properties }
    function Add: IXMLCompilationType;
    function Insert(const Index: Integer): IXMLCompilationType;
    function Get_Item(Index: Integer): IXMLCompilationType;
    property Items[Index: Integer]: IXMLCompilationType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLCompilationNamesType = class;
  TXMLCompNameGroupType = class;
  TXMLLabelNamePoolType = class;
  TXMLCompilationType = class;
  TXMLCompilationTypeList = class;

{ TXMLCompilationNamesType }

  TXMLCompilationNamesType = class(TXMLNodeCollection, IXMLCompilationNamesType)
  protected
    { IXMLCompilationNamesType }
    function Get_CompNameGroup(Index: Integer): IXMLCompNameGroupType;
    function Add: IXMLCompNameGroupType;
    function Insert(const Index: Integer): IXMLCompNameGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCompNameGroupType }

  TXMLCompNameGroupType = class(TXMLNodeCollection, IXMLCompNameGroupType)
  protected
    { IXMLCompNameGroupType }
    function Get_Genre: WideString;
    function Get_Subgenre: WideString;
    function Get_LabelNamePool(Index: Integer): IXMLLabelNamePoolType;
    procedure Set_Genre(Value: WideString);
    procedure Set_Subgenre(Value: WideString);
    function Add: IXMLLabelNamePoolType;
    function Insert(const Index: Integer): IXMLLabelNamePoolType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLLabelNamePoolType }

  TXMLLabelNamePoolType = class(TXMLNodeCollection, IXMLLabelNamePoolType)
  protected
    { IXMLLabelNamePoolType }
    function Get_Reclabel: WideString;
    function Get_Compilation(Index: Integer): IXMLCompilationType;
    procedure Set_Reclabel(Value: WideString);
    function Add: IXMLCompilationType;
    function Insert(const Index: Integer): IXMLCompilationType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCompilationType }

  TXMLCompilationType = class(TXMLNode, IXMLCompilationType)
  protected
    { IXMLCompilationType }
    function Get_Labelsamplerflag: Boolean;
    function Get_Oneshotcomp: Boolean;
    function Get_Vol_format: WideString;
    function Get_Minimum_tracks: Integer;
    function Get_Maximum_tracks: Integer;
    function Get_Allowexclusives: Boolean;
    function Get_Max_exclusives: Integer;
    function Get_Cover_image: WideString;
    function Get_Cover_filepattern: WideString;
    procedure Set_Labelsamplerflag(Value: Boolean);
    procedure Set_Oneshotcomp(Value: Boolean);
    procedure Set_Vol_format(Value: WideString);
    procedure Set_Minimum_tracks(Value: Integer);
    procedure Set_Maximum_tracks(Value: Integer);
    procedure Set_Allowexclusives(Value: Boolean);
    procedure Set_Max_exclusives(Value: Integer);
    procedure Set_Cover_image(Value: WideString);
    procedure Set_Cover_filepattern(Value: WideString);
  end;

{ TXMLCompilationTypeList }

  TXMLCompilationTypeList = class(TXMLNodeCollection, IXMLCompilationTypeList)
  protected
    { IXMLCompilationTypeList }
    function Add: IXMLCompilationType;
    function Insert(const Index: Integer): IXMLCompilationType;
    function Get_Item(Index: Integer): IXMLCompilationType;
  end;

{ Global Functions }

function GetCompilationNames(Doc: IXMLDocument): IXMLCompilationNamesType;
function LoadCompilationNames(const FileName: WideString): IXMLCompilationNamesType;
function NewCompilationNames: IXMLCompilationNamesType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetCompilationNames(Doc: IXMLDocument): IXMLCompilationNamesType;
begin
  Result := Doc.GetDocBinding('CompilationNames', TXMLCompilationNamesType, TargetNamespace) as IXMLCompilationNamesType;
end;

function LoadCompilationNames(const FileName: WideString): IXMLCompilationNamesType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('CompilationNames', TXMLCompilationNamesType, TargetNamespace) as IXMLCompilationNamesType;
end;

function NewCompilationNames: IXMLCompilationNamesType;
begin
  Result := NewXMLDocument.GetDocBinding('CompilationNames', TXMLCompilationNamesType, TargetNamespace) as IXMLCompilationNamesType;
end;

{ TXMLCompilationNamesType }

procedure TXMLCompilationNamesType.AfterConstruction;
begin
  RegisterChildNode('CompNameGroup', TXMLCompNameGroupType);
  ItemTag := 'CompNameGroup';
  ItemInterface := IXMLCompNameGroupType;
  inherited;
end;

function TXMLCompilationNamesType.Get_CompNameGroup(Index: Integer): IXMLCompNameGroupType;
begin
  Result := List[Index] as IXMLCompNameGroupType;
end;

function TXMLCompilationNamesType.Add: IXMLCompNameGroupType;
begin
  Result := AddItem(-1) as IXMLCompNameGroupType;
end;

function TXMLCompilationNamesType.Insert(const Index: Integer): IXMLCompNameGroupType;
begin
  Result := AddItem(Index) as IXMLCompNameGroupType;
end;

{ TXMLCompNameGroupType }

procedure TXMLCompNameGroupType.AfterConstruction;
begin
  RegisterChildNode('LabelNamePool', TXMLLabelNamePoolType);
  ItemTag := 'LabelNamePool';
  ItemInterface := IXMLLabelNamePoolType;
  inherited;
end;

function TXMLCompNameGroupType.Get_Genre: WideString;
begin
  Result := AttributeNodes['genre'].Text;
end;

procedure TXMLCompNameGroupType.Set_Genre(Value: WideString);
begin
  SetAttribute('genre', Value);
end;

function TXMLCompNameGroupType.Get_Subgenre: WideString;
begin
  Result := AttributeNodes['subgenre'].Text;
end;

procedure TXMLCompNameGroupType.Set_Subgenre(Value: WideString);
begin
  SetAttribute('subgenre', Value);
end;

function TXMLCompNameGroupType.Get_LabelNamePool(Index: Integer): IXMLLabelNamePoolType;
begin
  Result := List[Index] as IXMLLabelNamePoolType;
end;

function TXMLCompNameGroupType.Add: IXMLLabelNamePoolType;
begin
  Result := AddItem(-1) as IXMLLabelNamePoolType;
end;

function TXMLCompNameGroupType.Insert(const Index: Integer): IXMLLabelNamePoolType;
begin
  Result := AddItem(Index) as IXMLLabelNamePoolType;
end;

{ TXMLLabelNamePoolType }

procedure TXMLLabelNamePoolType.AfterConstruction;
begin
  RegisterChildNode('Compilation', TXMLCompilationType);
  ItemTag := 'Compilation';
  ItemInterface := IXMLCompilationType;
  inherited;
end;

function TXMLLabelNamePoolType.Get_Reclabel: WideString;
begin
  Result := AttributeNodes['reclabel'].Text;
end;

procedure TXMLLabelNamePoolType.Set_Reclabel(Value: WideString);
begin
  SetAttribute('reclabel', Value);
end;

function TXMLLabelNamePoolType.Get_Compilation(Index: Integer): IXMLCompilationType;
begin
  Result := List[Index] as IXMLCompilationType;
end;

function TXMLLabelNamePoolType.Add: IXMLCompilationType;
begin
  Result := AddItem(-1) as IXMLCompilationType;
end;

function TXMLLabelNamePoolType.Insert(const Index: Integer): IXMLCompilationType;
begin
  Result := AddItem(Index) as IXMLCompilationType;
end;

{ TXMLCompilationType }

function TXMLCompilationType.Get_Labelsamplerflag: Boolean;
begin
  Result := AttributeNodes['labelsamplerflag'].NodeValue;
end;

procedure TXMLCompilationType.Set_Labelsamplerflag(Value: Boolean);
begin
  SetAttribute('labelsamplerflag', Value);
end;

function TXMLCompilationType.Get_Oneshotcomp: Boolean;
begin
  Result := AttributeNodes['oneshotcomp'].NodeValue;
end;

procedure TXMLCompilationType.Set_Oneshotcomp(Value: Boolean);
begin
  SetAttribute('oneshotcomp', Value);
end;

function TXMLCompilationType.Get_Vol_format: WideString;
begin
  Result := AttributeNodes['vol_format'].Text;
end;

procedure TXMLCompilationType.Set_Vol_format(Value: WideString);
begin
  SetAttribute('vol_format', Value);
end;

function TXMLCompilationType.Get_Minimum_tracks: Integer;
begin
  Result := AttributeNodes['minimum_tracks'].NodeValue;
end;

procedure TXMLCompilationType.Set_Minimum_tracks(Value: Integer);
begin
  SetAttribute('minimum_tracks', Value);
end;

function TXMLCompilationType.Get_Maximum_tracks: Integer;
begin
  Result := AttributeNodes['maximum_tracks'].NodeValue;
end;

procedure TXMLCompilationType.Set_Maximum_tracks(Value: Integer);
begin
  SetAttribute('maximum_tracks', Value);
end;

function TXMLCompilationType.Get_Allowexclusives: Boolean;
begin
  Result := AttributeNodes['allowexclusives'].NodeValue;
end;

procedure TXMLCompilationType.Set_Allowexclusives(Value: Boolean);
begin
  SetAttribute('allowexclusives', Value);
end;

function TXMLCompilationType.Get_Max_exclusives: Integer;
begin
  Result := AttributeNodes['max_exclusives'].NodeValue;
end;

procedure TXMLCompilationType.Set_Max_exclusives(Value: Integer);
begin
  SetAttribute('max_exclusives', Value);
end;

function TXMLCompilationType.Get_Cover_image: WideString;
begin
  Result := AttributeNodes['cover_image'].Text;
end;

procedure TXMLCompilationType.Set_Cover_image(Value: WideString);
begin
  SetAttribute('cover_image', Value);
end;

function TXMLCompilationType.Get_Cover_filepattern: WideString;
begin
  Result := AttributeNodes['cover_filepattern'].Text;
end;

procedure TXMLCompilationType.Set_Cover_filepattern(Value: WideString);
begin
  SetAttribute('cover_filepattern', Value);
end;

{ TXMLCompilationTypeList }

function TXMLCompilationTypeList.Add: IXMLCompilationType;
begin
  Result := AddItem(-1) as IXMLCompilationType;
end;

function TXMLCompilationTypeList.Insert(const Index: Integer): IXMLCompilationType;
begin
  Result := AddItem(Index) as IXMLCompilationType;
end;
function TXMLCompilationTypeList.Get_Item(Index: Integer): IXMLCompilationType;
begin
  Result := List[Index] as IXMLCompilationType;
end;

end. 