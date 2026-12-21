unit KasaVariable;

interface
Var Tiskalnik_Za_RAcune  : String;
    CPTiskalnik_Za_RAcune: Integer;
    EscR  : String;

Function  Beseda_V_Stevila(Beseda : String):Variant;
Function  Beseda(Stavek: STring; katera : Integer): String;
implementation
 Uses sysUtils, WinTypes,wwquery, appGlob;




Function Beseda_V_Stevila(Beseda : String):Variant;
 Var I,J, St : Integer;
     R : Variant;
 Begin
  J := 0;
  R := VarArrayCreate([0, J], varInteger);
  Beseda := Trim(Beseda);
    If Beseda = '' Then
     Begin
      R[J] := 0;
      Result := R;
      Exit;
     End;

  For I := 1 To Length(Beseda) Do
   Begin
    If Beseda[I] = '-' Then
     Begin
      R[J] := St;
      St := 0;
      Inc(J);
      VarArrayRedim(R,J);
     End Else
     Begin
      St := St*10+Ord(Beseda[I])-48;
     End;
   End;
    R[J] := St;
    Result := R;
  {-48}

 End;

Function Beseda(Stavek: STring; katera : Integer): String;
 Var I, J, K : Integer;
 Begin
  Stavek := Trim(Stavek)+' ';
  J := 1;
  K := 1;
  For I := 1 To Length(Stavek) Do
   Begin
    If (Stavek[I] = ' ')And(Stavek[I+1] <> ' ')Then
     Begin
      If K = Katera Then
      Begin
       Result := Trim(Copy(Stavek,J,I-J));
       Exit;
      End;
      Inc(K);
      J := I ;
     End;
   End;
  Result := '';
 End;

end.
