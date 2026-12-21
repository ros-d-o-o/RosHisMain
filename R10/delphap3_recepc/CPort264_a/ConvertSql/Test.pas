unit Test;

interface
 Function FormatSQLDecode(Polje : String; IfThenElse : Variant):String;
 Function FormatSQLDummy(OracleString, MsSQLString : String) : String;
 Var
  Oracle          : Boolean;
  MsSql           : Boolean;

implementation

Function FormatSQLDummy(OracleString, MsSQLString : String) : String;
 Begin
  If Oracle Then Result := OracleString Else
  If MsSql Then Result := MsSQLString;
 End;

Function FormatSQLDecode(Polje : String; IfThenElse : Variant):String;
 Var I   : Integer;
     Dim : Integer;
     St  : String;
 Begin
  Dim := VarArrayHighBound(IfThenElse,1)+1;
  If (Dim Mod 2 = 0) Or (Dim < 3) Then
   Begin
    Result := 'Napaka! Nepravilno število parametrov v funkciji "FormatSQLDecode"';
    Exit;
   End;

 If Oracle Then
  Begin
   St := ' DECODE('+Polje;
   For I := 0 To (Dim-1) Do
    Begin
     St := St + ','+IfThenElse[I];
    End;
    St := St + ') ';
  End Else

 If MsSQL Then
  Begin
   St := ' CASE '+Polje;
   For I := 0 To (Dim-2) Do
    Begin
     If I Mod 2 = 0 Then St := St + ' WHEN '+IfThenElse[I]
                    Else St := St + ' THEN '+IfThenElse[I];
    End;
    St := St + ' ELSE '+IfThenElse[Dim-1]+' END ';
  End;

 Result := St;

 End;
end.
