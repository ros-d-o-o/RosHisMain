unit Comm_Glob;
interface

type
 TAnfrag = Record
   Case A:Integer of
   1 : (
       THeader1        : Array[0..3] Of Char;
       Kasa            : Array[0..3] Of Char;
       THeader2        : Array[0..3] Of Char;
       Status          : Array[0..3] Of Char;
       Soba            : Array[0..5] Of Char;
       CR              : Array[0..7] Of Char;
       Kelner          : Array[0..3] Of Char;
       );
   2 : (
       ST : Array[0..33] Of Char;
       );
      End;

 TAnfrag_O = Record
   Case A:Integer of //69
   1 : (
       THeader1        : Array[0..3] Of Char; //4
       Kasa            : Array[0..3] Of Char; //4
       THeader2        : Array[0..3] Of Char; //4
       Status          : Array[0..3] Of Char; //4
       Soba            : Array[0..11] Of Char; //12
       CR              : Array[0..9] Of Char; //10
       Blank1          : Array[0..15] Of Char; //16
       CR1             : Array[0..9] Of Char; //10
       Blank2          : Array[0..0] Of Char; //1
       CR2             : Array[0..9] Of Char; //10
       );
   2 : (
       ST : Array[0..74] Of Char;
       );
      End;


 TBuchung = Record
   Case A:Integer of
   1 : (
       THeader1        : Array[0..3] Of Char;
       Kasa            : Array[0..3] Of Char;
       THeader2        : Array[0..3] Of Char;
       Status          : Array[0..3] Of Char;
       Soba            : Array[0..5] Of Char;
       Znesek0         : Array[0..7] Of Char;
       Znesek1         : Array[0..7] Of Char;
       Znesek2         : Array[0..7] Of Char;
       DDV1            : Array[0..7] Of Char;
       DDV2            : Array[0..7] Of Char;
       DDV3            : Array[0..7] Of Char;
       DDV4            : Array[0..7] Of Char;
       DDV5            : Array[0..7] Of Char;
       Kelner          : Array[0..3] Of Char;
       Napitnina       : Array[0..7] Of Char;
       Racun           : Array[0..7] Of Char;
       );
   2 : (
       ST : Array[0..105] Of Char;
       );
   End;

 TBuchung_O = Record
   Case A:Integer of
   1 : (
       THeader1        : Array[0..3] Of Char; //4
       Kasa            : Array[0..3] Of Char; //4
       THeader2        : Array[0..3] Of Char; //4
       Status          : Array[0..3] Of Char; //4
       Soba            : Array[0..11] Of Char; //12
       DDV1            : Array[0..9] Of Char; //10
       DDV2            : Array[0..9] Of Char; //10
       DDV3            : Array[0..9] Of Char; //10
       DDV4            : Array[0..9] Of Char; //10
       DDV5            : Array[0..9] Of Char; //10
       );
   2 : (
       ST : Array[0..77] Of Char;
       );
   End;

  TAntwort = Record
    THeader1        : String[4];
    Kasa            : String[4];
    THeader2        : String[4];
    Status          : String[4];
    Soba            : String[6];
    CR              : String[8];
    Gost            : String[16];
   End;

Var Anfrag  : TAnfrag;
    Buchung : TBuchung;
    Anfrag_O: TAnfrag_O;
    Buchung_O: TBuchung_O;
//    Vrsta   : Variant; //FIFO
//    Vrsta_2 : Variant; //FIFO
    Vrsta   : Array[0..25,1..256] Of Char; //FIFO
    Vrsta_2 : Array[0..25,1..256] Of Char; //FIFO
    Kazalec_1  : Integer; //kaže na prvo prazno pozicijo
    Kazalec_2 : Integer; //kaže na prvo prazno pozicijo
    Sistem    : Integer=1; //1=FDS 2=OSCAR
    Namesto_ST_Sobe_ST_Kartice : Boolean = False;
    Stevilo_SynH : Integer = 0;
    Stevilo_SynB : Integer = 0;
    RCV_Start_H : String;
    RCV_Start_B : String;
    SND_Start_H : String;
    SND_Start_B : String;

Const Stx = Chr(2);
      Etx = Chr(3);
      Ack = Chr(6);
      Nak = Chr(21);
      Syn = Chr(22);
      Eot = Chr(4);
      Dle = Chr(16);
      Rs  = Chr(30);
      Nul = Chr(0);
      Enq = Chr(5);
      RCV_Stop_B  = Etx+'?';
      RCV_Stop_H  = Eot;
      SND_Stop_B  = Etx;
      SND_Stop_H  = Eot;
      SND_Ack     = Dle+'?';

 Function  Zahtevek_Info(Niz:String) : Boolean;
 Function  Zahtevek_Placilo(Niz:String) : Boolean;
 Procedure Init_Vrsta;
 Function  Min(A,B:Integer):Integer;
 Function  Sestavi_Izhodno_Sporocilo(THeader1, Kasa, THeader2, Status, Soba, CR, Vse : Array Of Char;Sporocilo:String):String;
 Function  Str_LRC(St:String):Byte;
 Function  Ali_Je(Komanda,Str:String):Boolean;
implementation
  Uses DataHotel,StrFunc,FormMain;

 Function  Ali_Je(Komanda,Str:String):Boolean;
 Var I : Integer;
  Begin
  Try
   If Length(Komanda) > Length(Str) Then
    Begin
     Result := False;
     Exit;
    End;
   For I := Length(Komanda) DownTo 1 Do
    Begin
     If (Komanda[I] <> Str[Length(Str)-(Length(Komanda)-I)]) And (Komanda[I]<>'?') Then
      Begin
       Result := False;
       Exit;
      End;
    End;
   Result := True;
   Except
    Result := False;
   End;
  End;

 Function  Str_LRC(St:String):Byte;
  Var Lrc : Byte;
      I   : Integer;
 Begin
     Lrc := 0;
     For I := 1 To  Length(St) Do
      Begin
       Lrc := Lrc XOR Ord(St[I]);
      End;
  Result := Lrc;
 End;

 Function  Sestavi_Izhodno_Sporocilo(THeader1, Kasa, THeader2, Status, Soba, CR,Vse : Array Of Char;Sporocilo:String):String;
 Var MSG : String;
  Stat   : String;
  Head : String;
  MyAnfrag_O  : TAnfrag_O;
  MyBuchung_O : TBuchung_O;
   I          : Integer;
  Begin
  Case Sistem Of
   1: Begin
       If (Sporocilo = 'NE OBSTAJA') Or (Sporocilo = 'ERROR')
//        Then Stat := '0005'  //4.2.2003 Tomi - Knjiženje na prazno sobo
        Then Stat := '0001'
        Else Stat := '0000';
       Head := '0308';
       Sporocilo := LeftStr(RPad(Sporocilo,16),16);

     //      Msg := THeader1[0]+THeader1[1]+THeader1[2]+THeader1[3]+
           Msg := Head+
                  THeader2[0]+THeader2[1]+THeader2[2]+THeader2[3]+
                  Kasa[0]+Kasa[1]+Kasa[2]+Kasa[3]+
                  Stat+
                  Soba[0]+Soba[1]+Soba[2]+Soba[3]+Soba[4]+Soba[5]+
                  CR[0]+CR[1]+CR[2]+CR[3]+CR[4]+CR[5]+CR[6]+CR[7]+
                  Sporocilo;
        Result := Msg;
       End;
   2: Begin
       FillChar(MyAnfrag_O,SizeOf(MyAnfrag_O),'0');
       FillChar(MyBuchung_O,SizeOf(MyBuchung_O),'0');
       Head := '0308';
       If Status = '0008' Then
         Try
          For I := 0 To 68 Do MyAnfrag_O.ST[I] := Vse[I];
         Except
         End;
       If Status = '0009' Then
         Try
          For I := 0 To 71 Do MyBuchung_O.ST[I] := Vse[I];
         Except
         End; 

       If (Sporocilo = 'NE OBSTAJA') Or (Sporocilo = 'ERROR')
        Then Stat := '0001'
        Else
        Begin
         If Status = '0009' Then Stat := '0005' //potrditev knjiženja
                            Else Stat := '0000'; //gost je v sobi


        End;
        If Status = '0008' Then // Ali je gost v hotelu
         Begin
          Msg := Head+
                 MyAnfrag_O.THeader2+
                 MyAnfrag_O.Kasa+
                 Stat+
                 MyAnfrag_O.Soba+
                 MyAnfrag_O.CR+
                 LeftStr(RPad(Sporocilo,16),16)+
                 MyAnfrag_O.CR1+
                 MyAnfrag_O.Blank2+
                 MyAnfrag_O.CR2;
         End Else
        If Status = '0009' Then //poroèilo o knjiženju
         Begin
          Msg := Head+
                 MyBuchung_O.THeader2+
                 MyBuchung_O.Kasa+
                 Stat+
                 MyBuchung_O.Soba+
                 MyBuchung_O.DDV1+
                 MyBuchung_O.DDV2+
                 MyBuchung_O.DDV3+
                 MyBuchung_O.DDV4+
                 MyBuchung_O.DDV5+
                 LeftStr(RPad(Sporocilo,16),16);
         End;
        Result := MSG
        //sestavljanje sporoèila za OSCAR sistem
      End;
      End; //case
  End;

 Function Min(A,B:Integer):Integer;
  Begin
   If A < B Then Result := A
            Else Result := B;
  End;


 Procedure Init_Vrsta;
  Begin
   Kazalec_1 := 0;
   Kazalec_2 := 0;

  End;

 Function Zahtevek_Info(Niz:String) : Boolean;
 Var I : Integer;
  Begin
   Case Sistem Of
    1: Begin
        FillChar(Anfrag,SizeOf(Anfrag),'0');
        For I := 1 To Length(Niz) Do
         Begin
          Try
           Anfrag.St[I-1] := Niz[I];
          Except
          End;
         End;

       If Anfrag.Status = '0008'
          Then Result := True
          Else Result := False;
       End;
    2: Begin
        FillChar(Anfrag_O,SizeOf(Anfrag_O),'0');
        For I := 1 To Length(Niz) Do
         Begin
          Try
           Anfrag_O.St[I-1] := Niz[I];
          Except
          End;
         End;

       If Anfrag_O.Status = '0008'
          Then Result := True
          Else Result := False;
       End;
      End; //case

  //
  End;

 Function Zahtevek_Placilo(Niz:String) : Boolean;
 Var I : Integer;
  Begin
   Case Sistem Of
    1: Begin
        FillChar(Buchung,SizeOf(Buchung),'0');
        For I := 1 To Length(Niz) Do
         Begin
          Try
           Buchung.St[I-1] := Niz[I];
          Except
          End;
         End;

       If Buchung.Status = '0009'
          Then Result := True
          Else Result := False;
       End;
    2: Begin
        FillChar(Buchung_O,SizeOf(Buchung_O),'0');
        For I := 1 To Length(Niz) Do
         Begin
          Try
           Buchung_O.St[I-1] := Niz[I];
          Except
          End;
         End;

       If Buchung_O.Status = '0009'
          Then Result := True
          Else Result := False;
       End;
      End;//case

  End;
end.
