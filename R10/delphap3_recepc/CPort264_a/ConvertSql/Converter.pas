unit Converter;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, ToolWin;


type
  TConvertSQL = class(TForm)
    Memo1: TMemo;
    Memo2: TMemo;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    StatusBar1: TStatusBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    Stevec_Crk : Integer;
    Terminali  : Set Of Char;
    { Public declarations }
    Procedure Inicializiraj_Terminale;
    Function Preberi_Naslednjo_Besedo(Memo : TMemo):String;
    Function Zapisi_Besedo(Memo : TMemo; Beseda : String):Boolean;
    Function Parsaj_Stavek(Memo : TMemo): Boolean;
    Function Parsaj_Decode(Memo : TMemo): String;
    Function Parsaj_To_Date(Memo : TMemo; Znotraj_Rounda : Boolean): String;
    Function Parsaj_Round(Memo : TMemo): String;
    Function Parsaj_Number(Memo : TMemo): String;
    Function Parsaj_Varchar2(Memo : TMemo): String;
    Function Parsaj_Date(Memo : TMemo): String;
    Function Parsaj_TableSpace(Memo : TMemo): String;

  end;

var
  ConvertSQL: TConvertSQL;

implementation

uses Test;

{$R *.DFM}
Procedure TConvertSQL.Inicializiraj_Terminale;
 Begin
  Terminali := [',',' ','(',')','''','*','+','/',';',Chr(10),Chr(9),Chr(13),Chr(218)];
 End;

Function TConvertSQL.Parsaj_Stavek(Memo : TMemo): Boolean;
Var Beseda : String;
 Begin
  While Stevec_Crk <> Length(Memo1.Lines.Text) Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Memo,False);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'NUMBER' Then
     Begin
      Beseda := Parsaj_Number(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'VARCHAR2' Then
     Begin
      Beseda := Parsaj_Varchar2(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'DATE' Then
     Begin
      Beseda := Parsaj_Date(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    If UpperCase(Beseda) = 'TABLESPACE' Then
     Begin
      Beseda := Parsaj_TableSpace(Memo);
      Zapisi_Besedo(Memo2,Beseda);
     End Else
    Zapisi_Besedo(Memo2,Beseda);
   End;
  Result := True;
{}
 End;


 Function TConvertSQL.Parsaj_Number(Memo : TMemo): String;
Var Beseda : String;
    Oklepaji : Integer;
    Obdelava  : Boolean;
 Begin
  Obdelava := True;
  Oklepaji := 0;
  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);
    If Oklepaji=0 Then Obdelava := False;
   End;
   Result := 'FLOAT';

 End;

 Function TConvertSQL.Parsaj_Varchar2(Memo : TMemo): String;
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
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);
    If (Oklepaji=0) And (Beseda = ')') Then Obdelava := False;
   End;
   Result := 'VARCHAR('+Stara_Beseda+')';

 End;

 Function TConvertSQL.Parsaj_Date(Memo : TMemo): String;
Var Beseda : String;
    Oklepaji : Integer;
 Begin
  Result := 'DATETIME';
 End;

 Function TConvertSQL.Parsaj_TableSpace(Memo : TMemo): String;
Var Beseda : String;
    Oklepaji : Integer;
    Obdelava : Boolean;
 Begin
  While Obdelava Do
   Begin
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
    If Beseda = ';' Then Obdelava := False;
   End;
  Result := ';';
 End;

Function TConvertSQL.Parsaj_Round(Memo : TMemo): String;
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
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
    If Beseda = '(' Then Inc(Oklepaji);
    If Beseda = ')' Then Dec(Oklepaji);

    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Memo);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Memo);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Memo,True);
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

   Result := 'ROUND'+Round_Str +',0) ';
 End;


Function TConvertSQL.Parsaj_To_Date(Memo : TMemo;Znotraj_Rounda : Boolean): String;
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
    Beseda := Preberi_Naslednjo_Besedo(Memo1);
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

    If Datum_Ura_Str[3] = '.' Then
     Begin
      Str_Temp := copy(Datum_Ura_Str,4,2)+'.'+copy(Datum_Ura_Str,1,2)+copy(Datum_Ura_Str,6,Length(Datum_Ura_Str)-5);
      Datum_Ura_Str := Str_Temp;
     End;
  Result := ''''+Datum_Ura_Str+'''';
 {}
 If Znotraj_Rounda Then Result := ' CONVERT(FLOAT,'+Result+') ';
 End;


Function TConvertSQL.Parsaj_Decode(Memo : TMemo): String;
 Var Obdelava : Boolean;
     Stevilo_Pravih_Znakov : Integer;
     Pozicija          : Integer;
     Pred_Prejsnja_Beseda   : String;
     Prejsnja_Beseda   : String;
     Beseda : String;
     Celi_Decode     : String;
     Oklepaji        : Integer;

 Begin
  Obdelava := True;
  Stevilo_Pravih_Znakov := 0;
  Pozicija := 0;
  Prejsnja_Beseda := '';
  Celi_Decode     := '';
  Oklepaji        := 0;


  While Obdelava Do
   Begin
    If Stevec_Crk > Length(Memo.Lines.Text) Then
     Begin
      ShowMessage('Napaka v DECODE stavku');
      Result := '';
      Exit;
     End;

    Beseda := Preberi_Naslednjo_Besedo(Memo1);

    If Beseda = '(' Then Inc(Oklepaji);
    If (Beseda <> ' ') And (Oklepaji <= 1) Then Inc(Stevilo_Pravih_Znakov);
    If Beseda = ')' Then Dec(Oklepaji);

    If (Stevilo_Pravih_Znakov=1) And (Beseda='(') Then
      Beseda := 'CASE ' Else
    If (Stevilo_Pravih_Znakov Mod 2 =1)  And (Beseda=',') Then
     Begin
      If (Pozicija Mod 2)= 1 Then Beseda := ' THEN '
                            Else Beseda := ' WHEN ';
      Inc(Pozicija);
     End Else
    If UpperCase(Beseda) = 'ROUND' Then
     Begin
      Beseda := Parsaj_Round(Memo);
     End Else
    If UpperCase(Beseda) = 'DECODE' Then
     Begin
      Beseda := Parsaj_Decode(Memo);
     End Else
    If UpperCase(Beseda) = 'TO_DATE' Then
     Begin
      Beseda := Parsaj_To_Date(Memo,True);
     End;


     If (Beseda = ')' ) And (Oklepaji = 0)Then
      Begin
       Celi_Decode := Celi_Decode + ' ELSE '+Prejsnja_Beseda+' END ';
       Obdelava := False;
       Result := Celi_Decode;
      End Else
      Begin
       Celi_Decode := Celi_Decode + Pred_Prejsnja_Beseda;
       Pred_Prejsnja_Beseda := Prejsnja_Beseda;
       Prejsnja_Beseda := Beseda;
       Result := Celi_decode;
      End;





   End;
 End;

Function TConvertSQL.Preberi_Naslednjo_Besedo(Memo : TMemo):String;
 Var Beseda : String;
 Begin
  Beseda := '';
  While Stevec_Crk < Length(Memo.Lines.Text) Do
   Begin
    Inc(Stevec_Crk);
    Beseda := Beseda + Memo.Lines.Text[Stevec_Crk];
    If ((Memo.Lines.Text[Stevec_Crk+1] In Terminali) And
       Not(Memo.Lines.Text[Stevec_Crk]  In Terminali))
       Or
       (Not(Memo.Lines.Text[Stevec_Crk+1] In Terminali) And
       (Memo.Lines.Text[Stevec_Crk] In Terminali))
       Or
       ((Memo.Lines.Text[Stevec_Crk+1] In Terminali) And
       (Memo.Lines.Text[Stevec_Crk] In Terminali))
        Then

     Begin
      Result := Beseda;
      Exit;
     End;
     Result := Beseda;
   End;

 {}
 End;

Function TConvertSQL.Zapisi_Besedo(Memo : TMemo; Beseda : String):Boolean;
 Begin
 {}
  Memo.Text := Memo.Text + Beseda;
 End;

procedure TConvertSQL.Button1Click(Sender: TObject);
 Var Beseda : String;
begin
 Memo2.Lines.Clear;
 Stevec_Crk := 0;
 Parsaj_Stavek(Memo1);
end;

procedure TConvertSQL.FormCreate(Sender: TObject);
begin
 Inicializiraj_Terminale;
end;

procedure TConvertSQL.ToolButton1Click(Sender: TObject);
begin
 Memo2.Lines.Clear;
 Stevec_Crk := 0;
 Parsaj_Stavek(Memo1);
end;

procedure TConvertSQL.ToolButton4Click(Sender: TObject);
 Var I : Integer;
     St : TCaption;
begin
 If OpenDialog1.Execute Then
  Begin
   St := '';

   For I := 1 To OpenDialog1.Files.Count Do
    Begin
     Memo1.Lines.LoadFromFile(OpenDialog1.Files[I-1]);
     St := St + Chr(13)+Chr(10)+Memo1.Text;
    End;
    Memo1.Text := St;
  End;
end;

procedure TConvertSQL.ToolButton5Click(Sender: TObject);
begin
 If SaveDialog1.Execute Then
 Memo2.Lines.SaveToFile(SaveDialog1.FileName);
end;

procedure TConvertSQL.FormResize(Sender: TObject);
begin
 Memo1.Height := Round((Height - ToolBar1.Height -StatusBar1.Height )/2);
end;

procedure TConvertSQL.FormShow(Sender: TObject);
begin
 FormResize(Sender);
end;

end.
