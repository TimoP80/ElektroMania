
{*****************************************************************************************}
{                                                                                         }
{                                    XML Data Binding                                     }
{                                                                                         }
{         Generated on: 28.4.2008 12:00:59                                                }
{       Generated from: C:\CodeProjects\ElektroMania\data\Equipment\SampleLibraries.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Equipment\SampleLibraries.xdb   }
{                                                                                         }
{*****************************************************************************************}

unit SampleLibraries;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLSampleLibraryDBType = interface;
  IXMLSLibraryItemType = interface;
  IXMLSLibraryItemTypeList = interface;
  IXMLCategorizationType = interface;
  IXMLContentFlagsType = interface;
  IXMLLibraryContentType = interface;
  IXMLContentType = interface;
  IXMLAdditionalFilesType = interface;
  IXMLDataFolderType = interface;
  IXMLFileType = interface;
  IXMLFileSystemType = interface;
  IXMLFolderType = interface;

{ IXMLSampleLibraryDBType }

  IXMLSampleLibraryDBType = interface(IXMLNodeCollection)
    ['{2CD8CEA3-4366-4DF2-B619-1F7A2BCDD27E}']
    { Property Accessors }
    function Get_SLibraryItem(Index: Integer): IXMLSLibraryItemType;
    { Methods & Properties }
    function Add: IXMLSLibraryItemType;
    function Insert(const Index: Integer): IXMLSLibraryItemType;
    property SLibraryItem[Index: Integer]: IXMLSLibraryItemType read Get_SLibraryItem; default;
  end;

{ IXMLSLibraryItemType }

  IXMLSLibraryItemType = interface(IXMLNode)
    ['{C2F51358-3A0B-4F47-8D4F-2DD683C2B3FE}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Manufacturer: WideString;
    function Get_DiskSpaceRequired: Int64;
    function Get_Price: Integer;
    function Get_ReleaseYear: Integer;
    function Get_DiscFormat: WideString;
    function Get_NumDiscs: Integer;
    function Get_Categorization: IXMLCategorizationType;
    function Get_ContentFlags: IXMLContentFlagsType;
    function Get_LibraryContent: IXMLLibraryContentType;
    function Get_AdditionalFiles: IXMLAdditionalFilesType;
    function Get_FileSystem: IXMLFileSystemType;
    function Get_PurchaseDiaryAction: WideString;
    function Get_ProductDescription: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_DiskSpaceRequired(Value: Int64);
    procedure Set_Price(Value: Integer);
    procedure Set_ReleaseYear(Value: Integer);
    procedure Set_DiscFormat(Value: WideString);
    procedure Set_NumDiscs(Value: Integer);
    procedure Set_PurchaseDiaryAction(Value: WideString);
    procedure Set_ProductDescription(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Manufacturer: WideString read Get_Manufacturer write Set_Manufacturer;
    property DiskSpaceRequired: Int64 read Get_DiskSpaceRequired write Set_DiskSpaceRequired;
    property Price: Integer read Get_Price write Set_Price;
    property ReleaseYear: Integer read Get_ReleaseYear write Set_ReleaseYear;
    property DiscFormat: WideString read Get_DiscFormat write Set_DiscFormat;
    property NumDiscs: Integer read Get_NumDiscs write Set_NumDiscs;
    property Categorization: IXMLCategorizationType read Get_Categorization;
    property ContentFlags: IXMLContentFlagsType read Get_ContentFlags;
    property LibraryContent: IXMLLibraryContentType read Get_LibraryContent;
    property AdditionalFiles: IXMLAdditionalFilesType read Get_AdditionalFiles;
    property FileSystem: IXMLFileSystemType read Get_FileSystem;
    property PurchaseDiaryAction: WideString read Get_PurchaseDiaryAction write Set_PurchaseDiaryAction;
    property ProductDescription: WideString read Get_ProductDescription write Set_ProductDescription;
  end;

{ IXMLSLibraryItemTypeList }

  IXMLSLibraryItemTypeList = interface(IXMLNodeCollection)
    ['{248BAC83-FD39-44E0-9294-1BBB5D94C3E8}']
    { Methods & Properties }
    function Add: IXMLSLibraryItemType;
    function Insert(const Index: Integer): IXMLSLibraryItemType;
    function Get_Item(Index: Integer): IXMLSLibraryItemType;
    property Items[Index: Integer]: IXMLSLibraryItemType read Get_Item; default;
  end;

{ IXMLCategorizationType }

  IXMLCategorizationType = interface(IXMLNode)
    ['{9C25D655-F7C1-45F4-97C9-BB51EADF9378}']
    { Property Accessors }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
    { Methods & Properties }
    property MainCategory: WideString read Get_MainCategory write Set_MainCategory;
    property SubCategory: WideString read Get_SubCategory write Set_SubCategory;
  end;

{ IXMLContentFlagsType }

  IXMLContentFlagsType = interface(IXMLNode)
    ['{7D065938-25AF-4F30-9F62-6F2E75021114}']
    { Property Accessors }
    function Get_Loops: Boolean;
    function Get_OneShots: Boolean;
    function Get_ConstructionKits: Boolean;
    function Get_Multisamples: Boolean;
    procedure Set_Loops(Value: Boolean);
    procedure Set_OneShots(Value: Boolean);
    procedure Set_ConstructionKits(Value: Boolean);
    procedure Set_Multisamples(Value: Boolean);
    { Methods & Properties }
    property Loops: Boolean read Get_Loops write Set_Loops;
    property OneShots: Boolean read Get_OneShots write Set_OneShots;
    property ConstructionKits: Boolean read Get_ConstructionKits write Set_ConstructionKits;
    property Multisamples: Boolean read Get_Multisamples write Set_Multisamples;
  end;

{ IXMLLibraryContentType }

  IXMLLibraryContentType = interface(IXMLNodeCollection)
    ['{19767218-E4E3-4499-91D0-87E82749C388}']
    { Property Accessors }
    function Get_Content(Index: Integer): IXMLContentType;
    { Methods & Properties }
    function Add: IXMLContentType;
    function Insert(const Index: Integer): IXMLContentType;
    property Content[Index: Integer]: IXMLContentType read Get_Content; default;
  end;

{ IXMLContentType }

  IXMLContentType = interface(IXMLNode)
    ['{361BAABA-0EF4-48DE-80B4-C0280E8E595C}']
    { Property Accessors }
    function Get_Count: Integer;
    function Get_Sizeperloop: Integer;
    function Get_Applyvariance: Boolean;
    function Get_Variancetype: WideString;
    function Get_Foldername: WideString;
    function Get_Filenameformat: WideString;
    function Get_Loop_bpm: Integer;
    function Get_Content_type: WideString;
    procedure Set_Count(Value: Integer);
    procedure Set_Sizeperloop(Value: Integer);
    procedure Set_Applyvariance(Value: Boolean);
    procedure Set_Variancetype(Value: WideString);
    procedure Set_Foldername(Value: WideString);
    procedure Set_Filenameformat(Value: WideString);
    procedure Set_Loop_bpm(Value: Integer);
    procedure Set_Content_type(Value: WideString);
    { Methods & Properties }
    property Count: Integer read Get_Count write Set_Count;
    property Sizeperloop: Integer read Get_Sizeperloop write Set_Sizeperloop;
    property Applyvariance: Boolean read Get_Applyvariance write Set_Applyvariance;
    property Variancetype: WideString read Get_Variancetype write Set_Variancetype;
    property Foldername: WideString read Get_Foldername write Set_Foldername;
    property Filenameformat: WideString read Get_Filenameformat write Set_Filenameformat;
    property Loop_bpm: Integer read Get_Loop_bpm write Set_Loop_bpm;
    property Content_type: WideString read Get_Content_type write Set_Content_type;
  end;

{ IXMLAdditionalFilesType }

  IXMLAdditionalFilesType = interface(IXMLNodeCollection)
    ['{54BE2675-2FA5-4AB5-9484-F4630653AC97}']
    { Property Accessors }
    function Get_DataFolder(Index: Integer): IXMLDataFolderType;
    { Methods & Properties }
    function Add: IXMLDataFolderType;
    function Insert(const Index: Integer): IXMLDataFolderType;
    property DataFolder[Index: Integer]: IXMLDataFolderType read Get_DataFolder; default;
  end;

{ IXMLDataFolderType }

  IXMLDataFolderType = interface(IXMLNodeCollection)
    ['{1ED0D8A1-D39E-43C2-B239-BB42E479A25B}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_File_(Index: Integer): IXMLFileType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    function Add: IXMLFileType;
    function Insert(const Index: Integer): IXMLFileType;
    property Name: WideString read Get_Name write Set_Name;
    property File_[Index: Integer]: IXMLFileType read Get_File_; default;
  end;

{ IXMLFileType }

  IXMLFileType = interface(IXMLNode)
    ['{E99532C8-4236-458F-BD9F-E634F00CBB89}']
    { Property Accessors }
    function Get_Size: Int64;
    procedure Set_Size(Value: Int64);
    { Methods & Properties }
    property Size: Int64 read Get_Size write Set_Size;
  end;

{ IXMLFileSystemType }

  IXMLFileSystemType = interface(IXMLNodeCollection)
    ['{2AF8AF73-DD66-4435-AAB2-0057E2D0910F}']
    { Property Accessors }
    function Get_Folder(Index: Integer): IXMLFolderType;
    { Methods & Properties }
    function Add: IXMLFolderType;
    function Insert(const Index: Integer): IXMLFolderType;
    property Folder[Index: Integer]: IXMLFolderType read Get_Folder; default;
  end;

{ IXMLFolderType }

  IXMLFolderType = interface(IXMLNodeCollection)
    ['{0BE3436B-C2E8-42E4-B68E-C8671D00D4B0}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_File_(Index: Integer): IXMLFileType;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    function Add: IXMLFileType;
    function Insert(const Index: Integer): IXMLFileType;
    property Name: WideString read Get_Name write Set_Name;
    property File_[Index: Integer]: IXMLFileType read Get_File_; default;
  end;

{ Forward Decls }

  TXMLSampleLibraryDBType = class;
  TXMLSLibraryItemType = class;
  TXMLSLibraryItemTypeList = class;
  TXMLCategorizationType = class;
  TXMLContentFlagsType = class;
  TXMLLibraryContentType = class;
  TXMLContentType = class;
  TXMLAdditionalFilesType = class;
  TXMLDataFolderType = class;
  TXMLFileType = class;
  TXMLFileSystemType = class;
  TXMLFolderType = class;

{ TXMLSampleLibraryDBType }

  TXMLSampleLibraryDBType = class(TXMLNodeCollection, IXMLSampleLibraryDBType)
  protected
    { IXMLSampleLibraryDBType }
    function Get_SLibraryItem(Index: Integer): IXMLSLibraryItemType;
    function Add: IXMLSLibraryItemType;
    function Insert(const Index: Integer): IXMLSLibraryItemType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSLibraryItemType }

  TXMLSLibraryItemType = class(TXMLNode, IXMLSLibraryItemType)
  protected
    { IXMLSLibraryItemType }
    function Get_Name: WideString;
    function Get_Manufacturer: WideString;
    function Get_DiskSpaceRequired: Int64;
    function Get_Price: Integer;
    function Get_ReleaseYear: Integer;
    function Get_DiscFormat: WideString;
    function Get_NumDiscs: Integer;
    function Get_Categorization: IXMLCategorizationType;
    function Get_ContentFlags: IXMLContentFlagsType;
    function Get_LibraryContent: IXMLLibraryContentType;
    function Get_AdditionalFiles: IXMLAdditionalFilesType;
    function Get_FileSystem: IXMLFileSystemType;
    function Get_PurchaseDiaryAction: WideString;
    function Get_ProductDescription: WideString;
    procedure Set_Name(Value: WideString);
    procedure Set_Manufacturer(Value: WideString);
    procedure Set_DiskSpaceRequired(Value: Int64);
    procedure Set_Price(Value: Integer);
    procedure Set_ReleaseYear(Value: Integer);
    procedure Set_DiscFormat(Value: WideString);
    procedure Set_NumDiscs(Value: Integer);
    procedure Set_PurchaseDiaryAction(Value: WideString);
    procedure Set_ProductDescription(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSLibraryItemTypeList }

  TXMLSLibraryItemTypeList = class(TXMLNodeCollection, IXMLSLibraryItemTypeList)
  protected
    { IXMLSLibraryItemTypeList }
    function Add: IXMLSLibraryItemType;
    function Insert(const Index: Integer): IXMLSLibraryItemType;
    function Get_Item(Index: Integer): IXMLSLibraryItemType;
  end;

{ TXMLCategorizationType }

  TXMLCategorizationType = class(TXMLNode, IXMLCategorizationType)
  protected
    { IXMLCategorizationType }
    function Get_MainCategory: WideString;
    function Get_SubCategory: WideString;
    procedure Set_MainCategory(Value: WideString);
    procedure Set_SubCategory(Value: WideString);
  end;

{ TXMLContentFlagsType }

  TXMLContentFlagsType = class(TXMLNode, IXMLContentFlagsType)
  protected
    { IXMLContentFlagsType }
    function Get_Loops: Boolean;
    function Get_OneShots: Boolean;
    function Get_ConstructionKits: Boolean;
    function Get_Multisamples: Boolean;
    procedure Set_Loops(Value: Boolean);
    procedure Set_OneShots(Value: Boolean);
    procedure Set_ConstructionKits(Value: Boolean);
    procedure Set_Multisamples(Value: Boolean);
  end;

{ TXMLLibraryContentType }

  TXMLLibraryContentType = class(TXMLNodeCollection, IXMLLibraryContentType)
  protected
    { IXMLLibraryContentType }
    function Get_Content(Index: Integer): IXMLContentType;
    function Add: IXMLContentType;
    function Insert(const Index: Integer): IXMLContentType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLContentType }

  TXMLContentType = class(TXMLNode, IXMLContentType)
  protected
    { IXMLContentType }
    function Get_Count: Integer;
    function Get_Sizeperloop: Integer;
    function Get_Applyvariance: Boolean;
    function Get_Variancetype: WideString;
    function Get_Foldername: WideString;
    function Get_Filenameformat: WideString;
    function Get_Loop_bpm: Integer;
    function Get_Content_type: WideString;
    procedure Set_Count(Value: Integer);
    procedure Set_Sizeperloop(Value: Integer);
    procedure Set_Applyvariance(Value: Boolean);
    procedure Set_Variancetype(Value: WideString);
    procedure Set_Foldername(Value: WideString);
    procedure Set_Filenameformat(Value: WideString);
    procedure Set_Loop_bpm(Value: Integer);
    procedure Set_Content_type(Value: WideString);
  end;

{ TXMLAdditionalFilesType }

  TXMLAdditionalFilesType = class(TXMLNodeCollection, IXMLAdditionalFilesType)
  protected
    { IXMLAdditionalFilesType }
    function Get_DataFolder(Index: Integer): IXMLDataFolderType;
    function Add: IXMLDataFolderType;
    function Insert(const Index: Integer): IXMLDataFolderType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLDataFolderType }

  TXMLDataFolderType = class(TXMLNodeCollection, IXMLDataFolderType)
  protected
    { IXMLDataFolderType }
    function Get_Name: WideString;
    function Get_File_(Index: Integer): IXMLFileType;
    procedure Set_Name(Value: WideString);
    function Add: IXMLFileType;
    function Insert(const Index: Integer): IXMLFileType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFileType }

  TXMLFileType = class(TXMLNode, IXMLFileType)
  protected
    { IXMLFileType }
    function Get_Size: Int64;
    procedure Set_Size(Value: Int64);
  end;

{ TXMLFileSystemType }

  TXMLFileSystemType = class(TXMLNodeCollection, IXMLFileSystemType)
  protected
    { IXMLFileSystemType }
    function Get_Folder(Index: Integer): IXMLFolderType;
    function Add: IXMLFolderType;
    function Insert(const Index: Integer): IXMLFolderType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLFolderType }

  TXMLFolderType = class(TXMLNodeCollection, IXMLFolderType)
  protected
    { IXMLFolderType }
    function Get_Name: WideString;
    function Get_File_(Index: Integer): IXMLFileType;
    procedure Set_Name(Value: WideString);
    function Add: IXMLFileType;
    function Insert(const Index: Integer): IXMLFileType;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetSampleLibraryDB(Doc: IXMLDocument): IXMLSampleLibraryDBType;
function LoadSampleLibraryDB(const FileName: WideString): IXMLSampleLibraryDBType;
function NewSampleLibraryDB: IXMLSampleLibraryDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetSampleLibraryDB(Doc: IXMLDocument): IXMLSampleLibraryDBType;
begin
  Result := Doc.GetDocBinding('SampleLibraryDB', TXMLSampleLibraryDBType, TargetNamespace) as IXMLSampleLibraryDBType;
end;

function LoadSampleLibraryDB(const FileName: WideString): IXMLSampleLibraryDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('SampleLibraryDB', TXMLSampleLibraryDBType, TargetNamespace) as IXMLSampleLibraryDBType;
end;

function NewSampleLibraryDB: IXMLSampleLibraryDBType;
begin
  Result := NewXMLDocument.GetDocBinding('SampleLibraryDB', TXMLSampleLibraryDBType, TargetNamespace) as IXMLSampleLibraryDBType;
end;

{ TXMLSampleLibraryDBType }

procedure TXMLSampleLibraryDBType.AfterConstruction;
begin
  RegisterChildNode('SLibraryItem', TXMLSLibraryItemType);
  ItemTag := 'SLibraryItem';
  ItemInterface := IXMLSLibraryItemType;
  inherited;
end;

function TXMLSampleLibraryDBType.Get_SLibraryItem(Index: Integer): IXMLSLibraryItemType;
begin
  Result := List[Index] as IXMLSLibraryItemType;
end;

function TXMLSampleLibraryDBType.Add: IXMLSLibraryItemType;
begin
  Result := AddItem(-1) as IXMLSLibraryItemType;
end;

function TXMLSampleLibraryDBType.Insert(const Index: Integer): IXMLSLibraryItemType;
begin
  Result := AddItem(Index) as IXMLSLibraryItemType;
end;

{ TXMLSLibraryItemType }

procedure TXMLSLibraryItemType.AfterConstruction;
begin
  RegisterChildNode('Categorization', TXMLCategorizationType);
  RegisterChildNode('ContentFlags', TXMLContentFlagsType);
  RegisterChildNode('LibraryContent', TXMLLibraryContentType);
  RegisterChildNode('AdditionalFiles', TXMLAdditionalFilesType);
  RegisterChildNode('FileSystem', TXMLFileSystemType);
  inherited;
end;

function TXMLSLibraryItemType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLSLibraryItemType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_Manufacturer: WideString;
begin
  Result := ChildNodes['Manufacturer'].Text;
end;

procedure TXMLSLibraryItemType.Set_Manufacturer(Value: WideString);
begin
  ChildNodes['Manufacturer'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_DiskSpaceRequired: Int64;
begin
  Result := ChildNodes['DiskSpaceRequired'].NodeValue;
end;

procedure TXMLSLibraryItemType.Set_DiskSpaceRequired(Value: Int64);
begin
  ChildNodes['DiskSpaceRequired'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_Price: Integer;
begin
  Result := ChildNodes['Price'].NodeValue;
end;

procedure TXMLSLibraryItemType.Set_Price(Value: Integer);
begin
  ChildNodes['Price'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_ReleaseYear: Integer;
begin
  Result := ChildNodes['ReleaseYear'].NodeValue;
end;

procedure TXMLSLibraryItemType.Set_ReleaseYear(Value: Integer);
begin
  ChildNodes['ReleaseYear'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_DiscFormat: WideString;
begin
  Result := ChildNodes['DiscFormat'].Text;
end;

procedure TXMLSLibraryItemType.Set_DiscFormat(Value: WideString);
begin
  ChildNodes['DiscFormat'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_NumDiscs: Integer;
begin
  Result := ChildNodes['NumDiscs'].NodeValue;
end;

procedure TXMLSLibraryItemType.Set_NumDiscs(Value: Integer);
begin
  ChildNodes['NumDiscs'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_Categorization: IXMLCategorizationType;
begin
  Result := ChildNodes['Categorization'] as IXMLCategorizationType;
end;

function TXMLSLibraryItemType.Get_ContentFlags: IXMLContentFlagsType;
begin
  Result := ChildNodes['ContentFlags'] as IXMLContentFlagsType;
end;

function TXMLSLibraryItemType.Get_LibraryContent: IXMLLibraryContentType;
begin
  Result := ChildNodes['LibraryContent'] as IXMLLibraryContentType;
end;

function TXMLSLibraryItemType.Get_AdditionalFiles: IXMLAdditionalFilesType;
begin
  Result := ChildNodes['AdditionalFiles'] as IXMLAdditionalFilesType;
end;

function TXMLSLibraryItemType.Get_FileSystem: IXMLFileSystemType;
begin
  Result := ChildNodes['FileSystem'] as IXMLFileSystemType;
end;

function TXMLSLibraryItemType.Get_PurchaseDiaryAction: WideString;
begin
  Result := ChildNodes['PurchaseDiaryAction'].Text;
end;

procedure TXMLSLibraryItemType.Set_PurchaseDiaryAction(Value: WideString);
begin
  ChildNodes['PurchaseDiaryAction'].NodeValue := Value;
end;

function TXMLSLibraryItemType.Get_ProductDescription: WideString;
begin
  Result := ChildNodes['ProductDescription'].Text;
end;

procedure TXMLSLibraryItemType.Set_ProductDescription(Value: WideString);
begin
  ChildNodes['ProductDescription'].NodeValue := Value;
end;

{ TXMLSLibraryItemTypeList }

function TXMLSLibraryItemTypeList.Add: IXMLSLibraryItemType;
begin
  Result := AddItem(-1) as IXMLSLibraryItemType;
end;

function TXMLSLibraryItemTypeList.Insert(const Index: Integer): IXMLSLibraryItemType;
begin
  Result := AddItem(Index) as IXMLSLibraryItemType;
end;
function TXMLSLibraryItemTypeList.Get_Item(Index: Integer): IXMLSLibraryItemType;
begin
  Result := List[Index] as IXMLSLibraryItemType;
end;

{ TXMLCategorizationType }

function TXMLCategorizationType.Get_MainCategory: WideString;
begin
  Result := ChildNodes['MainCategory'].Text;
end;

procedure TXMLCategorizationType.Set_MainCategory(Value: WideString);
begin
  ChildNodes['MainCategory'].NodeValue := Value;
end;

function TXMLCategorizationType.Get_SubCategory: WideString;
begin
  Result := ChildNodes['SubCategory'].Text;
end;

procedure TXMLCategorizationType.Set_SubCategory(Value: WideString);
begin
  ChildNodes['SubCategory'].NodeValue := Value;
end;

{ TXMLContentFlagsType }

function TXMLContentFlagsType.Get_Loops: Boolean;
begin
  Result := ChildNodes['Loops'].NodeValue;
end;

procedure TXMLContentFlagsType.Set_Loops(Value: Boolean);
begin
  ChildNodes['Loops'].NodeValue := Value;
end;

function TXMLContentFlagsType.Get_OneShots: Boolean;
begin
  Result := ChildNodes['OneShots'].NodeValue;
end;

procedure TXMLContentFlagsType.Set_OneShots(Value: Boolean);
begin
  ChildNodes['OneShots'].NodeValue := Value;
end;

function TXMLContentFlagsType.Get_ConstructionKits: Boolean;
begin
  Result := ChildNodes['ConstructionKits'].NodeValue;
end;

procedure TXMLContentFlagsType.Set_ConstructionKits(Value: Boolean);
begin
  ChildNodes['ConstructionKits'].NodeValue := Value;
end;

function TXMLContentFlagsType.Get_Multisamples: Boolean;
begin
  Result := ChildNodes['Multisamples'].NodeValue;
end;

procedure TXMLContentFlagsType.Set_Multisamples(Value: Boolean);
begin
  ChildNodes['Multisamples'].NodeValue := Value;
end;

{ TXMLLibraryContentType }

procedure TXMLLibraryContentType.AfterConstruction;
begin
  RegisterChildNode('Content', TXMLContentType);
  ItemTag := 'Content';
  ItemInterface := IXMLContentType;
  inherited;
end;

function TXMLLibraryContentType.Get_Content(Index: Integer): IXMLContentType;
begin
  Result := List[Index] as IXMLContentType;
end;

function TXMLLibraryContentType.Add: IXMLContentType;
begin
  Result := AddItem(-1) as IXMLContentType;
end;

function TXMLLibraryContentType.Insert(const Index: Integer): IXMLContentType;
begin
  Result := AddItem(Index) as IXMLContentType;
end;

{ TXMLContentType }

function TXMLContentType.Get_Count: Integer;
begin
  Result := AttributeNodes['count'].NodeValue;
end;

procedure TXMLContentType.Set_Count(Value: Integer);
begin
  SetAttribute('count', Value);
end;

function TXMLContentType.Get_Sizeperloop: Integer;
begin
  Result := AttributeNodes['sizeperloop'].NodeValue;
end;

procedure TXMLContentType.Set_Sizeperloop(Value: Integer);
begin
  SetAttribute('sizeperloop', Value);
end;

function TXMLContentType.Get_Applyvariance: Boolean;
begin
  Result := AttributeNodes['applyvariance'].NodeValue;
end;

procedure TXMLContentType.Set_Applyvariance(Value: Boolean);
begin
  SetAttribute('applyvariance', Value);
end;

function TXMLContentType.Get_Variancetype: WideString;
begin
  Result := AttributeNodes['variancetype'].Text;
end;

procedure TXMLContentType.Set_Variancetype(Value: WideString);
begin
  SetAttribute('variancetype', Value);
end;

function TXMLContentType.Get_Foldername: WideString;
begin
  Result := AttributeNodes['foldername'].Text;
end;

procedure TXMLContentType.Set_Foldername(Value: WideString);
begin
  SetAttribute('foldername', Value);
end;

function TXMLContentType.Get_Filenameformat: WideString;
begin
  Result := AttributeNodes['filenameformat'].Text;
end;

procedure TXMLContentType.Set_Filenameformat(Value: WideString);
begin
  SetAttribute('filenameformat', Value);
end;

function TXMLContentType.Get_Loop_bpm: Integer;
begin
  Result := AttributeNodes['loop_bpm'].NodeValue;
end;

procedure TXMLContentType.Set_Loop_bpm(Value: Integer);
begin
  SetAttribute('loop_bpm', Value);
end;

function TXMLContentType.Get_Content_type: WideString;
begin
  Result := AttributeNodes['content_type'].Text;
end;

procedure TXMLContentType.Set_Content_type(Value: WideString);
begin
  SetAttribute('content_type', Value);
end;

{ TXMLAdditionalFilesType }

procedure TXMLAdditionalFilesType.AfterConstruction;
begin
  RegisterChildNode('DataFolder', TXMLDataFolderType);
  ItemTag := 'DataFolder';
  ItemInterface := IXMLDataFolderType;
  inherited;
end;

function TXMLAdditionalFilesType.Get_DataFolder(Index: Integer): IXMLDataFolderType;
begin
  Result := List[Index] as IXMLDataFolderType;
end;

function TXMLAdditionalFilesType.Add: IXMLDataFolderType;
begin
  Result := AddItem(-1) as IXMLDataFolderType;
end;

function TXMLAdditionalFilesType.Insert(const Index: Integer): IXMLDataFolderType;
begin
  Result := AddItem(Index) as IXMLDataFolderType;
end;

{ TXMLDataFolderType }

procedure TXMLDataFolderType.AfterConstruction;
begin
  RegisterChildNode('File', TXMLFileType);
  ItemTag := 'File';
  ItemInterface := IXMLFileType;
  inherited;
end;

function TXMLDataFolderType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLDataFolderType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLDataFolderType.Get_File_(Index: Integer): IXMLFileType;
begin
  Result := List[Index] as IXMLFileType;
end;

function TXMLDataFolderType.Add: IXMLFileType;
begin
  Result := AddItem(-1) as IXMLFileType;
end;

function TXMLDataFolderType.Insert(const Index: Integer): IXMLFileType;
begin
  Result := AddItem(Index) as IXMLFileType;
end;

{ TXMLFileType }

function TXMLFileType.Get_Size: Int64;
begin
  Result := AttributeNodes['size'].NodeValue;
end;

procedure TXMLFileType.Set_Size(Value: Int64);
begin
  SetAttribute('size', Value);
end;

{ TXMLFileSystemType }

procedure TXMLFileSystemType.AfterConstruction;
begin
  RegisterChildNode('Folder', TXMLFolderType);
  ItemTag := 'Folder';
  ItemInterface := IXMLFolderType;
  inherited;
end;

function TXMLFileSystemType.Get_Folder(Index: Integer): IXMLFolderType;
begin
  Result := List[Index] as IXMLFolderType;
end;

function TXMLFileSystemType.Add: IXMLFolderType;
begin
  Result := AddItem(-1) as IXMLFolderType;
end;

function TXMLFileSystemType.Insert(const Index: Integer): IXMLFolderType;
begin
  Result := AddItem(Index) as IXMLFolderType;
end;

{ TXMLFolderType }

procedure TXMLFolderType.AfterConstruction;
begin
  RegisterChildNode('File', TXMLFileType);
  ItemTag := 'File';
  ItemInterface := IXMLFileType;
  inherited;
end;

function TXMLFolderType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLFolderType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

function TXMLFolderType.Get_File_(Index: Integer): IXMLFileType;
begin
  Result := List[Index] as IXMLFileType;
end;

function TXMLFolderType.Add: IXMLFileType;
begin
  Result := AddItem(-1) as IXMLFileType;
end;

function TXMLFolderType.Insert(const Index: Integer): IXMLFileType;
begin
  Result := AddItem(Index) as IXMLFileType;
end;

end. 