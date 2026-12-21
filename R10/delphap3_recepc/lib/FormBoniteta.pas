unit FormBoniteta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, EmaConst, ComCtrls;

type
  TFrmBoniteta = class(TForm)
    Label1: TLabel;
    SB: TStatusBar;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
   Izhod : Boolean;
  public
    { Public declarations }
    Preveri_Boniteto : TPreveri_Boniteto;
    Function Vstavi_Kartico : Boolean;
    Function Preberi_Lojalnost(Var Boniteta:Integer;Var ST_Kartice:String;Var Datum_Zadnjega_Azuriranja:TDateTime;Var Naziv_Kupec:String):Boolean;

  end;

var
  FrmBoniteta: TFrmBoniteta;

implementation

uses  FormEmaSend, MyDialog{, UnitKasaMQ},DataEma, DataSQL,
  UnitPrevod;

{$R *.DFM}
Function TFrmBoniteta.Preberi_Lojalnost(Var Boniteta:Integer;Var ST_Kartice:String;Var Datum_Zadnjega_Azuriranja:TDateTime;Var Naziv_Kupec:String):Boolean;
Var Datum : TDateTime;
 A1,A2,A3 : String;
 Boniteta_Host    : Integer;
 DatumDo_Host,
 DatumOd_Host     : TDateTime;
 Kartica_Prebrana : Boolean;
 TmpMsg1          : TSporocilo;
 PodTip_KArtice   : String;
 Begin
  Kartica_Prebrana := False;
  If Boniteta = 0 Then
   Begin
    Caption := 'Lojalnostna kartica';
    Boniteta := 0;
    St_Kartice := '';
    Result  := Vstavi_Kartico;
    If Result = False Then Exit;
    Result  := Sporocilnik.Beri_lojalnostno_Kartico(Boniteta,Datum,A1,A2,A3,ST_Kartice);
    TmpMsg1 := TSporocilo.Create;
    TmpMsg1.Sestavljeno_Sporocilo := 'A3'+A3;
    PodTip_KArtice  := TmpMsg1.FieldByName['CTN'];
    Naziv_Kupec     := TmpMsg1.FieldByName['NM'];
    TmpMsg1.Free;
    If Not(DmEma.Je_Lojalna(ST_Kartice,'PET',PodTip_Kartice)) Then
     Begin
      VRedu('Kartica NI lojalna');
      Result := False;
     End Else
     Begin
      VRedu(PrevedenTekst('Bon. razred: ')+IntToSTr(Boniteta)+'  '+Naziv_Kupec+ #13+PrevedenTekst('Št kartice: ')+St_Kartice+' '+DateToSTr(Datum));
      Result := True;
     End;

//    VRedu('Bonitetni razred št: '+IntToStr(Boniteta));
    If Result = False Then Exit;
    Kartica_Prebrana := True;
    Datum_Zadnjega_Azuriranja := Datum;
   End;

  If Boniteta >= 0 Then //tomi 5.2.2004 ROS
   Begin
    If Not(Kartica_Prebrana) Then
     Begin
      Result := Sporocilnik.Beri_lojalnostno_Kartico(Boniteta,Datum,A1,A2,A3,ST_Kartice);
      If Result = False Then Exit;
      TmpMsg1 := TSporocilo.Create;
      TmpMsg1.Sestavljeno_Sporocilo := 'A3'+A3;
      Naziv_Kupec           := TmpMsg1.FieldByName['NM'];
      TmpMsg1.Free;
      VRedu(PrevedenTekst('Bon. razred: ')+IntToSTr(Boniteta)+'  '+Naziv_Kupec+ #13+PrevedenTekst('Št kartice: ')+St_Kartice+' '+DateToSTr(Datum));
     End;

     If (Date > DZH_Datum_ZadnjegaIzracuna_HOst) And
        (Datum_Zadnjega_Azuriranja<DZH_Datum_ZadnjegaIzracuna_HOst) Then
      Begin
       If {MQKasa.}Preveri_Boniteto(St_Kartice,Boniteta_Host,DatumOd_Host,DatumDo_Host) Then
        Begin
         Sporocilnik.Pisi_lojalnostno_Kartico(Boniteta_Host,DatumOd_HOst,A1,A2,A3);
         Boniteta := Boniteta_Host;
        End Else
        Begin
//         Result := False;
         Exit;
        End;
      End;
   End;

  If Boniteta = -1 Then
   Begin //èitanje kartice za edenar
    Caption := 'Preplaèniška kartica';
    St_Kartice := '';
    Result := Vstavi_Kartico;
    If Result = False Then Exit;
    Result := Sporocilnik.Beri_lojalnostno_Kartico(Boniteta,Datum,A1,A2,A3,ST_Kartice);
    If Result = False Then Exit;
    TmpMsg1 := TSporocilo.Create;
    TmpMsg1.Sestavljeno_Sporocilo := 'A3'+A3;
    PodTip_KArtice  := TmpMsg1.FieldByName['CTN'];
    Naziv_Kupec     := TmpMsg1.FieldByName['NM'];
    TmpMsg1.Free;
    If Not(DmEma.Je_Predplacniska(ST_Kartice,'PET',PodTip_Kartice)) Then
     Begin
      VRedu('Kartica NI predplaèniška');
      Result := False;
      Exit;
     End;
    Result := Sporocilnik.Preveri_Pin(A3);
    If Result = False Then
     Begin
      VRedu('Napaèna PIN koda!');
      Exit;
     End;
    Exit;
   End;

  //-Èekiraj Na HOST za lojalnost

 End;

Function TFrmBoniteta.Vstavi_Kartico : Boolean;
Var Vun : Boolean;
 Begin
  Show;
  Izhod := False;
  Vun := False;
  While Not(Vun) Do
   Begin
    VUn := Sporocilnik.Preveri_Lojalnostno_Kartico;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
    frmEmaSend.Delay(200);
    If Izhod Then
     Begin
      Result := False;
      Close;
      Exit;
     End;
   End;
   Result := TRue;
   Close;
 End;


procedure TFrmBoniteta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 If Key = Vk_Escape Then
  Begin
   Key := 0;
   Izhod := TRue;
  End;
end;

end.

