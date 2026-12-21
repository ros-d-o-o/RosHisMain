unit UnitKonvertSQL;


interface
uses
  StrFunc, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,StrUtils;

Type Dzojn = Record
           AI : Integer;
           Tabela1 : String;
           Polje1  : String;
           Tabela2 : String;
           Polje2  : String;
           Levi    : Boolean;
           Celi    : String;
           Prelom  : Boolean;
          End;


Type TKonvertSQL = Class
  private
    Stevec_Crk : Integer;
    Terminali  : Set Of Char;
    Text2      : String;
    Pogoji_OJ  : Array[1..12] Of Dzojn;
    From_Tabele: Array[1..12] Of String;
    { Public declarations }
    Function Dobi_From_OJ(Text:String):String;
    Function Tabela_OJ_Ze_Uporabljena(X:Integer): Boolean;
    Procedure Obdelaj_Pogoji_OJ;
    Function Cel_Pogoj_OJ(Kje_je_Plus:Integer;Text:String):String;
    Procedure Napolni_from_tabele(Text:String);
    Procedure Oklesti_From_Tabele;
    Function Obdelaj_en_SQL_OJ(Text:String):String;

    Procedure Inicializiraj_Terminale;
    Function Preberi_Naslednjo_Besedo(Text : String):String;
    Function Preberi_Prejsnjo_Besedo(Text : String):String;
    Function Zapisi_Besedo(Var Text : String; Beseda : String):Boolean;
    Function Parsaj_Stavek(Text : String): Boolean;
    Function Parsaj_Decode(Text : String): String;
    Function Parsaj_To_Date(Text : String; Znotraj_Rounda : Boolean): String;
    Function Parsaj_Round(Text : String): String;
    Function Parsaj_Trunc(Text : String): String;
    Function Parsaj_Count(Text : String): String;
    Function Parsaj_Number(Text : String): String;
    Function Parsaj_Varchar2(Text : String): String;
    Function Parsaj_Date(Text : String): String;
    Function Parsaj_TableSpace(Text : String): String;
    Function Parsaj_Vezaj(Text : String): String;
    Function Parsaj_Nvl(Text : String): String;
    Function Parsaj_Ceil(Text : String): String;
    Function Parsaj_Substr(Text : String): String;
    Function Parsaj_To_Char(Text : String): String;
    Function Parsaj_To_Number(Text : String): String;
    Function Parsaj_Narekovaj(Text : String): String;
    Function Parsaj_Outer_Join(Text : String): String;
    Function Tvori_Outer_Joine(Text : String) : String;
    Procedure Sortiraj_Pogoji_OJ;
   Public
    Debug : Boolean;
    Function  Prevedi_SQL(Text : String):String;
    procedure Zapisi_SQL_Stavke;
    procedure Zapisi_SQL_Stavke_V_Objekte(Kateri_Objekt:String);
    Procedure Nastavi_MsSql;
  end;

 Function Prevedi_SQL(SQL : TFDQuery):Boolean;
 Function Prevedi_SQL_Text(Text : String):String;

  Var KonvertSQL : TKonvertSQL;
implementation
uses
  Dialogs, SysUtils, AppGlob, Forms, Classes;

Function TKonvertSQL.Dobi_From_OJ(Text:String):String;
 Var I : Integer;
     Z,K : Integer;
 Begin
  I := 1;
   While UpperCase(RightStr(LeftStr(Text,I+5),5)) <> 'WHERE' Do
    Begin
      K := I;
      If UpperCase(RightStr(LeftStr(Text,I-1),4)) = 'FROM' Then
       Z := I;
      Inc(I);
    End;

   Result := RightStr(LeftStr(Text,K),K-Z);
 End;

Function TKonvertSQL.Tabela_OJ_Ze_Uporabljena(X:Integer): Boolean;
 Var I : Integer;
 Begin
  Result := False;
  If X= 1 Then Exit;
  For I := X-1 Downto 1 Do
   Begin
    If (Pogoji_OJ[X].Tabela1 = Pogoji_OJ[I].Tabela1) Or
       (Pogoji_OJ[X].Tabela1 = Pogoji_OJ[I].Tabela2) Or
       (Pogoji_OJ[X].Tabela2 = Pogoji_OJ[I].Tabela1) Or
       (Pogoji_OJ[X].Tabela2 = Pogoji_OJ[I].Tabela2)  Then Result :=True;
   End;

 End;

Procedure TKonvertSQL.Sortiraj_Pogoji_OJ;
 Var I,J,K : Integer;
     St  : Integer;
 Function Je_V_Levi_Koloni(Od_,Do_: Integer; Ime_Tabele: String):Boolean;
  Var I : Integer;
  Begin
   Result := False;
   For I := Od_ To Do_ Do
    Begin
     If UpperCase(Pogoji_OJ[I].Tabela1) = UpperCase(Ime_Tabele)
      Then Result := True;
    End;
  End;

 Function Je_V_Desni_Koloni(Od_,Do_: Integer; Ime_Tabele: String):Boolean;
  Var I : Integer;
  Begin
   Result := False;
   For I := Od_ To Do_ Do
    Begin
     If UpperCase(Pogoji_OJ[I].Tabela2) = UpperCase(Ime_Tabele)
      Then Result := True;
    End;
   End;

 Procedure Zamenjaj_Vrstici(X,Y:Integer);
  Var Tmp : Dzojn;
   Begin
    Tmp          := Pogoji_OJ[X];
    Pogoji_OJ[X] := Pogoji_OJ[Y];
    Pogoji_OJ[Y] := Tmp;
   End;

 Begin //
  St := 0;
  While Pogoji_OJ[St+1].Ai > 0 Do Inc(St);

  If St <= 1 Then
   Begin
    If I=1 Then Pogoji_Oj[1].Prelom := True;
    Exit;
   End;

  I := 1;
  While (Je_V_Desni_Koloni(1,St,Pogoji_OJ[I].Tabela1))And(I<10) Do Inc(I);
  If I = 10 Then Exit; //napaka

  Zamenjaj_Vrstici(1,I); //v prvi vrstici imamo pravega

  If St >  2 Then
  Begin

      For I := 2 To St Do
       Begin
        If UpperCase(Pogoji_OJ[I].Tabela1) <> UpperCase(Pogoji_OJ[1].Tabela1) Then
         For J := I+1 To St Do
          If UpperCase(Pogoji_OJ[J].Tabela1) = UpperCase(Pogoji_OJ[1].Tabela1) Then
           Zamenjaj_Vrstici(I,J);
       End; //sortirani so OK

      I := 2;
      While UpperCase(Pogoji_OJ[I].Tabela1) = UpperCase(Pogoji_OJ[1].Tabela1) Do Inc(I);
      //I=številka prvega ki ni enak

      If I >= St Then Exit;

       For J := I To St Do
        For K := J To St Do
        Begin
         If Not Je_V_Desni_Koloni(1,I-1,Pogoji_OJ[J].Tabela1)
                And Je_V_Desni_Koloni(1,I-1,Pogoji_OJ[K].Tabela1) Then
           Zamenjaj_Vrstici(K,J);
        End;
   End; //St>2

  For I := 1 To 10 Do
   Begin
    Pogoji_OJ[I].Prelom := Not(Tabela_OJ_Ze_Uporabljena(I));
    If Pogoji_OJ[I].Ai > 0 Then Pogoji_OJ[I].Ai := I;
   End;





 End;


Procedure TKonvertSQL.Obdelaj_Pogoji_OJ;
 Var  Poz_Prva_Pika, Poz_Druga_Pika, Poz_Enacaj, Poz_OJ : Integer;
      I,J : Integer;
      Tmp : Dzojn;
 Begin

  J := 1;

   While Pogoji_OJ[J].Ai > 0 Do
    Begin //za posamezno vrstico
     Poz_Prva_Pika  := 0;
     Poz_Druga_Pika := 0;
     Poz_Enacaj     := 0;
     Poz_OJ         := 0;
     For I := 1 To Length(Pogoji_OJ[J].Celi) Do
      Begin
       If (Pogoji_OJ[J].Celi[I] ='.') And (Poz_Prva_Pika>0) Then
        Poz_Druga_Pika := I;
       If (Pogoji_OJ[J].Celi[I] ='.') And (Poz_Prva_Pika=0) Then
        Poz_Prva_Pika := I;
       If (Pogoji_OJ[J].Celi[I] ='=') Then Poz_Enacaj := I;

       If RightStr(LeftStr(Pogoji_OJ[J].Celi,I+1),3)='(+)' Then
        Poz_OJ := I;
      End;

     Pogoji_OJ[J].Levi := (Poz_OJ<Poz_Enacaj);

    If Poz_Prva_Pika = 0 Then
     Begin
      I := Poz_enacaj-1;
      While (Pogoji_OJ[J].Celi[I]='(') Or
            (Pogoji_OJ[J].Celi[I]='+') Or
            (Pogoji_OJ[J].Celi[I]=')') Or
            (Pogoji_OJ[J].Celi[I]=' ')
            Do Dec(I);
       While (Pogoji_OJ[J].Celi[I]='_')Or
             (Pogoji_OJ[J].Celi[I]='''')Or
             (Pogoji_OJ[J].Celi[I]=':')Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Tabela1 := Pogoji_OJ[J].Celi[I]+ Pogoji_OJ[J].Tabela1;
          Pogoji_OJ[J].Polje1 := Pogoji_OJ[J].Celi[I]+ Pogoji_OJ[J].Polje1;
          Dec(I);
         End;


     End Else //Je pika
     Begin
       I := Poz_Prva_Pika-1;
       While (Pogoji_OJ[J].Celi[I]='_')Or //tabela leva
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Tabela1 := Pogoji_OJ[J].Celi[I]+ Pogoji_OJ[J].Tabela1;
          Dec(I);
         End;

       I := Poz_Prva_Pika+1;
       While (Pogoji_OJ[J].Celi[I]='_')Or  //polje lev0
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Polje1 := Pogoji_OJ[J].Polje1+ Pogoji_OJ[J].Celi[I];
          Inc(I);
         End;
       End; //If Prva_pika=0


     If Poz_Druga_pika= 0 Then
     Begin
      I := Poz_enacaj+1;
      While (Pogoji_OJ[J].Celi[I]='(') Or
            (Pogoji_OJ[J].Celi[I]='+') Or
            (Pogoji_OJ[J].Celi[I]=')') Or
            (Pogoji_OJ[J].Celi[I]=' ')
            Do Inc(I);
       While (Pogoji_OJ[J].Celi[I]='_')Or
             (Pogoji_OJ[J].Celi[I]='''')Or
             (Pogoji_OJ[J].Celi[I]=':')Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Tabela2 := Pogoji_OJ[J].Tabela2 + Pogoji_OJ[J].Celi[I];
          Pogoji_OJ[J].Polje2 :=  Pogoji_OJ[J].Polje2 + Pogoji_OJ[J].Celi[I];
          Inc(I);
         End;

     End Else
     Begin
       I := Poz_Druga_pika-1;
       While (Pogoji_OJ[J].Celi[I]='_')Or //tabela desna
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Tabela2 := Pogoji_OJ[J].Celi[I]+ Pogoji_OJ[J].Tabela2;
          Dec(I);
         End;

       I := Poz_Druga_Pika+1;
       While (Pogoji_OJ[J].Celi[I]='_')Or //polje desno
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 48) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 57)) Or
             ((Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  >= 65) And
             (Ord(UpperCase(Pogoji_OJ[J].Celi[I])[1])  <= 90)) Do
         Begin
          Pogoji_OJ[J].Polje2 := Pogoji_OJ[J].Polje2+ Pogoji_OJ[J].Celi[I];
          Inc(I);
         End;
     End;
     Pogoji_OJ[J].Prelom := Not(Tabela_OJ_Ze_Uporabljena(J));

     Inc(J);
    End;

   For I := 1 To J-1 Do
    Begin //naredimo vse right outer joine
     If Pogoji_OJ[I].Levi Then
      Begin
       Tmp.AI := Pogoji_OJ[I].Ai;
       Tmp.Tabela1 := Pogoji_OJ[I].Tabela2;
       Tmp.Tabela2 := Pogoji_OJ[I].Tabela1;
       Tmp.Polje1  := Pogoji_OJ[I].Polje2;
       Tmp.Polje2  := Pogoji_OJ[I].Polje1;
       Tmp.Celi    := Pogoji_OJ[I].Celi;
       Tmp.Prelom  := Pogoji_OJ[I].Prelom;
       Tmp.Levi    := False;
      End;
    End;


  //Tukaj pa samo še ustrezno sortiranje





 End;

Function TKonvertSQL.Cel_Pogoj_OJ(Kje_je_Plus:Integer;Text:String):String;
 Var I : Integer;
     Z,K : Integer;
 Begin
  Z := Kje_Je_Plus;
   While (UpperCase(RightStr(LeftStr(Text,Z+3),3))<>'AND')  And
         (UpperCase(RightStr(LeftStr(Text,Z+5),5))<>'WHERE') Do Dec(Z);

  K := Kje_Je_Plus;
   While (UpperCase(RightStr(LeftStr(Text,K+4),3))<>'AND')  And
         (UpperCase(RightStr(LeftStr(Text,K+4),3))<>'OR ')  And
         (UpperCase(RightStr(LeftStr(Text,K+5),5))<>'GROUP') And
         (UpperCase(RightStr(LeftStr(Text,K+5),5))<>'ORDER') And
         (K<Length(Text))
         Do Inc(K);

  Result := RightStr(LeftStr(Text,K),K-Z);
 End;

Procedure TKonvertSQL.Napolni_from_tabele(Text:String);
 Var From_Str : String;
     I,J      : Integer;
     Tabela   : String;
 Begin
  From_Str := Dobi_From_OJ(Text);
  I := 1;
  J := 1;
  Tabela := '';
  While I <= Length(From_Str) Do
   Begin
    If (Ord(UpperCase(From_Str[I])[1])>=65) And (Ord(UpperCase(From_Str[I])[1])<=90)
     Or (Ord(UpperCase(From_Str[I])[1])>=48) And (Ord(UpperCase(From_Str[I])[1])<=57)
     Or (From_Str[I]='_')
     Then
     Begin
      Tabela := Tabela+ From_Str[I];
     End Else
     If Tabela <> '' Then
     Begin //èe je nepravi znak
      If (UpperCase(Tabela) <> 'FROM') Then
       Begin
        If J=1 Then
         Begin
          From_Tabele[J] := Tabela;
          Inc(J);
         End Else
         Begin
          If Tabela <> From_Tabele[J-1] Then
           Begin
            From_Tabele[J] := Tabela;
            Inc(J);
           End;
         End;
       End;
       Tabela := '';
     End;  //èe je nepravi znak
    Inc(I);
   End; //while

 End;

Procedure TKonvertSQL.Oklesti_From_Tabele;
 Var I,J : Integer;
     Tabela_Je_V_OJ : Boolean;
 Begin
   I := 1;

   While From_Tabele[I] <> '' Do
    Begin
     Tabela_Je_V_OJ := False;
      For J := 1 To 10 Do
          If (UpperCase(From_Tabele[I])=UpperCase(Pogoji_OJ[J].Tabela1)) Or
             (UpperCase(From_Tabele[I])=UpperCase(Pogoji_OJ[J].Tabela2)) Then
             Tabela_Je_V_OJ := True;

     If Tabela_Je_V_OJ  Then
      Begin
       For J := I To 9 Do
        From_Tabele[J] := From_Tabele[J+1];
        From_Tabele[10] := '';
      End Else Inc(I);
    End;
 End;

Function TKonvertSQL.Obdelaj_en_SQL_OJ(Text:String):String;
Var I,J : Integer;

    St : Integer;
    Moj_From : String;
    T :      Integer;
  Begin
  For I := 1 To 10 Do
   Begin
    Pogoji_Oj[I].Ai := 0;
    Pogoji_Oj[I].Tabela1 := '';
    Pogoji_Oj[I].Polje1  := '';
    Pogoji_Oj[I].Tabela2 := '';
    Pogoji_Oj[I].Polje2  := '';
    Pogoji_Oj[I].Levi    := False;
    Pogoji_Oj[I].Celi    := '';
    From_Tabele[I]       := '';
   End;
  
   St := 0;
   I := Length(Text)-1;
   While (UpperCase(RightStr(LeftStr(Text,I),5))<> 'WHERE') Do
    Begin
     If (UpperCase(RightStr(LeftStr(Text,I),4))= 'FROM') Then
      Begin //da se ne zaciklamo
       Result := Text;
       Exit;
      End;

     If RightStr(LeftStr(Text,I+1),3) = '(+)' Then
      Begin
       Inc(St);
       For T := 9 DownTo 1 Do
        Begin
         Pogoji_Oj[T+1] := Pogoji_Oj[T];
         If Pogoji_Oj[T+1].Ai > 0 Then Pogoji_Oj[T+1].AI := Pogoji_Oj[T+1].AI+1;
        End;
       Pogoji_Oj[1].Celi := Cel_Pogoj_OJ(I,Text);
       Pogoji_Oj[1].Ai   := 1;
      End;
      Dec(I);
    End; //while
   //Napolnil sem dzojn
   If St=0 Then
    Begin
     Result := Text;
     Exit;
    End; //èe ni OJ grem ven

   Obdelaj_Pogoji_OJ; //napolnimo manjkajoèa polja in zadevo sortiramo
   Napolni_from_tabele(Text); //napravimo si seznam uporabljenih tabel

   //--------------------------------------------------
    //Sedaj menjamo še one ki so zreli za ISNULL
   I := 0;
   While I <= 10 Do
    Begin
     If ((Pogoji_OJ[I].Tabela1<>'')And (Pogoji_OJ[I].Tabela2<>'')) And
        ((Pogoji_OJ[I].Tabela1=Pogoji_OJ[I].Polje1)And(Length(Pogoji_OJ[I].Polje1)<6) Or
        (Pogoji_OJ[I].Tabela2=Pogoji_OJ[I].Polje2)And(Length(Pogoji_OJ[I].Polje2)<6)) Then
      Begin
       If Pogoji_OJ[I].Tabela1=Pogoji_OJ[I].Polje1 Then
        Begin
         If UpperCase(Pogoji_OJ[I].Celi[1]) = 'A'
            Then Replace(Text,Pogoji_OJ[I].Celi,' AND ISNULL('+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2+','+Pogoji_OJ[I].Polje1+')='+Pogoji_OJ[I].Polje1+' ',False)
            Else Replace(Text,Pogoji_OJ[I].Celi,' WHERE ISNULL('+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2+','+Pogoji_OJ[I].Polje1+')='+Pogoji_OJ[I].Polje1+' ',False);
        End Else
        Begin
         If UpperCase(Pogoji_OJ[I].Celi[1]) = 'A'
            Then Replace(Text,Pogoji_OJ[I].Celi,' AND ISNULL('+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+','+Pogoji_OJ[I].Polje2+')='+Pogoji_OJ[I].Polje2+' ',False)
            Else Replace(Text,Pogoji_OJ[I].Celi,' WHERE ISNULL('+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+','+Pogoji_OJ[I].Polje2+')='+Pogoji_OJ[I].Polje2+' ',False);
        End;

      End;
      Inc(I);
    End;

   I := 1;
   While I <= 9 Do
    Begin
    If ((Pogoji_OJ[I].Tabela1=Pogoji_OJ[I].Polje1)And(Length(Pogoji_OJ[I].Polje1)<6) Or
        (Pogoji_OJ[I].Tabela2=Pogoji_OJ[I].Polje2)And(Length(Pogoji_OJ[I].Polje2)<6))
        And (Pogoji_OJ[I].Tabela2<>'')
        Then
         Begin
          For J := I To 9 Do
           Pogoji_OJ[J] := Pogoji_OJ[J+1];
           Dec(I);
         End;
      Inc(I);
    End;
//--------------------------------------------------
   Oklesti_From_Tabele; //izbriše one ki so že v OJ

   Sortiraj_Pogoji_OJ;

   Moj_From := ' ';
   I := 1;
   While Pogoji_OJ[I].Ai > 0 Do
    Begin
     If (Pogoji_OJ[I].Prelom) And (Pogoji_OJ[I].Ai > 1) Then
      Moj_From := Moj_From +',';

     If (Pogoji_OJ[I].Prelom) Then
      MOj_From := Moj_From+' '+ Pogoji_OJ[I].Tabela1+' ';

//     Moj_From := Moj_From+' LEFT OUTER JOIN '+ Pogoji_OJ[I].Tabela2+' ON ';

     If (Pogoji_OJ[I].Tabela1<> Pogoji_OJ[I+1].Tabela1)Or(Pogoji_OJ[I].Tabela2<> Pogoji_OJ[I+1].Tabela2) Then
      Begin //sledi razlièen outer join
       If (I=1)Or(Pogoji_OJ[I].Tabela1<> Pogoji_OJ[I-1].Tabela1)Or(Pogoji_OJ[I].Tabela2<> Pogoji_OJ[I-1].Tabela2) Or (I=1) Then
        Begin //prej je razlièen join
         Moj_From := Moj_From+' LEFT OUTER JOIN '+ Pogoji_OJ[I].Tabela2+' ON '+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+'='+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2;
        End Else
        Begin // prej je bil Enak join
         Moj_From := Moj_From+' _A_N_D_ '+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+'='+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2+') ';
        End;
      End Else
      Begin //sledi enak outer join
       If (I=1)Or(Pogoji_OJ[I].Tabela1<> Pogoji_OJ[I-1].Tabela1)Or(Pogoji_OJ[I].Tabela2<> Pogoji_OJ[I-1].Tabela2) Or (I=1) Then
        Begin //prej je razlièen join
         Moj_From := Moj_From+' LEFT OUTER JOIN '+ Pogoji_OJ[I].Tabela2+' ON ('+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+'='+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2;
        End Else
        Begin // prej je bil Enak join
         Moj_From := Moj_From+' _A_N_D_ '+Pogoji_OJ[I].Tabela1+'.'+Pogoji_OJ[I].Polje1+'='+Pogoji_OJ[I].Tabela2+'.'+Pogoji_OJ[I].Polje2+' ';
        End;
      End;


     Inc(I);
    End;

   I := 1;
   While (From_Tabele[I] <> '') Do
    Begin
     iF Moj_From=' ' Then Moj_From := From_Tabele[I]
                    Else Moj_From := Moj_From+' ,'+From_Tabele[I];
     Inc(I);
    End;


   Replace(Text,Dobi_From_OJ(Text),Moj_From,False);

   I := 1; //ven pomeèemo vse one (+)
   While Pogoji_OJ[I].Ai > 0 Do
    Begin
     Replace(Text,Pogoji_OJ[I].Celi,'',False);
     Inc(I);
    End;



   I := 1;
   While (UpperCase(RightStr(LeftStr(Text,I),5))<> 'WHERE') AND
         (UpperCase(RightStr(LeftStr(Text,I),3))<> 'AND') And
         (I< length(Text)) Do
    Begin
     Inc(I);
    End; //while

   If (UpperCase(RightStr(LeftStr(Text,I),3)) = 'AND')
      Then  Result := LeftStr(Text,I-4)+' WHERE '+ RightStr(Text,Length(Text)-I)
      Else
    If (UpperCase(RightStr(LeftStr(Text,I),5)) = 'WHERE')
      Then  Result := Text
      Else  Result := Text;

   Replace(Result,'_A_N_D_','AND',False);


 End;




Function TKonvertSQL.Tvori_Outer_Joine(Text : String) : String;
Var I : Integer;
  Beseda : String;
  SQL_Stavek, Ostanek : String;
 Begin
  I := 1;
  If Text='' Then
   Begin
    Result := '';
    Exit;
   End;

  While (UpperCase(RightStr(LeftStr(Text,I),5)) <> 'UNION') And (I<=Length(Text)) Do
   Inc(I);

  Sql_Stavek := LeftStr(Text,I);
  Ostanek := RightStr(Text, Length(Text)-I);


  Result := Obdelaj_en_SQL_OJ(Sql_Stavek)+Tvori_Outer_Joine(Ostanek);
 End;


Procedure TKonvertSQL.Nastavi_MsSql;
 Begin
  Oracle := False;
  MSSQL  := True;
 End;

procedure TKonvertSQL.Zapisi_SQL_Stavke;
var
  I,J : Integer;
  F : Text;
  Sql_String : String;

 Function SQL_Stavek_ORACLE(ST : STring) : Boolean;
  Var I : Integer;
  Begin
   For I := 1 To (Length(St)-7) Do
    Begin
     If (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]) = 'INTERS') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]) = 'MINUS') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]) = 'NVL') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]) = '(+)') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]) = 'DECODE') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_DATE') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_CHAR') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_NUMB') Or
        (St[I+4]+St[I+5]+St[I+6] = '(+)')

        Then
        Begin
         Result := True;
         Exit;
        End;

    End;
   Result := False;
  End;

 Function Daj_Narekovaje(St:String):String;
  Var I : Integer;
      Niz : String;
  Begin
   Niz := '';
   For I := 1 To Length(St) Do
    Begin
     If St[I] = Chr(13) Then
       Niz := Niz + '''+'+St[I] Else
     If St[I] = Chr(10) Then
       Niz := Niz + St[I]+''' '
     else Niz := Niz +St[I];
    End;
   Result := Niz;
  End;

begin
  AssignFile(F,'c:\test.txt');
  Rewrite(F);
//  Oracle := False;
//  MSSql := True;
(*  for I:=0 to Screen.DataModuleCount-1 do
   with Screen.DataModules[I] do
     begin
       for J:=0 to ComponentCount-1 do
        Begin
         if (Components[J] is TFDQuery) Or (Components[J] is TFDQuery) then
          Begin
           with Components[J] as TFDQuery do

                If SQL Is Tstrings Then
                  With SQL As TStrings Do
                    if Pos('TECAJ',Text)>0 then
                      WriteLn(F,Screen.DataModules[I].Name + ' _ ' + Name);

       (*     If SQL_Stavek_ORACLE(Text)  Then
            If SQL Is Tstrings Then
             With SQL As TStrings Do
              Begin
               Write(F,'If Ime = ''');
               Write(F,Screen.DataModules[I].Name);
               Write(F,'_');
               Write(F,Name);
               WriteLn(F,''' Then ');
               WriteLn(F,'  Begin ');
               WriteLn(F,'   DataSet.SQL.Clear; ');
               Write(F,'{'+Text+'}');
               Write(F,'   DataSet.SQL.Add('' ');
               Sql_String := Text;
               Sql_String := KonvertSQL.Prevedi_SQL(Sql_String);
               Write(F,Daj_Narekovaje(Sql_String));
               WriteLn(F,''');');
               WriteLn(F,'  End Else ');
              End;
          End;
       End;
     end;

  for I:=0 to Screen.FormCount-1 do
   with Screen.Forms[I] do
     begin
       for J:=0 to ComponentCount-1 do
        Begin
         if (Components[J] is TFDQuery) Or (Components[J] is TFDQuery) then
          Begin
           with Components[J] as TFDQuery do

                If SQL Is Tstrings Then
                  With SQL As TStrings Do
                    if Pos('TECAJ',Text)>0 then
                      WriteLn(F,Screen.Forms[I].Name + ' _ ' + Name);


       (*     If SQL_Stavek_ORACLE(Text)  Then
            If SQL Is Tstrings Then
             With SQL As TStrings Do
              Begin
               Write(F,'If Ime = ''');
               Write(F,Screen.Forms[I].Name);
               Write(F,'_');
               Write(F,Name);
               WriteLn(F,''' Then ');
               WriteLn(F,'  Begin ');
               WriteLn(F,'   DataSet.SQL.Clear; ');
               Write(F,'{'+Text+'}');
               Write(F,'   DataSet.SQL.Add('' ');
               Sql_String := Text;
               Sql_String := KonvertSQL.Prevedi_SQL(Sql_String);
               Write(F,Daj_Narekovaje(Sql_String));
               WriteLn(F,''');');
               WriteLn(F,'  End Else ');
              End;  *
          End;
       End;
     end;            *)

  for I:=0 to Application.ComponentCount-1 do
   with Application.Components[I] do
     begin

       for J:=0 to Application.Components[I].ComponentCount-1 do
        Begin
         if (Application.Components[I].Components[J] is TFDQuery) Or (Application.Components[I].Components[J] is TFDQuery) then
          Begin
           with Application.Components[I].Components[J] as TFDQuery do

                If SQL Is Tstrings Then
                  With SQL As TStrings Do
                    if Pos(IskalniNiz,Text)>0 then
                      WriteLn(F,Application.Components[I].Name + ' _ ' + Application.Components[I].Components[J].Name);

          End;
       End;
     end;


//   SQL_Stavki.SQL.SaveToFile('c:\delphap3\spisek.txt');
 Close(F);
end;

procedure TKonvertSQL.Zapisi_SQL_Stavke_V_Objekte(Kateri_Objekt:String);
var
  I,J : Integer;
  Sql_String : String;

 Function SQL_Stavek_ORACLE(ST : STring) : Boolean;
  Var
  I : Integer;
  FirstPos : integer;
  tempSt : string;
  isOracle : boolean;
  Begin
  {
   For I := 1 To (Length(St)-7) Do
    Begin

     If (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]) = 'INTERS') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]) = 'MINUS') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]) = 'NVL') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]) = '(+)') Or
        (UpperCase(St[I]+St[I+1]) = '||') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]) = 'DECODE') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_DATE') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_CHAR') Or
        (UpperCase(St[I]+St[I+1]+St[I+2]+St[I+3]+St[I+4]+St[I+5]+St[I+6]) = 'TO_NUMB') Or
        (St[I+4]+St[I+5]+St[I+6] = '(+)')

        Then
        Begin
         Result := True;
         Exit;
        End;

    End;
   Result := False;
   }

   if(ST='') then
   begin
    Result:=false;
    Exit;
   end;

   tempST := Uppercase(ST);
   if(ContainsText(tempST,'INTERS')) then Result := true
   else if(ContainsText(tempST,'MINUS')) then Result := true
   else if(ContainsText(tempST,'NVL')) then Result := true
   else if(ContainsText(tempST,'TRUNC')) then Result := true
   else if(ContainsText(tempST,'(+)')) then Result := true
   else if(ContainsText(tempST,'||')) then Result := true
   else if(ContainsText(tempST,'DECODE')) then Result := true
   else if(ContainsText(tempST,'TO_DATE')) then Result := true
   else if(ContainsText(tempST,'TO_CHAR')) then Result := true
   else if(ContainsText(tempST,'TO_NUMB')) then Result := true
   else Result := false;
  End;


begin

  for I:=0 to Screen.DataModuleCount-1 do
   with Screen.DataModules[I] do
     begin
      If (Kateri_Objekt=Name) Or (Kateri_Objekt='') Then
       Begin
       for J:=0 to ComponentCount-1 do
        Begin
         if (Components[J].ClassName='TFDQuery') then
          Begin
           with Components[J] as TFDQuery do
            If SQL_Stavek_ORACLE(SQL.Text)  Then
            Begin
            If SQL Is Tstrings Then
             With SQL As TStrings Do
              Begin
               Text := Prevedi_SQL(Text);
//              If Debug Then
//               Begin
//                Try
//                 Prepare;
//                Except
//                 ShowMessage('Napaka v '+Screen.DataModules[I].Name+'.'+Name);
//                 SaveToFile('C:\'+Screen.DataModules[I].Name+'_'+Name+'.txt');
//                End;
//               End;
              End;//SQL AS TStrings
            End;
          End;
       End;
      End;
     end;

  for I:=0 to Screen.FormCount-1 do
   with Screen.Forms[I] do
     begin
      If (Kateri_Objekt=Name) Or (Kateri_Objekt='') Then
       Begin
       for J:=0 to ComponentCount-1 do
        Begin
         if (Components[J].ClassName = 'TFDQuery') then
          Begin
           with Components[J] as TFDQuery do
            If SQL_Stavek_ORACLE(SQL.Text)  Then
             Begin
              If SQL Is Tstrings Then
               With SQL As TStrings Do
                Begin
                 Text := Prevedi_SQL(Text);
//                If Debug Then
//                 Begin
//                  Try
//                   Prepare;
//                  Except
//                   ShowMessage('Napaka v '+Screen.Forms[I].Name+'.'+Name);
//                   SaveToFile('C:\'+Screen.DataModules[I].Name+'_'+Name+'.txt');
//                  End;
//                 End;
                End;//SQL AS TStrings
             End;
          End;
       End;
      End;
     end;

end;

Procedure TKonvertSQL.Inicializiraj_Terminale;
 Begin
  Terminali := ['=','>','<',Chr(124),',',' ','(',')','''','*','+','/',';',Chr(10),Chr(9),Chr(13),Chr(218)];
 End;

Function TKonvertSQL.Prevedi_SQL(Text : String):String;
 Begin
  If Oracle Then
   Begin
    Result := Text;
    Exit;
   End Else
  If MsSQL Then
   Begin
    Inicializiraj_Terminale;
    Stevec_Crk := 0;
    Text2 := '';
    Text := Tvori_Outer_Joine(Text);
    Replace(Text,'SYSDATE','GETDATE()',False);
    If Parsaj_Stavek(Text) Then Result := Text2 Else Result := '';
   End;
 End;

Function TKonvertSQL.Parsaj_Stavek(Text : String): Boolean;
Var Beseda : String;
 Begin
  While Stevec_Crk <> Length(Text) Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Text,False);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'NUMBER' Then
     Begin
      Beseda := Parsaj_Number(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'VARCHAR2' Then
     Begin
      Beseda := Parsaj_Varchar2(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'DATE' Then
     Begin
      Beseda := Parsaj_Date(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TABLESPACE' Then
     Begin
      Beseda := Parsaj_TableSpace(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'NVL' Then
     Begin
      Beseda := Parsaj_Nvl(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'CEIL' Then
     Begin
      Beseda := Parsaj_Ceil(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'SUBSTR' Then
     Begin
      Beseda := Parsaj_Substr(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TO_NUMBER' Then
     Begin
      Beseda := Parsaj_To_Number(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TRUNC' Then
     Begin
      Beseda := Parsaj_Trunc(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'COUNT' Then
     Begin
      Beseda := Parsaj_Count(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TO_CHAR' Then
     Begin
      Beseda := Parsaj_To_Char(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = Chr(124) Then
     Begin
      Beseda := Parsaj_Vezaj(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = '''' Then
     Begin
      Beseda := Parsaj_Narekovaj(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    Zapisi_Besedo(Text2,Beseda);
   End;

//  Zapisi_Besedo(Text2,Parsaj_Outer_Join(Text2+' '));
  Result :=   True;

{}
 End;


Function TKonvertSQL.Parsaj_Outer_Join(Text : String): String;
Var I,J : Integer;
    Resitev : String;
    From_Str : String;
    Z_From, K_From , Z_Pogoj, K_Pogoj : Integer;
    Kje_Je_Join : Integer;
    Pogoj_Str : String;
    Je_Join : Boolean;
    Beseda : STring;
    Levi_Desni : String;
    PRva_tab, Druga_Tab : String;
    Prvi_Del, From_Del, Pogoj_Del,Drugi_Del : String;
    TMP_Str  : STring;
 Begin

  TMP_Str := Text;
  Je_Join := False;

 Repeat
  Je_Join := False;
  For I := 2 To Length(Tmp_Str)-1 Do
   Begin
    If (Tmp_Str[I]='+') And (Tmp_Str[I-1]='(') And (Tmp_Str[I+1]=')') Then
     Begin
      Kje_Je_Join := I;
      Je_Join := True;
     End;
   End;

   Levi_Desni := '';
   If Je_Join Then
    Begin //join je! Preveri ali je levi ali desni
     For I := Kje_Je_Join DownTo 5 Do
      Begin
        If (Tmp_Str[I]= '=') And (Levi_Desni='') Then
         Begin
          Levi_Desni := 'DESNI';
          K_Pogoj := Kje_Je_Join+1;
         End;
        If ((UpperCase(Tmp_Str[I-5] + Tmp_Str[I-4]+ Tmp_Str[I-3]+ Tmp_Str[I-2]+ Tmp_Str[I-1])= 'WHERE')Or(UpperCase(Tmp_Str[I-3]+ Tmp_Str[I-2]+ Tmp_Str[I-1])= 'AND')) And (Levi_Desni='') Then
         Begin
          Levi_Desni := 'LEVI';
          Z_Pogoj := I;
         End;
      End;//for I downto

      If Levi_Desni = 'LEVI' Then
       Begin
        K_Pogoj := 0;
        For I := Kje_Je_Join To Length(TMP_Str)-5 Do
         Begin
          If ((UpperCase(Tmp_Str[I+1] + Tmp_Str[I+2]+ Tmp_Str[I+3]+ Tmp_Str[I+4]+ Tmp_Str[I+5])= 'WHERE')Or(UpperCase(Tmp_Str[I+1]+ Tmp_Str[I+2]+ Tmp_Str[I+3])= 'AND')Or(UpperCase(Tmp_Str[I+1]+ Tmp_Str[I+2])= 'OR'))And(K_Pogoj = 0) Then
           Begin
            If K_Pogoj = 0 Then K_Pogoj := I;
           End; //if
         End; //for
         If K_Pogoj =0 Then K_Pogoj := Length(Tmp_Str);
       End;

       If Levi_Desni = 'DESNI' Then
        Begin
         Z_Pogoj := 0;
         For I := Kje_Je_Join DownTo 5 Do
          Begin
           If ((UpperCase(Tmp_Str[I-5] + Tmp_Str[I-4]+ Tmp_Str[I-3]+ Tmp_Str[I-2]+ Tmp_Str[I-1])= 'WHERE')Or(UpperCase(Tmp_Str[I-3]+ Tmp_Str[I-2]+ Tmp_Str[I-1])= 'AND')Or(UpperCase(Tmp_Str[I-2]+ Tmp_Str[I-1])= 'OR')) Then
            Begin
             If Z_Pogoj = 0 Then Z_Pogoj := I;
            End;
          End;//for

        End; //if desni
     Drugi_Del := RightStr(LeftStr(Tmp_Str,K_Pogoj),K_Pogoj-Z_Pogoj);

     Replace(Drugi_Del,'(+)','',False);
     If Levi_Desni ='LEVI'
        Then Replace(Drugi_Del,'=','=*',False)
        Else Replace(Drugi_Del,'=','*=',False);


     Tmp_STR :=
     LeftStr(Tmp_Str,Z_Pogoj)+
     Drugi_Del +
     RightStr(Tmp_Str,Length(Tmp_Str)-K_Pogoj);

    End; //if je join




  Until NOT Je_Join;

  Result := Tmp_Str;
 End;


Function TKonvertSQL.Parsaj_Narekovaj(Text : String): String;
Var Date_St : String;
 Begin
  Date_St := '';
  Try
   Date_St := Text[Stevec_Crk+1]+Text[Stevec_Crk+2]+Text[Stevec_Crk+3]+Text[Stevec_Crk+4]+Text[Stevec_Crk+5]+Text[Stevec_Crk+6]+Text[Stevec_Crk+7]+Text[Stevec_Crk+8]+Text[Stevec_Crk+9]+Text[Stevec_Crk+10];
  Except
  End;
   If Date_St ='DD.MM.YYYY' Then
    Begin
     Result := '104';
     Stevec_Crk := Stevec_Crk+11;
    End Else Result := '''';
 End;

 Function TKonvertSQL.Parsaj_Number(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
    Obdelava  : Boolean;
 Begin
  Obdelava := True;
  Oklepaji := 0;
  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);
    If Oklepaji=0 Then Obdelava := False;
   End;
   Result := 'FLOAT';

 End;

 Function TKonvertSQL.Parsaj_Varchar2(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
    Obdelava  : Boolean;
    Stara_Beseda : String;
 Begin
  Obdelava := True;
  Oklepaji := 0;


  While Obdelava Do
   Begin
    If Beseda <> ' ' Then Stara_Beseda := Beseda;
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);
    If (Oklepaji=0) And (Beseda = ')') Then Obdelava := False;
   End;
   Result := 'VARCHAR('+Stara_Beseda+')';

 End;

 Function TKonvertSQL.Parsaj_Date(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
 Begin
  Result := 'DATETIME';
 End;



Function TKonvertSQL.Parsaj_To_Char(Text : String): String;
 Begin
  Result := 'CONVERT(VARCHAR(40),';
  Inc(Stevec_Crk);
 End;

Function TKonvertSQL.Parsaj_To_Number(Text : String): String;
 Var Tmp_Str : String;
     Beseda  : String;
 Begin
  TMp_Str := '';
  Inc(Stevec_Crk);
  Beseda := Preberi_Naslednjo_Besedo(Text);
  While Beseda <> ')' Do
   Begin

    If Length(Beseda)> 2 Then Tmp_Str := Tmp_STR+' CAST('+Beseda+' AS FLOAT) '
                         Else Tmp_Str:= Tmp_Str + Beseda;
    Beseda := Preberi_Naslednjo_Besedo(Text);

   End;
  Result := Tmp_Str;
 End;


Function TKonvertSQL.Parsaj_Substr(Text : String): String;
 Begin
  Result := 'SUBSTRING';
 End;

Function TKonvertSQL.Parsaj_Nvl(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
 Begin
  Result := 'ISNULL';
 End;

Function TKonvertSQL.Parsaj_Ceil(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
 Begin
  Result := 'CEILING';
 End;

 Function TKonvertSQL.Parsaj_Count(Text : String): String;
 Var Tmp_Str : String;
     Beseda  : String;
 Begin
  TMp_Str := '';
  Inc(Stevec_Crk);
  Beseda := Preberi_Naslednjo_Besedo(Text);
  While Beseda <> ')' Do
   Begin
    Tmp_str := Tmp_Str+Beseda;
    Beseda := Preberi_Naslednjo_Besedo(Text);
   End;
  Result := ' CAST(COUNT('+Tmp_Str+') AS FLOAT )';
 End;


 Function TKonvertSQL.Parsaj_Trunc(Text : String): String;
 Var Tmp_Str : String;
     Beseda  : String;
 Begin
  TMp_Str := '';
  Inc(Stevec_Crk);
  Beseda := Preberi_Naslednjo_Besedo(Text);
  While Beseda <> ')' Do
   Begin

    If Length(Beseda)> 2 Then Tmp_Str := Tmp_STR+' CAST(ROUND(CAST('+Beseda+' AS FLOAT),0,1) AS DATETIME) '
                         Else Tmp_Str:= Tmp_Str + Beseda;
    Beseda := Preberi_Naslednjo_Besedo(Text);

   End;
  Result := Tmp_Str;
 End;

 Function TKonvertSQL.Parsaj_TableSpace(Text : String): String;
Var Beseda : String;
    Oklepaji : Integer;
    Obdelava : Boolean;
 Begin
  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If Beseda = ';' Then Obdelava := False;
   End;
  Result := ';';
 End;

Function TKonvertSQL.Parsaj_Round(Text : String): String;
 Var Round_Str : String;
     Obdelava      : Boolean;
     Beseda        : String;
     Stevilo_Pravih_Znakov : Integer;
     Str_Temp              : String;
     Oklepaji              : Integer;
     Beseda_Je_Date_Time   : Boolean;
 Begin
  Round_Str := '';
  Obdelava := True;
  Stevilo_Pravih_Znakov := 0;
  Oklepaji := 0;
  Beseda_Je_Date_Time := False;
  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);

    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Text);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Text);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Text,True);
     End Else
    If UpperCase(Beseda) = 'NVL' Then
     Begin
      Beseda := Parsaj_Nvl(Text);
     End Else
    If UpperCase(Beseda) = 'CEIL' Then
     Begin
      Beseda := Parsaj_Ceil(Text);
     End Else
    If UpperCase(Beseda) = 'SUBSTR' Then
     Begin
      Beseda := Parsaj_Substr(Text);
     End Else
    If UpperCase(Beseda) = Chr(124) Then
     Begin
      Beseda := Parsaj_Vezaj(Text);
     End;

    Beseda_Je_Date_Time := False;
    If Length(Beseda) >= 3 Then
      If UpperCase(Beseda[Length(Beseda)-2]+Beseda[Length(Beseda)-1]+Beseda[Length(Beseda)]) = 'URA' Then       Beseda_Je_Date_Time := True
    Else Beseda_Je_Date_Time := False;

    If (Length(Beseda) >= 5) And Not(Beseda_Je_Date_Time) Then
      If UpperCase(Beseda[Length(Beseda)-4]+Beseda[Length(Beseda)-3]+Beseda[Length(Beseda)-2]+Beseda[Length(Beseda)-1]+Beseda[Length(Beseda)]) = 'DATUM' Then Beseda_Je_Date_Time := True
    Else  Beseda_Je_Date_Time := False;

    If Beseda_Je_Date_Time Then Beseda :=' CONVERT(FLOAT,'+Beseda+') ';

    If Oklepaji = 0 Then Obdelava:= False
     Else
     Begin
      Round_Str := Round_Str + Beseda;
     End;
   End;

   Round_Str := 'ROUND'+Round_Str +',0) ';
   Replace(Round_Str,',0,0',',0',False);

   Result := Round_Str;

//   Result := 'ROUND'+Round_Str +',0) ';
 End;


Function TKonvertSQL.Parsaj_To_Date(Text : String;Znotraj_Rounda : Boolean): String;
 Var Datum_Ura_Str : String;
     Obdelava      : Boolean;
     Beseda        : String;
     Stevilo_Pravih_Znakov : Integer;
     Dvodelni_Str          : Boolean;
     Str_Temp              : String;
 Begin
  Datum_Ura_Str := '';
  Obdelava := True;
  Stevilo_Pravih_Znakov := 0;
  Dvodelni_Str          := False;

  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Text);
    If Beseda <> ' ' Then Inc(Stevilo_Pravih_Znakov);
    If (Beseda = ' ') And (Stevilo_Pravih_Znakov = 3) Then Dvodelni_Str := True;
    If (Stevilo_Pravih_Znakov = 3) And (Beseda <> ' ') Then Datum_Ura_Str := Beseda;

    If (Stevilo_Pravih_Znakov = 4) And Dvodelni_Str Then Datum_Ura_Str := Datum_Ura_Str +' '+ Beseda;
    If Beseda = ')' Then Obdelava := False;
   End;

   {String imamo - treba se obrnit mesece in dneve}
   If Datum_Ura_Str[2] = '.' Then
    Datum_Ura_Str := '0' + Datum_Ura_Str;

   If Datum_Ura_Str[5] = '.' Then
    Begin
     Str_Temp := copy(Datum_Ura_Str,1,3)+'0'+copy(Datum_Ura_Str,4,Length(Datum_Ura_Str)-3);
     Datum_Ura_Str := Str_Temp;
    End;
    {Format je ze pravi sedaj se obrnemo}

{    If Datum_Ura_Str[3] = '.' Then
     Begin
      Str_Temp := copy(Datum_Ura_Str,4,2)+'.'+copy(Datum_Ura_Str,1,2)+copy(Datum_Ura_Str,6,Length(Datum_Ura_Str)-5);
      Datum_Ura_Str := Str_Temp;
     End;}

  If Dvodelni_Str Then Result := ' CONVERT(DATETIME,'''+Datum_Ura_Str+''',104) '
                  Else Result := ' CONVERT(DATETIME,'''+Datum_Ura_Str+''',104) ';

//  Result := ''''+Datum_Ura_Str+'''';
 {}
 If Znotraj_Rounda Then Result := ' CONVERT(FLOAT,'+Result+') ';
 End;

Function TKonvertSQL.Parsaj_Vezaj(Text : String): String;
 Begin
  If Text[Stevec_Crk+1] <> Chr(124) Then
   Begin
    Result := Chr(124);
   End Else
   Begin
    Inc(Stevec_Crk);
    Result := '+';
   End;
 End;

Function TKonvertSQL.Parsaj_Decode(Text : String): String;
 Var Obdelava : Boolean;
     Stevilo_Pravih_Znakov : Integer;
     Pozicija          : Integer;
     Pred_Prejsnja_Beseda   : String;
     Prejsnja_Beseda   : String;
     Beseda : String;
     Celi_Decode     : String;
     Oklepaji        : Integer;
     SumStr          : String;
     SumOklepaji     : Integer;
     //------
     St_Parametrov   : Integer;
     I               : Integer;
     xyz             : Integer;
 Begin
   Oklepaji := 0;
   St_Parametrov := 1;
   I := Stevec_Crk;
  Repeat
   Inc(I);
   If Text[I] = '(' Then Inc(Oklepaji);
   If Text[I] = ')' Then Dec(Oklepaji);
   If (Oklepaji=1) And (Text[I] = ',') Then Inc(St_Parametrov);
  Until Oklepaji=0;

   xyz := 1;
  Obdelava := True;
  Stevilo_Pravih_Znakov := 0;
  Pozicija := 0;
  Prejsnja_Beseda := '';
  Celi_Decode     := '';
  Oklepaji        := 0;


  While Obdelava Do
   Begin
    If Stevec_Crk > Length(Text) Then
     Begin
      ShowMessage('Napaka v DECODE stavku');
      Result := '';
      Exit;
     End;

    Beseda := Preberi_Naslednjo_Besedo(Text);

    If Beseda = '(' Then Inc(Oklepaji);
    If (Beseda <> ' ') And (Oklepaji <= 1) Then Inc(Stevilo_Pravih_Znakov);
    If Beseda = ')' Then Dec(Oklepaji);

    If (Beseda=',') And (Oklepaji=1)
     Then
      Begin
       I := 1;
       Inc(xyz);
      End Else I := 0;

    If (Stevilo_Pravih_Znakov=1) And (Beseda='(') Then
      Beseda := 'CASE ' Else
    If (I=1)And(xyz=st_Parametrov) Then
      Beseda := ' ELSE ' Else
    If (I=1) Then
     Begin
      If (xyz Mod 2)= 1 Then Beseda := ' THEN '
                        Else Beseda := ' WHEN ';
      Inc(Pozicija);
     End Else
    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Text);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Text);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Text,True);
     End Else
    If UpperCase(Beseda) = 'NVL' Then
     Begin
      Beseda := Parsaj_Nvl(Text);
     End Else
    If UpperCase(Beseda) = 'CEIL' Then
     Begin
      Beseda := Parsaj_Ceil(Text);
     End Else
    If UpperCase(Beseda) = 'SUBSTR' Then
     Begin
      Beseda := Parsaj_Substr(Text);
     End Else
    If UpperCase(Beseda) = 'TRUNC' Then
     Begin
      Beseda := Parsaj_Trunc(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'COUNT' Then
     Begin
      Beseda := Parsaj_Count(Text);
      Zapisi_Besedo(Text2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TO_NUMBER' Then
     Begin
      Beseda := Parsaj_To_Number(Text);
     End Else
    If UpperCase(Beseda) = 'TO_CHAR' Then
     Begin
      Beseda := Parsaj_To_Char(Text);
     End Else
    If UpperCase(Beseda) = Chr(124) Then
     Begin
      Beseda := Parsaj_Vezaj(Text);
     End;


     If (Beseda = ')' ) And (Oklepaji = 0)Then
      Begin
       Celi_Decode := Celi_Decode + ' '+Pred_Prejsnja_Beseda+' '+Prejsnja_Beseda+' END ';
       Obdelava := False;
       Result := Celi_Decode;
      End Else
      Begin
       If I = 1 Then
        Begin
         Celi_Decode := Celi_Decode + Pred_Prejsnja_Beseda;
         Pred_Prejsnja_Beseda := Prejsnja_Beseda;
         Prejsnja_Beseda := Beseda;
         Result := Celi_decode;
        End Else
        Begin
         Prejsnja_Beseda := Prejsnja_Beseda+Beseda;
         Result := Celi_decode;
        End;
      End;





   End;
 End;

Function TKonvertSQL.Preberi_Naslednjo_Besedo(Text : String):String;
 Var Beseda : String;
 Begin
  Beseda := '';
  While Stevec_Crk < Length(Text) Do
   Begin
    Inc(Stevec_Crk);
    Beseda := Beseda + Text[Stevec_Crk];
    If ((Text[Stevec_Crk+1] In Terminali) And
       Not(Text[Stevec_Crk]  In Terminali))
       Or
       (Not(Text[Stevec_Crk+1] In Terminali) And
       (Text[Stevec_Crk] In Terminali))
       Or
       ((Text[Stevec_Crk+1] In Terminali) And
       (Text[Stevec_Crk] In Terminali))
        Then

     Begin
      Result := Beseda;
      Exit;
     End;
     Result := Beseda;
   End;

 {}
 End;

Function TKonvertSQL.Preberi_Prejsnjo_Besedo(Text : String):String;
 Var Beseda : String;
 Begin
  Beseda := '';
  While Stevec_Crk > 0 Do
   Begin
    Dec(Stevec_Crk);
    Beseda := Text[Stevec_Crk]+Beseda;
    If ((Text[Stevec_Crk-1] In Terminali) And
       Not(Text[Stevec_Crk]  In Terminali))
       Or
       (Not(Text[Stevec_Crk-1] In Terminali) And
       (Text[Stevec_Crk] In Terminali))
       Or
       ((Text[Stevec_Crk-1] In Terminali) And
       (Text[Stevec_Crk] In Terminali))
        Then

     Begin
      Result := Beseda;
      Exit;
     End;
     Result := Beseda;
   End;

 {}
 End;


Function TKonvertSQL.Zapisi_Besedo(Var Text : String; Beseda : String):Boolean;
 Begin
 {}
  Text := Text + Beseda;
 End;

 Function Prevedi_SQL_Text(Text : String):String;
  Begin
   If MsSql
      Then Result := KonvertSQL.Prevedi_SQL(Text)
      Else Result := Text;
  End;

 Function Prevedi_SQL(SQL :TFDQuery):Boolean;
 Var Aktiven : Boolean;
  Begin
   If MsSql
      Then
       Begin
        Aktiven := SQL.Active;
        SQL.SQL.Text := KonvertSQL.Prevedi_SQL(SQL.SQL.Text);
        SQL.Active := Aktiven;
        Result := True;
       End Else Result := True;
  End;

initialization
 KonvertSQL := TKonvertSQL.Create;
 KonvertSQL.Debug := False;
end.
