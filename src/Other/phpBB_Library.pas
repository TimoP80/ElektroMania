unit phpBB_Library;

interface

uses  Windows, Variants, Forms, Classes, JclFileUtils, SysUtils,
  Mainform, GameEngineConfig,
  ComCtrls, StdCtrls, BlogPosts, BlogUsers, dateutils, RecordLabels,
  artistpool_predefined,
  MD5, HardwareEquipment, XMLIntf,
  msxmldom,
  MusicSceneDB, Scenegroups, XMLDoc, Engine_FileSystemFunctions,
  predefined_songs, PredefinedReleases,
  ConfigScript, GameStructures, WebSnippets;

const
  POST_NORMAL   = 0;
  POST_STICKY   = 1;
  POST_ANNOUNCE = 2;
  POST_GLOBAL   = 3;



// phpBB related functions
function AdjustDBTimeForDisplay(time: tdatetime): TDateTime;
function AdjustDBTimeForStorage(time: tdatetime): TDateTime;
procedure phpBB_MySqlGetSessionsToListView(listview: TListView; tableprefix: string);
function phpBB_GetPostIDByName(str: string; topicid: integer;
  forumid: integer; tableprefix: string): integer;
procedure phpBB_MySqlGetUserPostsForCombobox(combobox: TComboBox;
  user_id: integer; topic_id: integer; forum_id: integer; tableprefix: string);
procedure phpBB_MySqlGetConfigToListView(listview: TListView; tableprefix: string);
procedure phpBB_RefreshBoardStats(tableprefix: string);
function phpBB_GetTopicIDByName(str: string; tableprefix: string): integer;
procedure phpBB_MySqlGetTopicsForCombobox(combobox: TComboBox; tableprefix: string);
procedure phpBB_MySqlGetForumsForCombobox(combobox: TComboBox; tableprefix: string);
procedure phpBB_MySqlGetUsersForCombobox(combobox: TComboBox; tableprefix: string);
function phpBB_GetForumIDByName(str: string; tableprefix: string): integer;
function phpBB_GetUserIDByName(str: string; tableprefix: string): integer;
function phpBB_ReplyToPost(topicname: string; Text: string; username: string;
  dateref: TDateTime; userid: integer; forumid: integer; tableprefix: string;
  thetopicid: integer; lock_topic: boolean = False): boolean;
function phpBB_CreateNewPost(topicname: string; Text: string;
  username: string; dateref: TDateTime; userid: integer; forumid: integer;
  tableprefix: string): boolean;
procedure phpBB_MySqlGetDatabasesForCombobox(combobox: TComboBox);
function phpBB_CheckPostExistsByName(topicname: string; tableprefix: string): boolean;
function phpBB_GenerateTopicURL(topicid: integer; forumid: integer): string;
function phpBB_EditPost(dateref: TDateTime; post_id: integer;
  topic_id: integer; forum_id: integer; user_id: integer; new_text: string;
  new_topic: string; tableprefix: string; edit_user: string;
  topic_type: integer = POST_NORMAL; lock_topic: boolean = False;
  edit_reason: string = ''): boolean;
procedure phpBB_MySqlGetAllPostsForCombobox(combobox: TComboBox;
  topic_id: integer; forum_id: integer; tableprefix: string);
procedure phpBB_CleanUpPosts(tableprefix: string);
procedure RunQuery (qry: string);
function GetQueryData (key: string): string;


implementation

uses Engine_MySQLDBEngine, WebSiteIndexEditor,Engine_WebSiteSystem, DB;

procedure phpBB_MySqlGetAllPostsForCombobox(combobox: TComboBox;
  topic_id: integer; forum_id: integer; tableprefix: string);
var
  u: integer;
  exec: boolean;
begin
  combobox.Clear;
 // dbresult := TMysqlResult.Create(dbclient, rtUsed);
 DBEngine.usrmyqry1.SQL.text :=  'SELECT * FROM ' + tableprefix +
    'posts WHERE topic_id = ' + IntToStr(topic_Id) + ' AND forum_id = ' +
    IntToStr(forum_id) + ' ORDER BY post_time ASC';
  DBEngine.usrmyqry1.Execute;

  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('post_text').AsString);
    DBEngine.usrmyqry1.Next;
  end;
end;

procedure phpBB_MySqlGetUserPostsForCombobox(combobox: TComboBox;
  user_id: integer; topic_id: integer; forum_id: integer; tableprefix: string);
var
  u: integer;
  exec: boolean;
begin
  combobox.Clear;
 // dbresult := TMysqlResult.Create(dbclient, rtUsed);
  DBEngine.usrmyqry1.SQL.text := 'SELECT * FROM ' + tableprefix +
    'posts WHERE poster_id = ' + IntToStr(user_id) + ' AND topic_id = ' +
    IntToStr(topic_Id) + ' AND forum_id = ' + IntToStr(forum_id) +
    ' ORDER BY post_time ASC';
    DBEngine.usrmyqry1.Execute;

  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('post_text').AsString);
    DBEngine.usrmyqry1.Next;
  end;
end;


procedure phpBB_MySqlGetTopicsForCombobox(combobox: TComboBox; tableprefix: string);
var

  u: integer;
  query: string;
  exec: boolean;
begin
  combobox.Clear;
//  dbresult := TMysqlResult.Create(dbclient, rtUsed);
  query := 'SELECT * FROM ' + tableprefix +
    'topics ORDER BY topic_title ASC';
  DBEngine.usrmyqry1.SQL.text := query;
  DBEngine.usrmyqry1.Execute;
  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('topic_title').AsString);
    DBEngine.usrmyqry1.Next;
  end;
//  dbresult.Free;
end;

procedure phpBB_MySqlGetConfigToListView(listview: TListView; tableprefix: string);
var
  item: TListItem;
  u: integer;
  exec: boolean;
begin
//  dbresult := TMysqlResult.Create(dbclient, rtUsed);
//  dbresult := DBClient.query('SELECT * FROM ' + tableprefix + 'config', True, exec);
 DBEngine.usrmyqry1.SQL.text := 'SELECT * FROM ' + tableprefix + 'config';
   DBEngine.usrmyqry1.Execute;
  listview.items.Clear;

  for u := 0 to  DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    item := listview.items.add;
    item.Caption := DBEngine.usrmyqry1.fieldbyname('config_name').asstring;
    item.subitems.add(DBEngine.usrmyqry1.FieldByName('config_value').asstring);
    item.subitems.add(DBEngine.usrmyqry1.FieldByName('is_dynamic').asstring);

    //combobox.items.add(dbresult.FieldValueByName('forum_name'));
    DBEngine.usrmyqry1.Next;
      end;

end;


procedure phpBB_MySqlGetSessionsToListView(listview: TListView; tableprefix: string);
var
  item: TListItem;
  userid, u: integer;
  username: string;
  sessionid: string;
  sessionstart: tdatetime;
  sessionlastvisit: Tdatetime;

  exec: boolean;
begin
  DBEngine.usrmyqry1.sql.text := 'SELECT * FROM ' + tableprefix + 'sessions';
  DBEngine.usrmyqry1.execute;
  listview.items.Clear;
  //if exec = False then
  //begin
  //  debug('phpBB_MySqlGetSessionsToListView(' + listview.Name + ', ' +
  //    tableprefix + '): ERROR=' + DBClient.lasterror);
  //  exit;
  //end;

  for u := 0 to DBEngine.usrmyqry1.recordcount - 1 do
  begin

    userid := StrToInt(DBEngine.usrmyqry1.FieldByName('session_user_id').AsVariant);
    //userdata := phpBB_GetUserByID(userid, tableprefix);
    dbengine.usruser.SQL.text := 'SELECT * FROM ' + tableprefix +
    'users WHERE user_id = ' + IntToStr(userid);
    dbengine.usruser.Execute;

    username := DBEngine.usruser.FieldByName('username').asstring;
    item := listview.items.add;
    item.Caption := username;
    item.subitems.add(DBEngine.usrmyqry1.FieldByName('session_id').AsString);
    sessionstart := UnixToDateTime(StrToInt(DBEngine.usrmyqry1.FieldByName('session_start').asstring));
    sessionlastvisit := UnixToDateTime(
      StrToInt(DBEngine.usrmyqry1.FieldByName('session_last_visit').asstring));
    item.subitems.add(datetimetostr(sessionstart));
    item.subitems.add(datetimetostr(sessionlastvisit));
    item.subitems.add(DBEngine.usrmyqry1.FieldByName('session_page').AsString);

    //combobox.items.add(dbresult.FieldValueByName('forum_name'));
    DBEngine.usrmyqry1.Next;
    //dbresult.Next;
  end;
end;


procedure phpBB_MySqlGetForumsForCombobox(combobox: TComboBox; tableprefix: string);
var
  u: integer;
  exec: boolean;
begin
  combobox.Clear;
 // dbresult := TMysqlResult.Create(dbclient, rtUsed);
 DBEngine.usrmyqry1.SQL.text := 'SELECT * FROM ' + tableprefix +
    'forums WHERE forum_type = 1';
    DBEngine.usrmyqry1.Execute;
 // dbresult := DBClient.query('SELECT * FROM ' + tableprefix +
 //   'forums WHERE forum_type = 1', True, exec);
  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('forum_name').AsString);
    DBEngine.usrmyqry1.Next;
  end;
 // dbresult.Free;
end;

function phpBB_GetUserIDByName(str: string; tableprefix: string): integer;
var
  exec: boolean;
begin
//  dbresult := TMysqlResult.Create(dbclient, rtUsed);
DBEngine.usrmyqry1.SQL.text :=  'SELECT * FROM ' + tableprefix +
    'users WHERE username = ''' + str + '''';
DBEngine.usrmyqry1.Execute;


  if DBEngine.usrmyqry1.RecordCount = 1 then
  begin
    Result := StrToInt(DBEngine.usrmyqry1.FieldByName('user_id').AsString);
  end;

end;








function phpBB_GetPostIDByName(str: string; topicid: integer;
  forumid: integer; tableprefix: string): integer;
var
  u: integer;
  exec: boolean;
begin
  result:=-1;
  runquery('SELECT * FROM ' + tableprefix +
    'posts WHERE forum_id = ' + IntToStr(forumid) + ' AND topic_id = ' +
    IntToStr(topicid) + ' AND post_text = ''' + str + '''');

  //dbresult := DBClient.query('SELECT * FROM ' + tableprefix +
  //  'posts WHERE forum_id = ' + IntToStr(forumid) + ' AND topic_id = ' +
  //  IntToStr(topicid) + ' AND post_text = ''' + str + '''', True, exec);

  if DBEngine.usrmyqry1.RecordCount = 1 then
  begin
    Result := StrToInt(dbengine.usrmyqry1.fieldbyname('post_id').AsString);
  end;

end;


function phpBB_GetTopicIDByName(str: string; tableprefix: string): integer;
var
  u: integer;
  exec: boolean;
begin
  result:=-1;
  //dbresult := TMysqlResult.Create(dbclient, rtUsed);
  DBEngine.usrmyqry1.SQL.text := 'SELECT * FROM ' + tableprefix +
    'topics WHERE topic_title = ''' + str + ''' ORDER BY topic_title ASC';
  DBEngine.usrmyqry1.Execute;

  if DBEngine.usrmyqry1.RecordCount = 1 then
  begin
    Result := StrToInt(DBEngine.usrmyqry1.FieldByName('topic_id').AsString);
  end;
end;


function phpBB_GetForumIDByName(str: string; tableprefix: string): integer;
var
  u: integer;
  exec: boolean;
begin
  result:=-1;
 // dbresult := TMysqlResult.Create(dbclient, rtUsed);
 // dbresult := DBClient.query(, True, exec);
 DBEngine.usrmyqry1.SQL.text :=  'SELECT * FROM ' + tableprefix +
    'forums WHERE forum_name = ''' + str + ''' ORDER BY forum_name ASC';
  DBEngine.usrmyqry1.Execute;
  if DBEngine.usrmyqry1.RecordCount = 1 then
  begin
    Result := StrToInt(DBEngine.usrmyqry1.FieldByName('forum_id').AsString);
  end;

end;


procedure phpBB_MySqlGetDatabasesForCombobox(combobox: TComboBox);
var
  u: integer;
  query: string;

  exec: boolean;
begin
  combobox.Clear;
  Debug('Create result.');
  query := 'SHOW DATABASES';

//  thedbresult := TMysqlResult.Create(dbclient, rtStored);
  //thedbresult := DBClient.query(query, true, exec);
  DBEngine.usrmyqry1.SQL.Text := query;
  DBEngine.usrmyqry1.execute;
  //Debug('out of exec');

  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('database').asstring);
    DBEngine.usrmyqry1.Next;
  end;
end;

procedure phpBB_MySqlGetUsersForCombobox(combobox: TComboBox; tableprefix: string);
var
  u: integer;
  query: string;

  exec: boolean;
begin
  combobox.Clear;
  Debug('Create result.');
  query := 'SELECT * FROM ' + tableprefix +
    'users WHERE (user_type = 0) or (user_type = 3) ORDER BY username ASC';

//  thedbresult := TMysqlResult.Create(dbclient, rtStored);
  //thedbresult := DBClient.query(query, true, exec);
  DBEngine.usrmyqry1.SQL.Text := query;
  DBEngine.usrmyqry1.execute;
  //Debug('out of exec');

  for u := 0 to DBEngine.usrmyqry1.RecordCount - 1 do
  begin
    combobox.items.add(DBEngine.usrmyqry1.FieldByName('username').asstring);
    DBEngine.usrmyqry1.Next;
  end;
end;


function AdjustDBTimeForStorage(time: tdatetime): TDateTime;
var
  hour: integer;
begin
  hour := hourof(time);
  if hour = 0 then
    hour := 22
  else
    hour := hour - 2;

  time := recodehour(time, hour);
  Result := time;
end;


function AdjustDBTimeForDisplay(time: tdatetime): TDateTime;
var
  hour: integer;
begin
  Result := time;
  hour := hourof(Result);
  if hour + 2 = 24 then
  begin
    hour := 0;
    Result := Recodehour(Result, hour);
  end else
  begin
    hour := hour + 2;
    Result := recodehour(Result, hour);
  end;

  Result := time;
end;


function phpBB_GenerateTopicURL(topicid: integer; forumid: integer): string;
begin
  Result := 'viewtopic.php?f=' + IntToStr(forumid) + '&t=' + IntToStr(topicid);
end;




procedure CheckResult(res: boolean);
begin

end;

procedure phpBB_CleanUpPosts(tableprefix: string);
var
  exec: boolean;
begin


end;


procedure phpBB_RefreshBoardStats(tableprefix: string);
var
  exec: boolean;
begin
  debug('board stats update');
  debug('=> num_posts');

  DBEngine.usrmyqry1.SQL.text:= 'UPDATE ' + tableprefix +
    'config SET config_value = (SELECT count(post_id) FROM ' +
    tableprefix + 'posts) WHERE config_name = ''num_posts''';
//  Checkresult(exec);
DBEngine.usrmyqry1.Execute;
  debug('=> num_topics');
  DBEngine.usrmyqry1.SQL.text:='UPDATE ' + tableprefix +
    'config SET config_value = (SELECT count(topic_id) FROM ' +
    tableprefix + 'topics) WHERE config_name = ''num_topics''';
    DBEngine.usrmyqry1.Execute;
    //  Checkresult(exec);

end;

function phpBB_CheckPostExistsByName(topicname: string; tableprefix: string): boolean;
var
  res: boolean;
begin

  RunQuery('SELECT * FROM ' + tableprefix +
    'topics WHERE topic_title = ''' + topicname + '''');

    if DBEngine.usrmyqry1.RecordCount > 0 then
    begin
      debug('Seems like this post exists, returning true');
      Result := True;

    end else
    begin
      debug('Topic not found, possible to post');
      Result := False;
    end;

end;


function GetQueryData (key: string): string;
begin
result:=DBEngine.usrmyqry1.fieldbyname(key).AsString;
end;

procedure RunQuery (qry: string);
begin
  DBEngine.usrmyqry1.SQL.Text := qry;
  DBEngine.usrmyqry1.Execute;
end;
// Make real edits to the database, show edit count, user that edited the post and edit time
function phpBB_EditPost(dateref: TDateTime; post_id: integer;
  topic_id: integer; forum_id: integer; user_id: integer; new_text: string;
  new_topic: string; tableprefix: string; edit_user: string;
  topic_type: integer = POST_NORMAL; lock_topic: boolean = False;
  edit_reason: string = ''): boolean;
var
  exec: boolean;
  editcount: integer;
  conditions, topictext: string;
  seteditreason, topiclock, edit_topic, query: string;
  change_opts: string;
  subjecttext: string;
begin
  Result := True;
  topictext := new_text;
  topictext := StringReplace(topicText, '''', '\''', [rfReplaceAll]);
  topictext := replaceentities(topictext);
  if new_topic <> '' then
  begin
    subjecttext := new_topic;
    subjecttext := StringReplace(subjecttext, '''', '\''', [rfReplaceAll]);
    subjecttext := replaceentities(subjecttext);
    edit_topic  := ', post_subject = ''' + subjecttext + '''';

  end;

  if lock_topic = True then
  begin
    topiclock := ', topic_status = 1';
  end else
    topiclock := ', topic_status = 0';


  if topic_type <> POST_NORMAL then
  begin
    // change topic type

    Runquery('UPDATE ' + tableprefix + 'topics SET topic_type = ' +
      IntToStr(topic_type) + topiclock + ' WHERE topic_id = ' +
      IntToStr(topic_id) + ' AND forum_id = ' + IntToStr(forum_id));

  end;

  if edit_reason <> '' then
    seteditreason := ', post_edit_reason = ''' + edit_reason + '''';

  conditions := 'WHERE (topic_id = ' + IntToStr(topic_id) +
    ') AND (poster_id = ' + IntToStr(user_id) + ') AND (forum_id = ' +
    IntToStr(forum_id) + ') AND (post_id = ' + IntToStr(post_id) + ')';
  query := 'UPDATE ' + tableprefix + 'posts SET post_text = ''' +
    topictext + ''', post_checksum = ''' +
    lowercase(md5digesttostr(MD5String(topictext))) + '''' + edit_topic +
    seteditreason + ' ' + conditions;

  debug('query to execute = ' + query);
  Runquery(query);
  debug('Updating edit stats');
  RunQuery('SELECT * FROM ' + tableprefix + 'posts ' +conditions);

    editcount := StrToInt(Getquerydata('post_edit_count'));
    editcount := editcount + 1;

    query := 'UPDATE ' + tableprefix + 'posts SET post_edit_count = ' +
      IntToStr(editcount) + ', post_edit_user = ' +
      IntToStr(phpbb_getuseridbyname(edit_user, tableprefix)) +
      ', post_edit_time = ' + IntToStr(datetimetounix(dateref)) + ' ' + conditions;
   Runquery(query);
   // DBClient.query(query, False, exec);
    debug('Executing: ' + query);



end;

function GetLastInsertID: integer;
begin
  DBEngine.usrmyqry1.SQL.Text := 'SELECT LAST_INSERT_ID()';
DBEngine.usrmyqry1.Execute;
result := DBEngine.usrmyqry1.fieldbyname('LAST_INSERT_ID()').AsInteger;
end;

function phpBB_ReplyToPost(topicname: string; Text: string; username: string;
  dateref: TDateTime; userid: integer; forumid: integer; tableprefix: string;
  thetopicid: integer; lock_topic: boolean = False): boolean;
var
  subexec, exec: boolean;
  userpostcount, topiccount, postcount: integer;
  subquery, query: string;
  replies:  integer;
  topiclock, topictext: string;
  lastpostercolor: string;
  bbcode_uid: string;

  replies_real: integer;
  topicid, postid: integer;
begin
  // initially true but overridden if something goes wrong
  Result  := True;
  topictext := Text;
  topictext := StringReplace(topicText, '''', '\''', [rfReplaceAll]);
  topictext := replaceentities(topictext);
  topicid := thetopicid;
  bbcode_uid := generateuid;
  debug('dateref ' + datetimetostr(dateref));
(*

INSERT INTO `'+tableprefix+'topics` (`topic_id`, `forum_id`, `icon_id`, `topic_attachment`,
`topic_approved`, `topic_reported`, `topic_title`, `topic_poster`,
`topic_time`, `topic_time_limit`,
`topic_views`, `topic_replies`,
`topic_replies_real`, `topic_status`,
`topic_type`, `topic_first_post_id`,
`topic_first_poster_name`,
`topic_first_poster_colour`,
`topic_last_post_id`, `topic_last_poster_id`,
`topic_last_poster_name`, `topic_last_poster_colour`,
`topic_last_post_subject`, `topic_last_post_time`,
`topic_last_view_time`, `topic_moved_id`, `topic_bumped`,
`topic_bumper`, `poll_title`, `poll_start`, `poll_length`,
`poll_max_options`, `poll_last_vote`,
`poll_vote_change`) VALUES
(4, 3, 0, 0, 1, 0,
'Test Topic', 0, 0, 0, 1, 0, 0, 0, 0, 0,
'Admin', '', 0, 0, '', '', '', 0,
1269071054, 0, 0, 0, '', 0, 0, 1, 0, 0);




BACKUP FOR THIS SHIT

  query :=
    'INSERT INTO `'+tableprefix+'topics` (`topic_id`, `forum_id`, `icon_id`, `topic_attachment`,`topic_approved`, `topic_reported`, `topic_title`, `topic_poster`,' +
     '`topic_time`, `topic_time_limit`, `topic_views`,' + '`topic_replies`,' + '`topic_replies_real`, `topic_status`,' +
     '`topic_type`, `topic_first_post_id`,' + '`topic_first_poster_name`,          ' + '`topic_first_poster_colour`,         '
     + '`topic_last_post_id`, `topic_last_poster_id`, ' +
     '`topic_last_poster_name`, `topic_last_poster_colour`, '
     + '`topic_last_post_subject`, `topic_last_post_time`,    '
     + '`topic_last_view_time`, `topic_moved_id`, `topic_bumped`, '
      + '`topic_bumper`, `poll_title`, `poll_start`, `poll_length`,'
      + '`poll_max_options`, `poll_last_vote`,        ' + '`poll_vote_change`) VALUES                    ' + '(0, '
      + IntToStr(forumid) + ', 0, 0, 1, 0,                           ' + '''' +
    topicname + ''', ' + IntToStr(userid) + ', ' + IntToStr(DateTimeToUnix(dateref)) + ', 0, 1, 0, 0, 0, 0, 0, '''+
    username + ''', '''', 0, 0, '''', '''', '''',0, '+
'0, 0, 0, 0, '''', 0, 0, 1, 0, 0);';

*)




(*


*)

  DBEngine.usrmyqry1.SQL.text :=
    'INSERT INTO `' + tableprefix +
    'posts` (`post_id`,`topic_id`, `forum_id`, `poster_id`, `icon_id`, `poster_ip`,' +
    '`post_time`, `post_approved`, `post_reported`, ' +
    '`enable_bbcode`, `enable_smilies`, `enable_magic_url`,' +
    '`enable_sig`, `post_username`, `post_subject`,  ' +
    '`post_text`, `post_checksum`, `post_attachment`, ' +
    '`bbcode_bitfield`, `bbcode_uid`, `post_postcount`, ' +
    '`post_edit_time`, `post_edit_reason`, `post_edit_user`, ' +
    '`post_edit_count`, `post_edit_locked`) VALUES                   ' +
    '(NULL, ' + IntToStr(topicid) + ', ' + IntToStr(forumid) + ', ' +
    IntToStr(userid) + ', 0, ''127.0.0.1'', ' + IntToStr(DateTimeToUnix(dateref)) +
    ', ' + '1, 0, 1, 1, 1, 1, ''' + username + ''', ''' +
    StringReplace(topicname, '''', '\''', [rfReplaceAll]) + ''', ''' +
    topictext + ''', ''' + lowercase(md5digesttostr(MD5String(Text))) +
    ''', 0, '''', ''' + bbcode_uid + ''', 1, 0, '''', 0, 0, 0);';
  DBEngine.usrmyqry1.Execute;

//  dbresult := DBClient.query('SELECT LAST_INSERT_ID()', True, exec);
 // debug('post -- last insert id == ' + dbresult.currentrow^);
  postid := GetLastInsertID;

    // UPDATE last post time stuff etc
    debug('Post created');
    debug('ATtempting to vittu saatana topic by id');
   // topictemp := phpbb_gettopicbyid(topicid, tableprefix);
   // debug('Number of rows gotten: ' + IntToStr(topictemp.RowsCount));

   // get topic count

    debug('REPLIES PASKA');
    DBEngine.usrmyqry1.SQL.text := 'SELECT * FROM ' + tableprefix +
    'topics WHERE topic_id = ' + IntToStr(topicid);
;   DBEngine.usrmyqry1.Execute;

    replies := DBEngine.usrmyqry1.fieldbyname('topic_replies').AsInteger;
    debug('REPLIES_REAL PASKA');
    replies_real := DBEngine.usrmyqry1.fieldbyname('topic_replies_real').asInteger;
    replies  := replies + 1;
    replies_real := replies_real + 1;
  //  userdata := phpbb_getuserbyid(userid, tableprefix);
    dbengine.usruser.SQL.Text := 'SELECT * FROM phpbb_users WHERE user_id = '+inttostr(userid);
    dbengine.usruser.Execute;
    // get last poster colour
    lastpostercolor := dbengine.usruser.FieldByName('user_colour').AsString;
    if lock_topic = True then
    begin topiclock := ', topic_status = 1';
    end else
      topiclock := ', topic_status = 0';

    subquery := 'UPDATE phpbb_topics SET topic_replies = ' +
      IntToStr(replies) + ', topic_replies_real = ' + IntToStr(replies_real) +
      ', topic_last_post_time = ' + IntToStr(datetimetounix(dateref)) +
      ', topic_last_post_id = ' + IntToStr(postid) + topiclock +
      ', topic_last_poster_id = ' + IntToStr(userid) +
      ', topic_last_poster_name = ''' + username + ''', topic_last_poster_colour = ''' +
      lastpostercolor + ''' WHERE topic_id = ' + IntToStr(topicid);
     DBEngine.usrmyqry1.SQL.text := subquery;
      DBEngine.usrmyqry1.Execute;
    //DBClient.query(subquery, False, subexec);
      debug('Topic data update successful!');
      // Now forum data update
      debug('Update user ' + username + ' postcount');
      subquery := 'SELECT * FROM ' + tableprefix + 'users WHERE user_id = ' +
        IntToStr(userid);
      //dbresult := DBClient.query(subquery, True, subexec);
     DBEngine.usrmyqry1.SQL.text := subquery;
      DBEngine.usrmyqry1.Execute;
      userpostcount := StrToInt(DBEngine.usrmyqry1.FieldByName('user_posts').AsString);
      userpostcount := userpostcount + 1;

     DBEngine.usrmyqry1.SQL.text := 'UPDATE phpbb_users SET user_posts = ' +
        IntToStr(userpostcount) + ' WHERE user_id=' + IntToStr(userid);
      DBEngine.usrmyqry1.Execute;

     // DBClient.query('UPDATE phpbb_users SET user_posts = ' +
     //   IntToStr(userpostcount) + ' WHERE user_id=' + IntToStr(userid), False, subexec);

      debug('board stats update');
      phpBB_RefreshBoardStats(tableprefix);

      subquery := 'SELECT * FROM ' + tableprefix + 'forums WHERE forum_id = ' +
        IntToStr(forumid);
     // dbresult := DBClient.query(subquery, True, subexec);

     DBEngine.usrmyqry1.SQL.text := subquery;
      DBEngine.usrmyqry1.Execute;

      postcount := StrToInt(DBEngine.usrmyqry1.FieldByName('forum_posts').asstring);
      topiccount := StrToInt(DBEngine.usrmyqry1.FieldByName('forum_topics').AsString);
      Result := True;

      debug('number of forum posts: ' + IntToStr(postcount));
      postcount := postcount + 1;
      // also update post count
      subquery  := 'UPDATE phpbb_forums SET forum_posts = ' +
        IntToStr(postcount) + ', forum_last_poster_colour = ''' +
        lastpostercolor + ''', forum_last_post_time = ' +
        IntToStr(datetimetounix(dateref)) + ', forum_last_poster_name = ''' +
        username + ''', forum_last_poster_id = ' + IntToStr(userid) +
        ', forum_last_post_id = ' + IntToStr(postid) +
        ', forum_last_post_subject = ''' + topicname + ''' WHERE forum_id = ' +
        IntToStr(forumid);
     DBEngine.usrmyqry1.SQL.text := subquery;
      DBEngine.usrmyqry1.Execute;
   Result := True;
        //    debug('add topic_posted');
        //    DBClient.query(
        //      'INSERT INTO phpbb_topics_posted (`user_id`, `topic_id`, `topic_posted`) VALUES (' + IntToStr(userid) + ', ' + IntToStr(topicid) + ', 1);', False, subexec);
        //    debug('add topic_track');
        //    if subexec = True then
        //      Result := True;
        //    DBClient.query(
        //      'INSERT INTO phpbb_topics_track (`user_id`, `topic_id`, `forum_id`, `mark_time`) VALUES (' + IntToStr(userid) + ', ' + IntToStr(topicid) + ', ' + IntToStr(forumid) + ', ' + IntToStr(datetimetounix(dateref)) + ');', False, subexec);
        //    if subexec = True then
        //      Result := True;



end;


// This function attempts to create a new post

// AND IT FUCKING WORKS

// NEXT Up should be ReplyToPost

 // This is actually a generic function
 // so you can post any kinda shit with this yo!



function phpBB_CreateNewPost(topicname: string; Text: string;
  username: string; dateref: TDateTime; userid: integer; forumid: integer;
  tableprefix: string): boolean;
var
  subexec, exec: boolean;
  userpostcount, topiccount, postcount: integer;
  subquery, query: string;

  lastpostercolour: string;
  topictext: string;
  bbcode_uid: string;
  topicid, postid: integer;
begin
  // initially true but overridden if something goes wrong
  Result := True;
  bbcode_uid := generateuid;
  debug('dateref ' + datetimetostr(dateref));
(*

INSERT INTO `'+tableprefix+'topics` (`topic_id`, `forum_id`, `icon_id`, `topic_attachment`,
`topic_approved`, `topic_reported`, `topic_title`, `topic_poster`,
`topic_time`, `topic_time_limit`,
`topic_views`, `topic_replies`,
`topic_replies_real`, `topic_status`,
`topic_type`, `topic_first_post_id`,
`topic_first_poster_name`,
`topic_first_poster_colour`,
`topic_last_post_id`, `topic_last_poster_id`,
`topic_last_poster_name`, `topic_last_poster_colour`,
`topic_last_post_subject`, `topic_last_post_time`,
`topic_last_view_time`, `topic_moved_id`, `topic_bumped`,
`topic_bumper`, `poll_title`, `poll_start`, `poll_length`,
`poll_max_options`, `poll_last_vote`,
`poll_vote_change`) VALUES
(4, 3, 0, 0, 1, 0,
'Test Topic', 0, 0, 0, 1, 0, 0, 0, 0, 0,
'Admin', '', 0, 0, '', '', '', 0,
1269071054, 0, 0, 0, '', 0, 0, 1, 0, 0);




BACKUP FOR THIS SHIT

  query :=
    'INSERT INTO `'+tableprefix+'topics` (`topic_id`, `forum_id`, `icon_id`, `topic_attachment`,`topic_approved`, `topic_reported`, `topic_title`, `topic_poster`,' +
     '`topic_time`, `topic_time_limit`, `topic_views`,' + '`topic_replies`,' + '`topic_replies_real`, `topic_status`,' +
     '`topic_type`, `topic_first_post_id`,' + '`topic_first_poster_name`,          ' + '`topic_first_poster_colour`,         '
     + '`topic_last_post_id`, `topic_last_poster_id`, ' +
     '`topic_last_poster_name`, `topic_last_poster_colour`, '
     + '`topic_last_post_subject`, `topic_last_post_time`,    '
     + '`topic_last_view_time`, `topic_moved_id`, `topic_bumped`, '
      + '`topic_bumper`, `poll_title`, `poll_start`, `poll_length`,'
      + '`poll_max_options`, `poll_last_vote`,        ' + '`poll_vote_change`) VALUES                    ' + '(0, '
      + IntToStr(forumid) + ', 0, 0, 1, 0,                           ' + '''' +
    topicname + ''', ' + IntToStr(userid) + ', ' + IntToStr(DateTimeToUnix(dateref)) + ', 0, 1, 0, 0, 0, 0, 0, '''+
    username + ''', '''', 0, 0, '''', '''', '''',0, '+
'0, 0, 0, 0, '''', 0, 0, 1, 0, 0);';

*)

  query :=
    'INSERT INTO `' + tableprefix +
    'topics` (`topic_id`, `forum_id`, `icon_id`, `topic_attachment`,`topic_approved`, `topic_reported`, `topic_title`, `topic_poster`,'
    + '`topic_time`, `topic_time_limit`, `topic_views`,' + '`topic_replies`,' +
    '`topic_replies_real`, `topic_status`,' + '`topic_type`, `topic_first_post_id`,' +
    '`topic_first_poster_name`,          ' + '`topic_first_poster_colour`,         ' +
    '`topic_last_post_id`, `topic_last_poster_id`, ' +
    '`topic_last_poster_name`, `topic_last_poster_colour`, ' +
    '`topic_last_post_subject`, `topic_last_post_time`,    ' +
    '`topic_last_view_time`, `topic_moved_id`, `topic_bumped`, ' +
    '`topic_bumper`, `poll_title`, `poll_start`, `poll_length`,' +
    '`poll_max_options`, `poll_last_vote`,        ' +
    '`poll_vote_change`) VALUES                    ' + '(0, ' +
    IntToStr(forumid) + ', 0, 0, 1, 0,                           ' +
    '''' + stringreplace(topicname, '''', '\''', [rfReplaceAll]) +
    ''', ' + IntToStr(userid) + ', ' + IntToStr(DateTimeToUnix(dateref)) +
    ', 0, 0, 0, 0, 0, 0, 0, ''' + username + ''', '''', 0, 0, '''', '''', '''', 0, ' +
    '0, 0, 0, 0, '''', 0, 0, 1, 0, 0);';

 // DBClient.query(query, False, exec);
   DBEngine.usrmyqry1.SQL.Text := query;
   DBEngine.usrmyqry1.Execute;

(*



*)
    topictext := Text;
    topictext := StringReplace(Text, '''', '\''', [rfReplaceAll]);
    topictext := replaceentities(topictext);
    //dbresult  := DBClient.query('SELECT LAST_INSERT_ID()', True, exec);
   DBEngine.usrmyqry1.SQL.text := 'SELECT LAST_INSERT_ID()';
    DBEngine.usrmyqry1.Execute;
    debug('topic -- last insert id == ' + DBEngine.usrmyqry1.fieldbyname('LAST_INSERT_ID()').AsString);
    topicid := StrToInt(DBEngine.usrmyqry1.fieldbyname('LAST_INSERT_ID()').AsString);


 DBEngine.usrmyqry1.SQL.text :=   'INSERT INTO `' + tableprefix +
      'posts` (`post_id`,`topic_id`, `forum_id`, `poster_id`, `icon_id`, `poster_ip`,' +
      '`post_time`, `post_approved`, `post_reported`, ' +
      '`enable_bbcode`, `enable_smilies`, `enable_magic_url`,' +
      '`enable_sig`, `post_username`, `post_subject`,  ' +
      '`post_text`, `post_checksum`, `post_attachment`, ' +
      '`bbcode_bitfield`, `bbcode_uid`, `post_postcount`, ' +
      '`post_edit_time`, `post_edit_reason`, `post_edit_user`, ' +
      '`post_edit_count`, `post_edit_locked`) VALUES                   ' +
      '(NULL, LAST_INSERT_ID(), ' + IntToStr(forumid) + ', ' +
      IntToStr(userid) + ', 0, ''127.0.0.1'', ' + IntToStr(DateTimeToUnix(dateref)) +
      ', ' + '1, 0, 1, 1, 1, 1, ''' + username + ''', ''' +
      StringReplace(topicname, '''', '\''', [rfReplaceAll]) + ''', ''' +
      topictext + ''', ''' + lowercase(md5digesttostr(MD5String(Text))) +
      ''',  ' + '0, '''', ''' + bbcode_uid + ''', 1, 0, '''', 0, 0, 0);';
   DBEngine.usrmyqry1.Execute;

   DBEngine.usrmyqry1.SQL.text := 'SELECT LAST_INSERT_ID()';
    DBEngine.usrmyqry1.Execute;

    debug('post -- last insert id == ' + DBEngine.usrmyqry1.fieldbyname('LAST_INSERT_ID()').AsString);
    postid := StrToInt( DBEngine.usrmyqry1.fieldbyname('LAST_INSERT_ID()').AsString );

      // UPDATE last post time stuff etc
      debug('Post created');
     dbengine.usrusertemp.SQL.text := 'SELECT * FROM '+tableprefix+'users WHERE user_id = '+inttostr(userid);
        dbengine.usrusertemp.execute;
      //userdata := phpbb_getuserbyid(userid, tableprefix);
      // get last poster colour
      lastpostercolour := dbengine.usruser.FieldByName('user_colour').asstring;
      subquery := 'UPDATE phpbb_topics SET topic_last_post_time = ' +
        IntToStr(datetimetounix(dateref)) + ', topic_first_post_id = ' +
        IntToStr(postid) + ', topic_first_poster_colour = ''' +
        lastpostercolour + ''', topic_first_poster_name = ''' +
        username + ''', topic_last_post_id = ' + IntToStr(postid) +
        ', topic_last_poster_id = ' + IntToStr(userid) +
        ', topic_last_poster_name = ''' + username +
        ''' , topic_last_poster_colour = ''' + lastpostercolour +
        ''' WHERE topic_id = ' + IntToStr(topicid);

     // DBClient.query(subquery, False, subexec);
     DBEngine.usrmyqry1.SQL.text := subquery;
           DBEngine.usrmyqry1.Execute;
        // Now forum data update
        debug('Update user ' + username + ' postcount');
        subquery := 'SELECT * FROM ' + tableprefix + 'users WHERE user_id = ' +
          IntToStr(userid);
        //dbresult := DBClient.query(subquery, True, subexec);
        DBEngine.usrmyqry1.SQL.text := subquery;

DBEngine.usrmyqry1.Execute;
        userpostcount := StrToInt(DBEngine.usrmyqry1.FieldByName('user_posts').AsString);
        userpostcount := userpostcount + 1;
        DBEngine.usrmyqry1.SQL.text := 'UPDATE phpbb_users SET user_posts = ' +
          IntToStr(userpostcount) + ' WHERE user_id=' + IntToStr(userid);
          DBEngine.usrmyqry1.execute;
          debug('post count = ' + IntToStr(userpostcount));

        debug('board stats update');
        phpBB_RefreshBoardStats(tableprefix);

        subquery := 'SELECT * FROM ' + tableprefix + 'forums WHERE forum_id = ' +
          IntToStr(forumid);
        //dbresult := DBClient.query(subquery, True, subexec);
        DBEngine.usrmyqry1.SQL.text:=subquery;
        DBEngine.usrmyqry1.Execute;
        postcount := StrToInt(DBEngine.usrmyqry1.FieldByName('forum_posts').asstring);
        topiccount := StrToInt(DBEngine.usrmyqry1.FieldByName('forum_topics').AsString);
        Result := True;

        debug('number of forum posts: ' + IntToStr(postcount));
        postcount := postcount + 1;
        debug('number of forum topics: ' + IntToStr(topiccount));
        topiccount := topiccount + 1;
        // also update post count

     dbengine.usrusertemp.SQL.text := 'SELECT * FROM '+tableprefix+'users WHERE user_id = '+inttostr(userid);
        dbengine.usrusertemp.execute;
      //userdata := phpbb_getuserbyid(userid, tableprefix);
      // get last poster colour
      lastpostercolour := DBEngine.usrusertemp.FieldByName('user_colour').asstring;


        subquery := 'UPDATE phpbb_forums SET forum_topics = ' +
          IntToStr(topiccount) + ', forum_topics_real = ' +
          IntToStr(topiccount) + ', forum_posts = ' + IntToStr(postcount) +
          ', forum_last_post_time = ' + IntToStr(datetimetounix(dateref)) +
          ', forum_last_poster_colour = ''' + lastpostercolour +
          ''', forum_last_poster_name = ''' + username +
          ''', forum_last_poster_id = ' + IntToStr(userid) +
          ', forum_last_post_id = ' + IntToStr(postid) +
          ', forum_last_post_subject = ''' + topicname + ''' WHERE forum_id = ' +
          IntToStr(forumid);
      //  DBClient.query(subquery, False, subexec);
      DBEngine.usrmyqry1.SQL.text := subquery;
         DBEngine.usrmyqry1.execute;

          debug('add topic_posted');
          DBEngine.usrmyqry1.SQL.text :=  'INSERT INTO phpbb_topics_posted (`user_id`, `topic_id`, `topic_posted`) VALUES ('
            + IntToStr(userid) + ', ' + IntToStr(topicid) + ', 1);';
         DBEngine.usrmyqry1.execute;

          debug('add topic_track');

        DBEngine.usrmyqry1.SQL.text :=     'INSERT INTO phpbb_topics_track (`user_id`, `topic_id`, `forum_id`, `mark_time`) VALUES ('
            + IntToStr(userid) + ', ' + IntToStr(topicid) + ', ' +
            IntToStr(forumid) + ', ' + IntToStr(datetimetounix(dateref)) +
            ');';
         DBEngine.usrmyqry1.execute;




end;


end.
