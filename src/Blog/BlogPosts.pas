
{***************************************************************************************************************}
{                                                                                                               }
{                                               XML Data Binding                                                }
{                                                                                                               }
{         Generated on: 27.5.2009 23:45:15                                                                      }
{       Generated from: C:\CodeProjects\ElektroMania\data\Web\Miscellaneous\leethaxors\Template\BlogPosts.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\Web\Miscellaneous\leethaxors\Template\BlogPosts.xdb   }
{                                                                                                               }
{***************************************************************************************************************}

unit BlogPosts;

interface

uses xmldom, XMLDoc, XMLIntf;

type

{ Forward Decls }

  IXMLBlogPostsType = interface;
  IXMLPostType = interface;
  IXMLPostTypeList = interface;
  IXMLBodyTextType = interface;
  IXMLCommentsType = interface;
  IXMLCommentType = interface;
  IXMLTagsType = interface;

{ IXMLBlogPostsType }

  IXMLBlogPostsType = interface(IXMLNodeCollection)
    ['{3DEE806F-B6DD-4A53-85C4-646F4E7D0071}']
    { Property Accessors }
    function Get_Post(Index: Integer): IXMLPostType;
    { Methods & Properties }
    function Add: IXMLPostType;
    function Insert(const Index: Integer): IXMLPostType;
    property Post[Index: Integer]: IXMLPostType read Get_Post; default;
  end;

{ IXMLPostType }

  IXMLPostType = interface(IXMLNode)
    ['{A7382A09-663B-49EA-985A-A2C0F140F64E}']
    { Property Accessors }
    function Get_PostedBy: WideString;
    function Get_PostDate: WideString;
    function Get_Title: WideString;
    function Get_BodyText: IXMLBodyTextType;
    function Get_Comments: IXMLCommentsType;
    function Get_Tags: IXMLTagsType;
    procedure Set_PostedBy(Value: WideString);
    procedure Set_PostDate(Value: WideString);
    procedure Set_Title(Value: WideString);
    { Methods & Properties }
    property PostedBy: WideString read Get_PostedBy write Set_PostedBy;
    property PostDate: WideString read Get_PostDate write Set_PostDate;
    property Title: WideString read Get_Title write Set_Title;
    property BodyText: IXMLBodyTextType read Get_BodyText;
    property Comments: IXMLCommentsType read Get_Comments;
    property Tags: IXMLTagsType read Get_Tags;
  end;

{ IXMLPostTypeList }

  IXMLPostTypeList = interface(IXMLNodeCollection)
    ['{B6B7AC14-82B9-4AB4-B5EA-FAD96190487B}']
    { Methods & Properties }
    function Add: IXMLPostType;
    function Insert(const Index: Integer): IXMLPostType;
    function Get_Item(Index: Integer): IXMLPostType;
    property Items[Index: Integer]: IXMLPostType read Get_Item; default;
  end;

{ IXMLBodyTextType }

  IXMLBodyTextType = interface(IXMLNodeCollection)
    ['{F27419A9-A3AB-43BE-9EE3-AEA3E227B37F}']
    { Property Accessors }
    function Get_Paragraph(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Paragraph: WideString): IXMLNode;
    function Insert(const Index: Integer; const Paragraph: WideString): IXMLNode;
    property Paragraph[Index: Integer]: WideString read Get_Paragraph; default;
  end;

{ IXMLCommentsType }

  IXMLCommentsType = interface(IXMLNodeCollection)
    ['{4C7244AE-778C-4C4B-AB0A-DB5B4630353D}']
    { Property Accessors }
    function Get_Comment(Index: Integer): IXMLCommentType;
    { Methods & Properties }
    function Add: IXMLCommentType;
    function Insert(const Index: Integer): IXMLCommentType;
    property Comment[Index: Integer]: IXMLCommentType read Get_Comment; default;
  end;

{ IXMLCommentType }

  IXMLCommentType = interface(IXMLNode)
    ['{F375B48C-3326-4EE2-9D34-72C6996631BE}']
    { Property Accessors }
    function Get_Commentdate: WideString;
    function Get_Postedby: WideString;
    procedure Set_Commentdate(Value: WideString);
    procedure Set_Postedby(Value: WideString);
    { Methods & Properties }
    property Commentdate: WideString read Get_Commentdate write Set_Commentdate;
    property Postedby: WideString read Get_Postedby write Set_Postedby;
  end;

{ IXMLTagsType }

  IXMLTagsType = interface(IXMLNodeCollection)
    ['{E52E7253-B760-48A8-AAAF-B9BA2DE2B222}']
    { Property Accessors }
    function Get_Tag(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const Tag: WideString): IXMLNode;
    function Insert(const Index: Integer; const Tag: WideString): IXMLNode;
    property Tag[Index: Integer]: WideString read Get_Tag; default;
  end;

{ Forward Decls }

  TXMLBlogPostsType = class;
  TXMLPostType = class;
  TXMLPostTypeList = class;
  TXMLBodyTextType = class;
  TXMLCommentsType = class;
  TXMLCommentType = class;
  TXMLTagsType = class;

{ TXMLBlogPostsType }

  TXMLBlogPostsType = class(TXMLNodeCollection, IXMLBlogPostsType)
  protected
    { IXMLBlogPostsType }
    function Get_Post(Index: Integer): IXMLPostType;
    function Add: IXMLPostType;
    function Insert(const Index: Integer): IXMLPostType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLPostType }

  TXMLPostType = class(TXMLNode, IXMLPostType)
  protected
    { IXMLPostType }
    function Get_PostedBy: WideString;
    function Get_PostDate: WideString;
    function Get_Title: WideString;
    function Get_BodyText: IXMLBodyTextType;
    function Get_Comments: IXMLCommentsType;
    function Get_Tags: IXMLTagsType;
    procedure Set_PostedBy(Value: WideString);
    procedure Set_PostDate(Value: WideString);
    procedure Set_Title(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLPostTypeList }

  TXMLPostTypeList = class(TXMLNodeCollection, IXMLPostTypeList)
  protected
    { IXMLPostTypeList }
    function Add: IXMLPostType;
    function Insert(const Index: Integer): IXMLPostType;
    function Get_Item(Index: Integer): IXMLPostType;
  end;

{ TXMLBodyTextType }

  TXMLBodyTextType = class(TXMLNodeCollection, IXMLBodyTextType)
  protected
    { IXMLBodyTextType }
    function Get_Paragraph(Index: Integer): WideString;
    function Add(const Paragraph: WideString): IXMLNode;
    function Insert(const Index: Integer; const Paragraph: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCommentsType }

  TXMLCommentsType = class(TXMLNodeCollection, IXMLCommentsType)
  protected
    { IXMLCommentsType }
    function Get_Comment(Index: Integer): IXMLCommentType;
    function Add: IXMLCommentType;
    function Insert(const Index: Integer): IXMLCommentType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLCommentType }

  TXMLCommentType = class(TXMLNode, IXMLCommentType)
  protected
    { IXMLCommentType }
    function Get_Commentdate: WideString;
    function Get_Postedby: WideString;
    procedure Set_Commentdate(Value: WideString);
    procedure Set_Postedby(Value: WideString);
  end;

{ TXMLTagsType }

  TXMLTagsType = class(TXMLNodeCollection, IXMLTagsType)
  protected
    { IXMLTagsType }
    function Get_Tag(Index: Integer): WideString;
    function Add(const Tag: WideString): IXMLNode;
    function Insert(const Index: Integer; const Tag: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetBlogPosts(Doc: IXMLDocument): IXMLBlogPostsType;
function LoadBlogPosts(const FileName: WideString): IXMLBlogPostsType;
function NewBlogPosts: IXMLBlogPostsType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetBlogPosts(Doc: IXMLDocument): IXMLBlogPostsType;
begin
  Result := Doc.GetDocBinding('BlogPosts', TXMLBlogPostsType, TargetNamespace) as IXMLBlogPostsType;
end;

function LoadBlogPosts(const FileName: WideString): IXMLBlogPostsType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('BlogPosts', TXMLBlogPostsType, TargetNamespace) as IXMLBlogPostsType;
end;

function NewBlogPosts: IXMLBlogPostsType;
begin
  Result := NewXMLDocument.GetDocBinding('BlogPosts', TXMLBlogPostsType, TargetNamespace) as IXMLBlogPostsType;
end;

{ TXMLBlogPostsType }

procedure TXMLBlogPostsType.AfterConstruction;
begin
  RegisterChildNode('Post', TXMLPostType);
  ItemTag := 'Post';
  ItemInterface := IXMLPostType;
  inherited;
end;

function TXMLBlogPostsType.Get_Post(Index: Integer): IXMLPostType;
begin
  Result := List[Index] as IXMLPostType;
end;

function TXMLBlogPostsType.Add: IXMLPostType;
begin
  Result := AddItem(-1) as IXMLPostType;
end;

function TXMLBlogPostsType.Insert(const Index: Integer): IXMLPostType;
begin
  Result := AddItem(Index) as IXMLPostType;
end;

{ TXMLPostType }

procedure TXMLPostType.AfterConstruction;
begin
  RegisterChildNode('BodyText', TXMLBodyTextType);
  RegisterChildNode('Comments', TXMLCommentsType);
  RegisterChildNode('Tags', TXMLTagsType);
  inherited;
end;

function TXMLPostType.Get_PostedBy: WideString;
begin
  Result := ChildNodes['PostedBy'].Text;
end;

procedure TXMLPostType.Set_PostedBy(Value: WideString);
begin
  ChildNodes['PostedBy'].NodeValue := Value;
end;

function TXMLPostType.Get_PostDate: WideString;
begin
  Result := ChildNodes['PostDate'].Text;
end;

procedure TXMLPostType.Set_PostDate(Value: WideString);
begin
  ChildNodes['PostDate'].NodeValue := Value;
end;

function TXMLPostType.Get_Title: WideString;
begin
  Result := ChildNodes['Title'].Text;
end;

procedure TXMLPostType.Set_Title(Value: WideString);
begin
  ChildNodes['Title'].NodeValue := Value;
end;

function TXMLPostType.Get_BodyText: IXMLBodyTextType;
begin
  Result := ChildNodes['BodyText'] as IXMLBodyTextType;
end;

function TXMLPostType.Get_Comments: IXMLCommentsType;
begin
  Result := ChildNodes['Comments'] as IXMLCommentsType;
end;

function TXMLPostType.Get_Tags: IXMLTagsType;
begin
  Result := ChildNodes['Tags'] as IXMLTagsType;
end;

{ TXMLPostTypeList }

function TXMLPostTypeList.Add: IXMLPostType;
begin
  Result := AddItem(-1) as IXMLPostType;
end;

function TXMLPostTypeList.Insert(const Index: Integer): IXMLPostType;
begin
  Result := AddItem(Index) as IXMLPostType;
end;
function TXMLPostTypeList.Get_Item(Index: Integer): IXMLPostType;
begin
  Result := List[Index] as IXMLPostType;
end;

{ TXMLBodyTextType }

procedure TXMLBodyTextType.AfterConstruction;
begin
  ItemTag := 'Paragraph';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLBodyTextType.Get_Paragraph(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLBodyTextType.Add(const Paragraph: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Paragraph;
end;

function TXMLBodyTextType.Insert(const Index: Integer; const Paragraph: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Paragraph;
end;

{ TXMLCommentsType }

procedure TXMLCommentsType.AfterConstruction;
begin
  RegisterChildNode('Comment', TXMLCommentType);
  ItemTag := 'Comment';
  ItemInterface := IXMLCommentType;
  inherited;
end;

function TXMLCommentsType.Get_Comment(Index: Integer): IXMLCommentType;
begin
  Result := List[Index] as IXMLCommentType;
end;

function TXMLCommentsType.Add: IXMLCommentType;
begin
  Result := AddItem(-1) as IXMLCommentType;
end;

function TXMLCommentsType.Insert(const Index: Integer): IXMLCommentType;
begin
  Result := AddItem(Index) as IXMLCommentType;
end;

{ TXMLCommentType }

function TXMLCommentType.Get_Commentdate: WideString;
begin
  Result := AttributeNodes['commentdate'].Text;
end;

procedure TXMLCommentType.Set_Commentdate(Value: WideString);
begin
  SetAttribute('commentdate', Value);
end;

function TXMLCommentType.Get_Postedby: WideString;
begin
  Result := AttributeNodes['postedby'].Text;
end;

procedure TXMLCommentType.Set_Postedby(Value: WideString);
begin
  SetAttribute('postedby', Value);
end;

{ TXMLTagsType }

procedure TXMLTagsType.AfterConstruction;
begin
  ItemTag := 'Tag';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLTagsType.Get_Tag(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLTagsType.Add(const Tag: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Tag;
end;

function TXMLTagsType.Insert(const Index: Integer; const Tag: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Tag;
end;

end. 