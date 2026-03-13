unit OllamaLib;

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  IdHTTP,
  IdComponent,
  IdSSLOpenSSL,
  System.Net.HttpClient;

type
  TStreamingResponseEvent = procedure(const AChunk: string;
    var AContinue: Boolean) of object;

  TOllamaLocalAPI = class
  private
    FBaseUrl: string;
    FHttpClient: TIdHTTP;
    FOnStreamingResponse: TStreamingResponseEvent;
    procedure ProcessStreamedResponse(const AResponseStream: TStream);
  public
    constructor Create(const ABaseUrl: string);
    destructor Destroy; override;
    function ListLocalModels: TStringList;
    function GenerateText(const Model, Prompt: string): string;
    procedure GenerateTextAsync(const Model, Prompt: string;
      AStream: Boolean = False);
    property OnStreamingResponse: TStreamingResponseEvent
      read FOnStreamingResponse write FOnStreamingResponse;
  end;

implementation

{ TOllamaLocalAPI }

constructor TOllamaLocalAPI.Create(const ABaseUrl: string);
begin
  inherited Create;
  FBaseUrl := ABaseUrl;
  FHttpClient := TIdHTTP.Create(nil);
  FHttpClient.Request.ContentType := 'application/json';
  FHttpClient.Request.Accept := 'application/json';
end;

destructor TOllamaLocalAPI.Destroy;
begin
  FHttpClient.Free;
  inherited;
end;

procedure TOllamaLocalAPI.ProcessStreamedResponse(const AResponseStream: TStream);
var
  Reader: TStreamReader;
  Line: string;
  ResponseJson: TJSONValue;
  ResponseChunk: string;
  ContinueProcessing: Boolean;
begin
  Reader := TStreamReader.Create(AResponseStream, TEncoding.UTF8);
  try
    while not Reader.EndOfStream do
    begin
      Line := Reader.ReadLine;
      if Line.Trim.IsEmpty then
        Continue;

      try
        ResponseJson := TJSONObject.ParseJSONValue(Line);
        if Assigned(ResponseJson) and (ResponseJson is TJSONObject) then
        begin
          ResponseChunk := (ResponseJson as TJSONObject).GetValue<string>
            ('response');
          if not ResponseChunk.IsEmpty then
          begin
            ContinueProcessing := True;
            if Assigned(FOnStreamingResponse) then
            begin
              TThread.Synchronize(nil, procedure
              begin
                FOnStreamingResponse(ResponseChunk, ContinueProcessing);
              end);
            end;

            if not ContinueProcessing then
              Break;
          end;
        end;
      finally
        ResponseJson.Free;
      end;
    end;
  finally
    Reader.Free;
  end;
end;

function TOllamaLocalAPI.ListLocalModels: TStringList;
var
  Response: string;
  ResponseJson: TJSONValue;
  TagsArray: TJSONArray;
  TagObject: TJSONObject;
  ModelName: string;
  i: Integer;
begin
  Result := TStringList.Create;
  try
    Response := FHttpClient.Get(FBaseUrl + '/api/tags');

    if Response.Trim.IsEmpty then
    begin
      Result.Add('Error: Response body is empty.');
      Exit;
    end;

    try
      ResponseJson := TJSONObject.ParseJSONValue(Response);
      if Assigned(ResponseJson) and (ResponseJson is TJSONObject) then
      begin
        TagsArray := (ResponseJson as TJSONObject).GetValue<TJSONArray>
          ('models');
        if Assigned(TagsArray) then
        begin
          for i := 0 to TagsArray.Count - 1 do
          begin
            TagObject := TagsArray.Items[i] as TJSONObject;
            if Assigned(TagObject) then
            begin
              ModelName := TagObject.GetValue<string>('model');
              if ModelName.Trim <> '' then
                Result.Add(ModelName);
            end;
          end;
        end
        else
        begin
          Result.Add('Error: No models found in response.');
        end;
      end
      else
      begin
        Result.Add('Error: JSON structure unexpected or missing "tags" key.');
      end;
    finally
      ResponseJson.Free;
    end;
  except
    on E: Exception do
      Result.Add('Error: ' + E.Message);
  end;
end;

function TOllamaLocalAPI.GenerateText(const Model, Prompt: string): string;
var
  RequestJson: TJSONObject;
  Response: string;
  ResponseJson: TJSONValue;
  RequestStream: TStringStream;
  ResponseStream: TMemoryStream;
  Reader: TStreamReader;
  Line: string;
  FullResponse: TStringBuilder;
begin
  Result := '';
  FullResponse := TStringBuilder.Create;
  try
    RequestJson := TJSONObject.Create;
    try
      RequestJson.AddPair('model', Model);
      RequestJson.AddPair('prompt', Prompt);
      RequestJson.AddPair('stream', TJSONBool.Create(False));

      RequestStream := TStringStream.Create(RequestJson.ToString,
        TEncoding.UTF8);
      ResponseStream := TMemoryStream.Create;
      try
        FHttpClient.Post(FBaseUrl + '/api/generate', RequestStream,
          ResponseStream);
        ResponseStream.Position := 0;
        Reader := TStreamReader.Create(ResponseStream, TEncoding.UTF8);
        try
          while not Reader.EndOfStream do
          begin
            Line := Reader.ReadLine;
            if Line.Trim.IsEmpty then
              Continue;

            try
              ResponseJson := TJSONObject.ParseJSONValue(Line);
              if Assigned(ResponseJson) and (ResponseJson is TJSONObject) then
              begin
                FullResponse.Append((ResponseJson as TJSONObject)
                  .GetValue<string>('response'));
              end;
            finally
              ResponseJson.Free;
            end;
          end;
          Result := FullResponse.ToString;
        finally
          Reader.Free;
        end;
      finally
        RequestStream.Free;
        ResponseStream.Free;
      end;
    finally
      RequestJson.Free;
    end;
  except
    on E: Exception do
      Result := 'Error: ' + E.Message;
  end;
end;

procedure TOllamaLocalAPI.GenerateTextAsync(const Model, Prompt: string;
  AStream: Boolean = False);
begin
  TThread.CreateAnonymousThread(procedure
  var
    RequestJson: TJSONObject;
    RequestStream: TStringStream;
    ResponseStream: TMemoryStream;
  begin
    try
      RequestJson := TJSONObject.Create;
      try
        RequestJson.AddPair('model', Model);
        RequestJson.AddPair('prompt', Prompt);
        RequestJson.AddPair('stream', TJSONBool.Create(AStream));

        RequestStream := TStringStream.Create(RequestJson.ToString,
          TEncoding.UTF8);
        ResponseStream := TMemoryStream.Create;
        try
          FHttpClient.Post(FBaseUrl + '/api/generate', RequestStream,
            ResponseStream);
          ResponseStream.Position := 0;
          ProcessStreamedResponse(ResponseStream);
        finally
          RequestStream.Free;
          ResponseStream.Free;
        end;
      finally
        RequestJson.Free;
      end;
    except
      on E: Exception do
      begin
        TThread.Synchronize(nil, procedure
        var
          ErrorStr: string;
          ContinueProcessing: Boolean;
        begin
          if Assigned(FOnStreamingResponse) then
          begin
            ErrorStr := 'Streaming error: ' + E.Message;
            ContinueProcessing := False;
            FOnStreamingResponse(ErrorStr, ContinueProcessing);
          end;
        end);
      end;
    end;
  end).Start;
end;

end.
