unit htjvscriptadapter;

{$I htmlinc.inc}

interface

uses SysUtils, htmldraw, httables, JvComponentBase, JvInterpreter, JvInterpreter_all,
     htutils, Rtti; //{$IFDEF DXE2UP}, Rtti {$ENDIF};

type
  THtJVScriptAdapter = class(THtScriptAdapter)
  private
    JI: TJvInterpreterProgram;
    fElement: TElement;
    CommonScript: hstring;
    LastScript: hstring;
    procedure GetValue(Sender: TObject; Identifier: string; var Value: Variant;
      Args: TJvInterpreterArgs; var Done: Boolean);
    procedure SetValue(Sender: TObject; Identifier: string;
      const Value: Variant; Args: TJvInterpreterArgs; var Done: Boolean);
  public
    destructor Destroy; override;
    procedure AddScript(const AScript, AScriptType: hstring); override;
    procedure Compile; override;
    procedure Run(Element: TElement; const Event: string;
      const Script: hstring); override;
  end;

implementation

procedure THtJVScriptAdapter.AddScript(const AScript, AScriptType: hstring);
begin
  if SameText(AScriptType, 'text/passcript') then
      CommonScript := CommonScript + #13#10 + AScript;
end;

{ Document }

procedure TDocument_GetElementbyId(var Value: Variant;
  Args: TJvInterpreterArgs);
begin
  Value := O2V(THtDocument(Args.Obj).GetElementbyId(Args.Values[0]))
end;

procedure TDocument_Repaint(var Value: Variant; Args: TJvInterpreterArgs);
begin
  THtDocument(Args.Obj).Repaint
end;

procedure TDocument_Refresh(var Value: Variant; Args: TJvInterpreterArgs);
begin
  THtDocument(Args.Obj).RecalcStyles;
  THtDocument(Args.Obj).Recalc;
  THtDocument(Args.Obj).Repaint;
end;


{ Element }

procedure TElement_AddCSS(var Value: Variant; Args: TJvInterpreterArgs);
begin
  TElement(Args.Obj).AddCss(Args.Values[0])
end;

procedure TElement_AddClass(var Value: Variant; Args: TJvInterpreterArgs);
begin
  TElement(Args.Obj).AddClass(Args.Values[0])
end;

procedure TElement_RemoveClass(var Value: Variant; Args: TJvInterpreterArgs);
begin
  TElement(Args.Obj).RemoveClass(Args.Values[0])
end;

procedure TElement_SetAttribute(var Value: Variant; Args: TJvInterpreterArgs);
begin
  TElement(Args.Obj).ParseAttribute(Args.Values[0], Args.Values[1])
end;

procedure TElement_GetAttribute(var Value: Variant; Args: TJvInterpreterArgs);
begin
  Value := TElement(Args.Obj).Attr[Args.Values[0]]
end;

procedure TElement_UpTo(var Value: Variant; Args: TJvInterpreterArgs);
begin
  Value := O2V(TElement(Args.Obj).UpTo(Args.Values[0]))
end;

procedure TElement_HasClass(var Value: Variant; Args: TJvInterpreterArgs);
begin
  Value := TElement(Args.Obj).HasClass(Args.Values[0])
end;

procedure TElement_Elements(var Value: Variant; Args: TJvInterpreterArgs);
begin
  Value := O2V(TElement(Args.Obj).Elements[Args.Values[0]])
end;

procedure TTableElement_Rows(var Value: Variant; Args: TJvInterpreterArgs);
begin
  Value := O2V(TTableElement(Args.Obj).Row(Args.Values[0]))
end;

procedure TElementStyle_ApplyPseudoClass(var Value: Variant;
  Args: TJvInterpreterArgs);
begin
  TElementStyle(Args.Obj).ApplyPseudoClass(Args.Values[0], Args.Values[1]);
end;

procedure THtJVScriptAdapter.Compile;
begin
  JI := TJvInterpreterProgram.Create(nil);
  JI.OnGetValue := GetValue;
  JI.OnSetValue := SetValue;
end;

destructor THtJVScriptAdapter.Destroy;
begin
  FreeandNil(JI);
  inherited;
end;

procedure THtJVScriptAdapter.GetValue(Sender: TObject; Identifier: string;
  var Value: Variant; Args: TJvInterpreterArgs; var Done: Boolean);
{$IFDEF DXE2UP} var Context: TRttiContext; t: TRttiType; f: TRttiField; p: TRttiProperty; {$ENDIF}
begin
  Done := true;
  if LowerCase(Identifier) = 'this' then Value := O2V(fElement)
  else if LowerCase(Identifier) = 'document' then
      Value := O2V(fElement.Document)
  else if LowerCase(Identifier) = 'event' then
      Value := O2V(fElement.Document.Event)
  else
  begin
    Done := false;
    {$IFDEF DXE2UP}
    if Args.Obj <> nil then
    begin
      t := Context.GetType(Args.Obj.ClassType);
      if t <>  nil then
      begin
        p := t.GetProperty(Identifier);
        if Assigned(p) then
        begin
          Value := p.GetValue(Args.Obj).AsVariant;
          { Bug in JVCL }
          if TVarData(Value).VType = varInt64 then
            Value := integer(Value);
          Done := true
        end;
      end;
    end;
    {$ENDIF}
  end;
end;

procedure THtJVScriptAdapter.Run(Element: TElement;
  const Event, Script: string);
begin
  if JI = nil then
    Compile;
  if LastScript <> Script then
    JI.Pas.Text := 'program A;' + CommonScript + 'begin ' + Script + ' end.';
  LastScript := Script;
  fElement := Element;
  JI.Run
end;

procedure THtJVScriptAdapter.SetValue(Sender: TObject; Identifier: string;
  const Value: Variant; Args: TJvInterpreterArgs; var Done: Boolean);
{$IFDEF DXE2UP} var Context: TRttiContext; t: TRttiType; f: TRttiField; p: TRttiProperty; {$ENDIF}
begin
    Done := false;
    {$IFDEF DXE2UP}
    if Args.Obj <> nil then
    begin
      t := Context.GetType(Args.Obj.ClassType);
      if t <>  nil then
      begin
        p := t.GetProperty(Identifier);
        if Assigned(p) then
        begin
          p.SetValue(Args.Obj, TValue.FromVariant(Value));
          Done := true
        end;
      end;
    end;
    {$ENDIF}
end;

initialization

HtGlobal.ScriptAdapterClass := THtJVScriptAdapter;
GlobalJvInterpreterAdapter.AddClass('htmldraw', TElement, 'TElement');
GlobalJvInterpreterAdapter.AddClass('htmldraw', TElementStyle, 'TElementStyle');
GlobalJvInterpreterAdapter.AddClass('htmldraw', THtDocument, 'THtDocument');
GlobalJvInterpreterAdapter.AddGet(THtDocument, 'getelementbyid',
  TDocument_GetElementbyId, 1, [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElementStyle, 'applypseudoclass',
  TElementStyle_ApplyPseudoClass, 2, [varEmpty, varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'css', TElement_AddCSS, 1,
  [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'setattribute',
  TElement_SetAttribute, 2, [varEmpty, varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'getattribute',
  TElement_GetAttribute, 1, [varEmpty], varEmpty);

GlobalJvInterpreterAdapter.AddGet(TElement, 'upto',
  TElement_upto, 1, [varEmpty], varEmpty);

GlobalJvInterpreterAdapter.AddGet(TElement, 'addclass', TElement_AddClass, 1,
  [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'removeclass', TElement_RemoveClass,
  1, [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'hasclass', TElement_HasClass, 1,
  [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'childnodes', TElement_Elements, 1,
  [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(TElement, 'rows', TTableElement_Rows, 1,
  [varEmpty], varEmpty);

GlobalJvInterpreterAdapter.AddGet(THtDocument, 'repaint', TDocument_Repaint, 0,
  [varEmpty], varEmpty);
GlobalJvInterpreterAdapter.AddGet(THtDocument, 'refresh', TDocument_Refresh, 0,
  [varEmpty], varEmpty);


end.
