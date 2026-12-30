//Now just a stub
{$IFNDEF FMX}

unit htdefscriptadapter;

{$I htmlinc.inc}

interface

uses SysUtils, Classes,{$IFDEF DXE2UP} System.ObjAuto, {$ENDIF} htmldraw, htutils, htScriptParse;

{$ENDIF}

type
  THtDefScriptAdapter = class(THtScriptAdapter)
  private
    CommonScript: hstring;
    fActive: boolean;
    fObjects: TStringList;
  public
    SP: THtScriptParser;
    destructor Destroy; override;
    procedure AddScript(const AScript, AScriptType: hstring); override;
    procedure Compile; override;
    procedure OnLoad(const ADocument: THtDocument); override;
    procedure Run(Element: TElement; const Event: string;
      const Script: hstring); override;
    function RunFunction(const Element: TElement; Func: TObject; const Params: array of variant): variant; override;
    procedure RegisterObject(const Name: string; Value: TObject); override;
   {$IFNDEF FMX}
   {$IFDEF DXE2UP}
   procedure CallRTTI(Control: TObject; const Event, Script: string);
   {$ENDIF}
   {$ENDIF}
  end;

implementation



procedure THtDefScriptAdapter.AddScript(const AScript, AScriptType: hstring);
begin
  if SameText(AScriptType, 'text/passcript') or SameText(AScriptType, 'passcript') then
  begin
    CommonScript := CommonScript + #13#10 + AScript;
    fActive := true;
  end;
end;

procedure THtDefScriptAdapter.Compile;
begin
  SP := THtScriptParser.Create(CommonScript);
  SP.Parse;
end;

destructor THtDefScriptAdapter.Destroy;
begin
  FreeandNil(SP);
  FreeAndNil(fObjects);
  inherited;
end;

procedure THtDefScriptAdapter.OnLoad;
var i: integer;
begin
  if (SP = nil) and (CommonScript <> '') then
    Compile;
  if Assigned(SP) then
  begin
    SP.Variables['document'] := Object2Variant(ADocument);
    SP.Variables['this'] := Object2Variant(ADocument);
    if Assigned(ADocument.Control) then
    begin
      SP.Variables['window'] := Object2Variant(ADocument.Control);
      SP.Variables['form'] := Object2Variant(ADocument.Control.Owner);
    end;
    if Assigned(fObjects) then
      for i := 0 to fObjects.Count -1 do
        SP.Variables[fObjects[i]] := Object2Variant(fObjects.Objects[i]);
    SP.Run;
  end;
end;

{$IFNDEF FMX}
{$IFDEF DXE2UP}
procedure THtDefScriptAdapter.CallRTTI(Control: TObject; const Event, Script: string);
var M: PMethodInfoHeader;
begin
  M := GetMethodInfo(Control, shortstring(Script));
  if M <> nil then
    ObjectInvoke(Control, M, [], []);
end;
{$ENDIF}
{$ENDIF}

procedure THtDefScriptAdapter.RegisterObject(const Name: string;
  Value: TObject);
begin
  if fObjects = nil then
    fObjects := TStringList.Create;
  fObjects.AddObject(Name, Value);
  if Assigned(SP) then
    SP.Objects[Name] := Value;
end;

procedure THtDefScriptAdapter.Run(Element: TElement;
  const Event: string; const Script: hstring);
var SF: TScriptFunc;
begin
  if fActive then
  begin
    if SP = nil then
      Compile;
    SF := SP.CreateAnonymousFunction(Script, false);
    try
      RunFunction(Element, SF, []);
    finally
      SF.Free
    end;
  end;
end;


function THtDefScriptAdapter.RunFunction(const Element: TElement; Func: TObject; const Params: array of variant): variant;
var i: integer;
begin
  if fActive then
  begin
    SP.Variables['document'] := Object2Variant(Element.Document);
    SP.Variables['this'] := Object2Variant(Element);
    SP.Variables['event'] := Object2Variant(Element.Document.Event);
    SP.Variables['dragged'] := Object2Variant(Element.Document.DragElement);
    if Assigned(Element.Document.Control) then
    begin
      SP.Variables['window'] := Object2Variant(Element.Document.Control);
      SP.Variables['form'] := Object2Variant(Element.Document.Control.Owner);
    end;
    if Assigned(fObjects) then
      for i := 0 to fObjects.Count -1 do
        SP.Variables[fObjects[i]] := Object2Variant(fObjects.Objects[i]);
    Result := SP.RunFunction((Func as TScriptFunc), Params);
  end;
end;

initialization

 HtGlobal.ScriptAdapterClass := THtDefScriptAdapter;
 try
   with HtScriptGlobal.RegisterClass('Create()', @TElement.Create, TElement) do
   begin
    {$IFNDEF D2010UP}
    RegisterMethod('AddEventListener(Event: string; AHandler: TObject)', @TElement.AddEventListener);
    RegisterMethod('CSS(Value: string)', @TElement.CSS);    
    RegisterMethod('HasClass(const CSSClass: string): boolean', @TElement.HasClass);
    RegisterMethod('AddClass(const CSSClass: string)', @TElement.AddClass);
    RegisterProperty('Attr', 'string', @TElement.GetAttribute, @TElement.SetAttr, 'string', true);
    {$ENDIF}
   end;
   with HtScriptGlobal.RegisterClass('Create(ACanvasClass: THtCanvasClass = nil)', @THtDocument.Create, THtDocument) do
   begin
    {$IFNDEF D2010UP}
    RegisterMethod('GetElementbyId(const AID: string): TElement', @THtDocument.GetElementbyId);
    RegisterMethod('Refresh()', @THtDocument.Refresh);    
    {$ENDIF}
   end;
   with HtScriptGlobal.RegisterClass('Create()', @THtMouseEvent.Create, THtMouseEvent) do
   begin
    {$IFNDEF D2010UP}
    RegisterMethod('StopPropagation()', @THtMouseEvent.StopPropagation);
    {$ENDIF}
   end;

 except end;


end.
