unit htchat;

{$DEFINE FMX}

interface

uses SysUtils, Classes, Math, System.Character, System.Generics.Collections, htmlpars, htutils, htinet,
   {$IFDEF FMX} fmx.fhtmledit, fmx.fhtmldraw, fmx.fhtmlcomp {$ELSE}htmledit, htmldraw, htmlcomp {$ENDIF} ;

type
  TChatDirection  = (cdFromWeb, cdToWeb);

  TChatBalloon = class
  private
    FDirection : TChatDirection;
    FFromName  : String;
    FDateTime  : TDateTime;
    FMessage   : String;
    FIsHTML : boolean;
  public
    constructor Create(ADirection: TChatDirection; const AFromName, AMessage: string; const ADateTime: TDateTime;
      AIsHTML: boolean = false);
    property Direction : TChatDirection read FDirection;
    property FromName: String read FFromName;
    property DateTime  : TDateTime read FDateTime;
    property Message   : String read FMessage;
 end;

 TChatList = TObjectList<TChatBalloon>;

 TSmileBarRec = record MenuSym, StartSym, EndSym: cardinal end;

 TChatProducer = class
  private
    fStyles: string;
    fMenuWidth: integer;
    fMenuHeight: integer;
    fEditor: THtmlEditor;
    fMessageTemplate: string;
    fImageTemplate: string;
    fSmileWidth: integer;
    procedure SmileUrlClick(Sender: TElement);
    function ReplaceTextURLs(const Text: string;
      ReplaceProc: TURLReplaceProc): string;
 protected
   fImageFolder: string;
   {$IFNDEF FMX}
   SMForm : THtFloatWindow;
   {$ENDIF}
   fSmileArray: array of TSmileBarRec;
   ///<summary>
   ///  Build HTML for smile selection menu using Style property and fSmileArray list of smile groups .
   ///</summary>
   function BuildSmilesMenuHTML(ACols : integer = 8; ActiveIndex: integer = 0): string;
 public
   constructor Create(const AImageFolder: string; AEditor: THtmlEditor = nil);
   function ReplaceUrl(const URL: string): string;
   ///<summary>
   ///  Generate chat HTML for passed list of TChatBaloon
   ///</summary>
   function Generate(const L: TChatList; Index: integer = -1): string;
   ///<summary>
   ///  Find all URL-like strings in a text parts of HTML document and convert to <a href=".."> tag.
   ///</summary>
   function ReplaceHTMLUrls(const HTML: string): string;
   ///<summary>
   ///  Show smile selection window (menu) at X, Y absolute point.
   ///  Smiles parameter defines smile groups.
   ///</summary>
   procedure ShowSmileMenu(const X, Y: integer; Smiles: array of TSmileBarRec);
   ///<summary>
   ///  Styles for smile selection menu.
   ///</summary>
   property Styles: string read fStyles write fStyles;
   ///<summary>
   ///  Smile selection menu width
   ///</summary>
   property MenuWidth: integer read fMenuWidth write fMenuWidth;
   ///<summary>
   ///  Smile selection menu height
   ///</summary>
   property MenuHeight: integer read fMenuHeight write fMenuHeight;
   ///<summary>
   ///  Editor to add smiles from menu.
   ///</summary>
   property Editor: THtmlEditor read fEditor write fEditor;
   ///<summary>
   ///  Chat message template for Generate method.
   ///</summary>
   property MessageTemplate: string read fMessageTemplate write fMessageTemplate;
   ///<summary>
   ///  Chat smile image template for Generate method.
   ///</summary>
   property ImageTemplate: string read fImageTemplate write fImageTemplate;
   ///<summary>
   ///  Default width for smile images
   ///</summary>
   property SmileWidth: integer read fSmileWidth write fSmileWidth;
 end;

implementation


constructor TChatProducer.Create(const AImageFolder: string; AEditor : THtmlEditor = nil);
begin
  fImageFolder := AImageFolder;
  fEditor := AEditor;
  fMenuWidth := 360;
  fMenuHeight := 250;
  fStyles := 'body {max-width: %0:dpx; max-height: %1:dpx; min-height: %1:dpx;} '+
  ' td:hover {background: #aaaaff; } td {padding: 3px 3px;} '+
  '.item {display: inline-block; padding: 5px 5px; margin: 2px 2px; border-bottom: solid transparent 2px} '+
  ' .item:hover, ,.checked {border-bottom: solid #88f 2px; } .menu {background: white;} table {background: #eee; margin: 5px 5px}';
  fMessageTemplate := '<div class="%s"><span class="personName">%s:</span><br><span class="personSay">%s</span>'+
    '<span class="time">%s</span></div>';
  fSmileWidth := 18;
end;

constructor TChatBalloon.Create(ADirection: TChatDirection; const AFromName,
  AMessage: string; const ADateTime: TDateTime; AIsHTML: boolean = false);
begin
  FDirection := ADirection;
  FFromName := AFromName;
  FMessage := AMessage;
  FDateTime := ADateTime;
  FIsHTML := AIsHTML;
end;


function TChatProducer.Generate(const L: TChatList; Index: integer = -1): string;
var s, msg, bclass: string;
    i: integer;
begin
  if Index > -1 then
  begin
    if L[Index].FDirection = cdFromWeb then
      bclass := 'bubble'
    else
      bclass := 'bubble2';
    if L[Index].FIsHTML then
      msg := L[Index].FMessage
    else
      msg := HtmlEncode(L[Index].FMessage);
    Result := s + Format(fMessageTemplate, [bclass, HtmlEncodeAttr(L[Index].FFromName),
      msg, FormatDateTime('hh:nn', L[Index].FDateTime)]);
  end
  else begin
   s := '<body>';
   for i := 0 to L.Count - 1 do
    begin
      if L[i].FDirection = cdFromWeb then
        bclass := 'bubble'
      else
        bclass := 'bubble2';
      if L[i].FIsHTML then
        msg := L[i].FMessage
      else
        msg := HtmlEncode(L[i].FMessage);
      s := s + Format(MessageTemplate, [bclass, HtmlEncodeAttr(L[i].FFromName),
        msg, FormatDateTime('hh:nn', L[i].FDateTime)]);
    end;
    Result := s + '<body>';
  end
end;

procedure TChatProducer.ShowSmileMenu(const X, Y: integer; Smiles: array of TSmileBarRec);
var i: integer;
begin
  {$IFNDEF FMX}
  if SMForm = nil then
  begin
    SMForm := THtFloatWindow.Create(nil);
    SMForm.OnUrlClick := SmileUrlClick;
    SMForm.Autosize := false;
    SMForm.HideOnLeave := true;
    SMForm.BackgroundImageLoading := false;
  end;
  SetLength(fSmileArray , length(Smiles));
  for i := 0 to high(Smiles) do
    fSmileArray[i] := Smiles[i];
  SMForm.Show(X, Y - fMenuHeight + 5, fMenuWidth + 50, fMenuHeight + 20, BuildSmilesMenuHTML);
  {$ENDIF}
end;

procedure TChatProducer.SmileUrlClick(Sender: TElement);
begin
  if fEditor = nil then
    exit;
  if Sender['smile'] <> '' then
  begin
    fEditor.SetFocus;
    fEditor.AddImageAtCursor(fImageFolder + Sender['smile']+'.png', fSmileWidth, fSmileWidth)['smile'] := Sender['smile'];
  end else
  {$IFNDEF FMX}
  if Sender['id'] <> '' then
  begin
    SMForm.Panel.HorizontalScrollBar := hsbNone;
    SMForm.Panel.VerticalScrollBar := hsbNone;
    SMForm.HTML := BuildSmilesMenuHTML(8, Sender.AttrI['id']);
  end
  {$ENDIF}
end;


function TChatProducer.BuildSmilesMenuHTML(ACols : integer = 8; ActiveIndex: integer = 0): string;
var i, nRows: integer; n: int64; k: integer; StartSym, EndSym: cardinal;
begin
  Result := '<style>' + Format(fStyles, [fMenuWidth, fMenuHeight]) + '</style><div class="menu">';
  StartSym := fSmileArray[ActiveIndex].StartSym;
  EndSym := fSmileArray[ActiveIndex].EndSym;
  { build top menu }
  for i := 0 to High(fSmileArray) do
  begin
    Result := Result + '<a id="'+inttostr(i)+'"';
    if i = ActiveIndex then
      Result := Result + ' class="item checked" '
    else
      Result := Result + ' class="item" ';
    Result := Result + '><img width="32" height="32" src="file://' + fImageFolder + IntToHex(fSmileArray[i].MenuSym, 5)+'.png"/></a>'+#13#10;
  end;
  { build table }
  nRows := ceil((EndSym - StartSym)/ACols);
  Result := Result + Format('</div> <div style="min-height: %0:dpx; max-height: %0:dpxpx; overflow-y: auto;"><table>', [fMenuHeight-50]);
  for i := 0 to nRows -1 do
  begin
    Result := Result +'<tr>';
    for k := 0 to ACols -1 do
    begin
      n := StartSym + i * ACols + k;
      if n <= EndSym then
        Result := Result + '<td><a smile="' + IntToHex(n, 5)+ '"><img width="32" height="32" src="file://'+fImageFolder + IntToHex(n, 5) + '.png"/></a></td>'
    end;
    Result := Result + '</tr>';
  end;
  Result := Result + '</table></div>';
end;


function TChatProducer.ReplaceTextURLs(const Text: string; ReplaceProc: TURLReplaceProc): string;
var SP: TStringParser;
    ps: phchar;
    s, sl: hstring;
    IsUrl: boolean;
    n: integer;
begin
  Result := '';
  SP := TStringParser.Create(Text);
  try
    while not SP.Empty do
    begin
     { skip non-url }
      ps := SP.p;
      while not CharInSet(SP.p^, [#0, 'A'..'Z', 'a'..'z', '0'..'9']) do
        SP.Next;
      Result := Result + copy(ps, 1, SP.p - ps);
      if SP.Empty then
        break;
      { get url start }
      ps := SP.p;
      while CharInSet(SP.p^, ['A'..'Z', 'a'..'z', '0'..'9', '.', ':', '/', '-', '+', '_', '@', '=', '%', ',', '''']) do
        SP.Next;
      { URL params }
      if (SP.p^ = '?') and (pos('.', copy(ps, 1, SP.p - ps)) > 1) then
        while (not CharInSet(SP.p^, [#0..#32, '"'])) and (SP.p^ <= '~') do
          SP.Next;
      s := copy(ps, 1, SP.p - ps);
      sl := AnsiLowerCase(s);
      IsUrl := AnsiStartsWith(sl, 'http://') or AnsiStartsWith(sl, 'https://') or AnsiStartsWith(sl, 'www.');
      if (not IsUrl) and (FindChar('.', sl) > 1) then
      begin
        if FindChar('/', sl) > 0  then
          sl := copy(sl, 1, FindChar('/', sl) - 1);
        if FindChar('?', sl) > 0  then
          sl := copy(sl, 1, FindChar('?', sl) - 1);
        n := length(sl);
        while (n > 1) and (sl[n + StringStart - 1] <> '.') do
          dec(n);
        sl := Copy(sl, n, MaxInt);
        if StrIn(sl, ['.com', '.net', '.org', '.int', '.edu', '.gov']) or (AnsiStartsWith(sl, '.') and (length(sl) = 2)) then
           IsUrl := true;
      end;
      if IsUrl then
      begin
        if (pos('//', s) = 0) and not AnsiStartsWith(s, 'http') then
          s := 'http://' + s;
        s := ReplaceProc(s);
      end else
        s := copy(ps, 1, SP.p - ps);
      Result := Result + s;
    end;
  finally
    SP.Free
  end;
end;

type
  TChatNode = class(THtmlNode)
  public
   UrlProc: TURLReplaceProc;
   procedure FastInnerHTML(const FS: TFastString); override;
  end;

procedure TChatNode.FastInnerHTML(const FS: TFastString);

procedure AddCData;
begin
  FS.Add('<![CDATA[' + fContent + ']]>')
end;

procedure AddComment;
begin
  FS.Add('<!--' + fContent + '-->')
end;

procedure AddDirective;
begin
  FS.Add('<?' + fContent + '?>')
end;

procedure AddStyleScript;
begin
  FS.Add('<' + Tag);
  if Assigned(fAttributes) then
    FS.Add(' ' + Attributes.AsString);
  FS.Add('>' + fContent + '</' + Tag + '>');
end;

procedure AddContent;
begin
  FS.Add(ReplaceTextURLs(HTMLEncode(fContent), TChatNode(Root).UrlProc));
end;

var
  i: integer;
  TagClosed: boolean;
  {$IFNDEF AUTOREFCOUNT}
  P: ppointer;
  {$ENDIF}
begin
  { no tag }
  if Tag = '' then
  begin
    case TagType of
      htCData:     AddCData;
      htComment:   AddComment;
      htDirective: AddDirective;
      else          AddContent;
    end;
    if Parent <> nil then
      exit
  end;
  if (Tag = 'style') or (Tag = 'script') then
  begin
    AddStyleScript;
    exit
  end;
  TagClosed := (Tag = 'br') or (Tag = 'img') or (Tag = 'link') or (Tag = 'col') or
    (Tag = 'hr') or (Tag = 'frame') or (Tag = 'input') or (Tag = 'meta');
  { empty tag }
  if (fAttributes = nil) and (fNodes = nil) then
  begin
    if TagType = htComment then
      AddComment
    else
    if TagType = htDirective then
      AddDirective
    else begin
      if TagClosed then
        FS.AddChar('<').Add(Tag).Add2Char('/', '>')
      else
        FS.AddChar('<').Add(Tag).Add2Char('>', '<').AddChar('/').Add(Tag).AddChar('>');
    end;
    exit
  end;
  if Parent <> nil then
  begin
    if Tag <> '' then
      FS.AddChar('<').Add(Tag);
    { attributes }
    if Assigned(fAttributes) then
    begin
      { we should remove encoding (like UTF-8) overwise it will be applied on parsing and result will be incorrect:
        Result (unicode) -> Ansi -> UTF8Decode
      }
      if (Tag = 'meta') and SameText(Attr['http-equiv'], 'content-type')
      then
        FS.Add('http-equiv="Content-Type" content="text/html;"')
      else
        fAttributes.FastAsString(FS);
    end;
  end;
  { nodes }
  if Assigned(fNodes) and (fNodes.Count > 0) then
  begin
    if Parent <> nil then
      FS.AddChar('>');
    {$IFDEF AUTOREFCOUNT}
    for i := 0 to fNodes.Count - 1 do
      THtmlNode(fNodes[i]).FastInnerHTML(FS);
    {$ELSE}
    P := @fNodes.List[0];
    for i := 0 to fNodes.Count - 1 do
    begin
      THtmlNode(P^).FastInnerHTML(FS);
      inc(P);
    end;
    {$ENDIF}
    if (Parent <> nil) and (Tag <> '') then
      FS.Add2Char('<', '/').Add(Tag).AddChar('>');
  end
  else
    if Parent <> nil then
    begin
      if TagClosed then
        FS.Add2Char('/', '>')
      else
        FS.AddChar('>').Add2Char('<', '/').Add(Tag).AddChar('>');
    end;
end;

function IsImageURL(const s: string): boolean;
var HS: THtInetClient; e: string;
begin
  e := s;
  if AnsiStartsWith(s, 'http') then
  begin
    delete(e, 1, pos('.', e));
    if pos('/', e) = 0 then
    begin
      Result := false;
      exit
    end;
  end;
  e :=ExtractFileExt(AnsiLowerCase(e));
  Result := StrIn(e, ['.bmp', '.png', '.gif', '.jpg', '.jpeg']);
  if not Result then
  begin
    if StrIn(e, ['.pdf', '.doc', '.docx', '.htm', '.html', '.com']) then
      exit;
    try
      HS := THtInetClient.Create;
      try
        HS.Get(s);
        Result := pos('image', AnsiLowerCase(HS.ResponseContentType)) > 0;
      finally
        HS.Free
      end;
    except
      Result := false;
    end;
  end;
end;


function TChatProducer.ReplaceUrl(const URL: string): string;
var e, s, s1, s2: string;
begin
  Result := '<a href="' + Url + '">';
  if (pos('maps.google', AnsiLowerCase(Url)) <> 0) or ((pos('google.', AnsiLowerCase(Url)) <> 0) and (pos('/maps/', AnsiLowerCase(Url)) <> 0))  then
  begin
    s := 'https://maps.googleapis.com/maps/api/staticmap?zoom=16&size=320x200&key=AIzaSyDEKFIesG_LinK_oNiPuAIMGbwpIsJ0LF0&center=';
    { first find location in @... path part }
    s1 := Url;
    while s1 <> '' do
    begin
      s2 := AnsiLowerCase(Q_StrTok(s1, '/'));
      if AnsiStartsWith(s2, '@') then
      begin
        delete(s2, 1, 1);
        s1 := s2;
        s2 := Q_StrTok(s1, ',') + ',' + Q_StrTok(s1, ',');
        break
      end else s2 := '';
    end;
    { find location in q= parameter }
    if s2 = '' then
    begin
      s1 := Url;
      delete(s1, 1, Findchar('?', s1));
      while s1 <> '' do
      begin
        s2 := AnsiLowerCase(Q_StrTok(s1, '&'));
        if AnsiStartsWith(s2, 'q=') then
        begin
          delete(s2, 1, 2);
          break
        end;
      end;
    end;
    s := s + s2;
    Result := Result + '<img src="' + HtmlEncodeAttr(s) + '"/></a>';
  end else
  if IsImageURL(Url) then
  begin
    Result := Result + '<img src="' + HtmlEncodeAttr(Url) + '"/></a> ';
  end else
  begin
    e := Url;
    if AnsiStartsWith(e, 'http') then
    begin
      Delete(e, 1, pos('.', e));
      if pos('/', e) > 0 then
        e := copy(e, pos('/', e), MaxInt)
      else
        e := '';
    end;
    e := ExtractFileExt(e);
    if (e <> '') and (length(e) < 5) then
      Result := Result + '<img src="_shellsmallicons/'+e+'"/> ';
    Result := Result + Url + '</a>';
  end;
end;

function TChatProducer.ReplaceHTMLUrls(const HTML: string): string;
var Doc: TChatNode;
begin
  Doc := TChatNode.Create;
  try
    Doc.UrlProc := ReplaceUrl;
    Doc.Parse(HTML);
    Doc.Tag := '';
    Result := Doc.InnerHTML;
  finally
    Doc.Free
  end;
end;


end.
