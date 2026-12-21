unit FormNapovedKuhinji;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmNapovedKuhinji = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label2: TLabel;
    SkupGostov: TEdit;
    grdNapovedKuh: TDBGrid;
    Label9: TLabel;
    SkupZajtrki: TEdit;
    SkupKosila: TEdit;
    SkupVecerje: TEdit;
    SkupZajtrki_D: TEdit;
    SkupKosila_D: TEdit;
    SkupVecerje_D: TEdit;
    SkupZajtrki_F: TEdit;
    SkupKosila_F: TEdit;
    SkupVecerje_F: TEdit;
    Label3: TLabel;
    rgTip_Gost: TRadioGroup;
    Label7: TLabel;
    cmbTip_gost: TwwDBLookupCombo;
    Label8: TLabel;
    rgTip_Prog: TRadioGroup;
    Label18: TLabel;
    cmbTip_prog: TwwDBLookupCombo;
    sqlTip_gost: TFDQuery;
    sqlTip_gostNAZIV: TStringField;
    sqlTip_gostTIP_GOST_ID: TFloatField;
    sqlTip_gostNAC_OBR_STORITEV: TFloatField;
    sqlTip_gostVRSTA_CENIK: TFloatField;
    sqlTip_gostPREOBLACENJE: TFloatField;
    sqlTip_prog: TFDQuery;
    sqlTip_progNAZIV: TStringField;
    sqlTip_progTIP_PROGRAM_ID: TFloatField;
    sqlTip_progSTORITEV_ID_ZDR: TFloatField;
    sqlTip_progOPROSCEN: TStringField;
    Label10: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label12: TLabel;
    Label11: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    cbObratOd: TComboBox;
    Label20: TLabel;
    cbObratDo: TComboBox;
    sqlOsnova: TFDQuery;
    cbSkupine: TCheckBox;
    sqlOsnovaMsSql: TFDQuery;
    Label17: TLabel;
    cbKategorija: TComboBox;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure grdNapovedKuhEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgTip_GostClick(Sender: TObject);
    procedure rgTip_ProgClick(Sender: TObject);
    procedure cmbTip_gostChange(Sender: TObject);
    procedure cmbTip_progChange(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbObratOdChange(Sender: TObject);
    procedure cbObratDoChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
  private
    { Private declarations }
    TipProstora,S_Gostov,
    S_Zaj,S_Kos,S_Vec,
    S_Zaj_D,S_Kos_D,S_Vec_D,
    S_Zaj_F,S_Kos_F,S_Vec_F : LongInt;

    Tip_gost,Tip_prog : Integer;
    OdKreditor,DoKreditor : LongInt;

    procedure NapolniGrid;
    procedure PostaviPregled;
  public
    { Public declarations }
    OdObrata, DoObrata : Integer;
    IzbranaKat : Integer;
    procedure ObdelajNapovedKuhinji;
  end;

var
  frmNapovedKuhinji: TfrmNapovedKuhinji;

implementation

uses
  DataSQL, UnitListeREC, UnitKonvertSQL, DataListe, AppGlob, 
  FormQR_NapovedKuhinji, Global_params, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmNapovedKuhinji.NapolniGrid;
var
  I,K : integer;
begin
  K := 0;
  grdNapovedKuh.Columns.Clear;
  for I:=0 to dmListe.sqlNapovedKuh.FieldCount-1 do
    if dmListe.sqlNapovedKuh.Fields[I].Visible then begin
      grdNapovedKuh.Columns.Add;
      grdNapovedKuh.Columns.Items[K].FieldName := dmListe.sqlNapovedKuh.Fields[I].FieldName;
      Inc(K);
    end;
end;

procedure TfrmNapovedKuhinji.ObdelajNapovedKuhinji;
var
  D : TDateTime;
begin
  with dmListe do begin
    cbSkupine.Checked := false;
    if (Recepcija_prm='BLED_GHT') then begin
      SkupZajtrki_D.Visible := false;
      SkupKosila_D.Visible := false;
      SkupVecerje_D.Visible := false;

      SkupZajtrki_F.Left := SkupZajtrki_D.Left;
      SkupKosila_F.Left := SkupKosila_D.Left;
      SkupVecerje_F.Left := SkupVecerje_D.Left;

      dmListe.sqlNapovedKuhKOLICINA_Z_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_K_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_V_D.Visible := false;

      dmListe.sqlNapovedKuhKOLICINA_Z_F.DisplayLabel :=  'Z - bistro';
      dmListe.sqlNapovedKuhKOLICINA_K_F.DisplayLabel :=  'K - bistro';
      dmListe.sqlNapovedKuhKOLICINA_V_F.DisplayLabel :=  'V - bistro';

      cbSkupine.Checked := true;

     { grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;

      grdNapovedKuh.Columns.Items[8].Title.Caption := 'Z - bistro';
      grdNapovedKuh.Columns.Items[9].Title.Caption := 'K - bistro';
      grdNapovedKuh.Columns.Items[10].Title.Caption := 'V - bistro';}
    end
    else if (Recepcija_prm='UNIOR') OR (Recepcija_prm='DELFIN') then begin
      SkupZajtrki_F.Visible := false;
      SkupKosila_F.Visible := false;
      SkupVecerje_F.Visible := false;

      dmListe.sqlNapovedKuhKOLICINA_Z_O.DisplayLabel :=  'Z - otrok';
      dmListe.sqlNapovedKuhKOLICINA_K_O.DisplayLabel :=  'K - otrok';
      dmListe.sqlNapovedKuhKOLICINA_V_O.DisplayLabel :=  'V - otrok';

      dmListe.sqlNapovedKuhKOLICINA_Z_O.Visible := true;
      dmListe.sqlNapovedKuhKOLICINA_K_O.Visible := true;
      dmListe.sqlNapovedKuhKOLICINA_V_O.Visible := true;

      dmListe.sqlNapovedKuhKOLICINA_Z_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_K_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_V_D.Visible := false;

      dmListe.sqlNapovedKuhKOLICINA_Z_F.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_K_F.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_V_F.Visible := false;

    end
    else if (Recepcija_prm<>'PALACE') {OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='DOBRNA')} then begin
      SkupZajtrki_D.Visible := false;
      SkupKosila_D.Visible := false;
      SkupVecerje_D.Visible := false;

      SkupZajtrki_F.Visible := false;
      SkupKosila_F.Visible := false;
      SkupVecerje_F.Visible := false;

      dmListe.sqlNapovedKuhKOLICINA_Z_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_K_D.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_V_D.Visible := false;

      dmListe.sqlNapovedKuhKOLICINA_Z_F.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_K_F.Visible := false;
      dmListe.sqlNapovedKuhKOLICINA_V_F.Visible := false;

      {grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;
      grdNapovedKuh.Columns.Items[8].Free;}
    end
    else if Recepcija_prm='PALACE' then begin
      dmListe.sqlNapovedKuhKOLICINA_Z_F.DisplayLabel :=  'Z-'+AnsiLowerCase(NazivFlambe_prm);
      dmListe.sqlNapovedKuhKOLICINA_K_F.DisplayLabel :=  'K-'+AnsiLowerCase(NazivFlambe_prm);
      dmListe.sqlNapovedKuhKOLICINA_V_F.DisplayLabel :=  'V-'+AnsiLowerCase(NazivFlambe_prm);

      {grdNapovedKuh.Columns.Items[11].Title.Caption := 'Z-'+AnsiLowerCase(NazivFlambe_prm);
      grdNapovedKuh.Columns.Items[12].Title.Caption := 'K-'+AnsiLowerCase(NazivFlambe_prm);
      grdNapovedKuh.Columns.Items[13].Title.Caption := 'V-'+AnsiLowerCase(NazivFlambe_prm);}
    end;

    dmListe.sqlNapovedKuhSKUPINA.Visible := cbSkupine.Checked;
    dmListe.sqlNapovedKuhPRIHOD.Visible := cbSkupine.Checked;
    dmListe.sqlNapovedKuhODHOD.Visible := cbSkupine.Checked;

    NapolniGrid;


    with cbObratOd do begin
      Items.Assign(SeznamObratov);
      cbObratOd.ItemIndex := PozicijaObrata(TekociObrat);
      OdObrata := TekociObrat;
    end;

    with cbObratDo do begin
      Items.Assign(SeznamObratov);
      cbObratDo.ItemIndex := PozicijaObrata(TekociObrat);
      DoObrata := TekociObrat;
    end;

    cbObratOd.Enabled := VecObratov_prm;
    if not cbObratOd.Enabled then
      cbObratOd.Style := csSimple;

    if VecObratov_prm AND ObdelajOdDoObrat_prm then
      Label9.Caption := PrevedenTekst('Od obrata');
    cbObratDo.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;
    Label20.Visible := VecObratov_prm AND ObdelajOdDoObrat_prm;

    cbKategorija.Visible := VecKategorij_prm;
    Label17.Visible := VecKategorij_prm;
    IzbranaKat := 0;

    if VecKategorij_prm then begin
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    DatumOd := Int(D);

    EditDatumDo.Text := DateToStr(D+10);
    DatumDo := Int(D+10);

    rgTip_Gost.ItemIndex := 0;
    cmbTip_gost.Visible := false;
    Label7.Visible := false;
    sqlTip_gost.Open;

    rgTip_Prog.ItemIndex := 0;
    cmbTip_prog.Visible := false;
    Label18.Visible := false;
    sqlTip_prog.Open;

    Tip_gost := 0;
    Tip_prog := 0;

    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';


    SkupGostov.Text := '';

{    TipProstora := 1;
    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end;   }

    //ActiveControl := EditDatumOd;

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    sqlNapovedKuh.Close;
    sqlTip_gost.Close;
    sqlTip_prog.Close;
  end;
end;

procedure TfrmNapovedKuhinji.PostaviPregled;
var
  TG,TP, OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  begin
    S_Gostov := 0;
    S_Zaj := 0;
    S_Kos := 0;
    S_Vec := 0;
    S_Zaj_D := 0;
    S_Kos_D := 0;
    S_Vec_D := 0;
    S_Zaj_F := 0;
    S_Kos_F := 0;
    S_Vec_F := 0;

    with dmListe do begin
      sqlNapovedKuh.DisableControls;
      sqlNapovedKuh.First;
      while not sqlNapovedKuh.Eof do begin

        S_Gostov := S_Gostov + sqlNapovedKuhOSEB.AsInteger;
        S_Zaj := S_Zaj + sqlNapovedKuhKOLICINA_Z.AsInteger;
        S_Kos := S_Kos + sqlNapovedKuhKOLICINA_K.AsInteger;
        S_Vec := S_Vec + sqlNapovedKuhKOLICINA_V.AsInteger;
        if (Recepcija_prm='UNIOR') OR (Recepcija_prm='DELFIN') then begin
          S_Zaj_D := S_Zaj_D + sqlNapovedKuhKOLICINA_Z_O.AsInteger;
          S_Kos_D := S_Kos_D + sqlNapovedKuhKOLICINA_K_O.AsInteger;
          S_Vec_D := S_Vec_D + sqlNapovedKuhKOLICINA_V_O.AsInteger;
        end
        else begin
          S_Zaj_D := S_Zaj_D + sqlNapovedKuhKOLICINA_Z_D.AsInteger;
          S_Kos_D := S_Kos_D + sqlNapovedKuhKOLICINA_K_D.AsInteger;
          S_Vec_D := S_Vec_D + sqlNapovedKuhKOLICINA_V_D.AsInteger;
          S_Zaj_F := S_Zaj_F + sqlNapovedKuhKOLICINA_Z_F.AsInteger;
          S_Kos_F := S_Kos_F + sqlNapovedKuhKOLICINA_K_F.AsInteger;
          S_Vec_F := S_Vec_F + sqlNapovedKuhKOLICINA_V_F.AsInteger;
        end;

        sqlNapovedKuh.Next;
      end;
      sqlNapovedKuh.First;
      sqlNapovedKuh.EnableControls;

      SkupGostov.Text := IntToStr(S_Gostov);
      SkupZajtrki.Text := IntToStr(S_Zaj);
      SkupKosila.Text := IntToStr(S_Kos);
      SkupVecerje.Text := IntToStr(S_Vec);
      SkupZajtrki_D.Text := IntToStr(S_Zaj_D);
      SkupKosila_D.Text := IntToStr(S_Kos_D);
      SkupVecerje_D.Text := IntToStr(S_Vec_D);
      SkupZajtrki_F.Text := IntToStr(S_Zaj_F);
      SkupKosila_F.Text := IntToStr(S_Kos_F);
      SkupVecerje_F.Text := IntToStr(S_Vec_F);
    end;
  end;

begin
  with dmListe do begin

    TG := 0;
    TP := 0;
    if rgTip_Gost.ItemIndex = 1 then
      TG := Tip_gost;

    if rgTip_Prog.ItemIndex = 1 then
      TP := Tip_prog;


    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 0;
      DoK := 0;
    end;

    sqlNapovedKuh.Close;
    if MsSql then begin
      if cbSkupine.Checked then
        sqlNapovedKuh.SQL.Text := 'select DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
                                  sqlOsnovaMsSql.SQL.Text +
                                  ' group by DATUM,SKUPINA,PRIHOD,ODHOD,DRZAVA_ID,OZNAKA,NAZIV '+
                                  ' order by DATUM,SKUPINA,PRIHOD,DRZAVA_ID'
      else
        sqlNapovedKuh.SQL.Text := 'select DATUM, '' '' SKUPINA, GETDATE() PRIHOD, GETDATE() ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
                                  sqlOsnovaMsSql.SQL.Text +
                                  ' group by DATUM,DRZAVA_ID,OZNAKA,NAZIV '+
                                  ' order by DATUM,DRZAVA_ID';
    end
    else begin
      if cbSkupine.Checked then
        sqlNapovedKuh.SQL.Text := 'select DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
                                  sqlOsnova.SQL.Text +
                                  ' group by DATUM,SKUPINA,PRIHOD,ODHOD,DRZAVA_ID,OZNAKA,NAZIV '+
                                  ' order by DATUM,SKUPINA,PRIHOD,DRZAVA_ID'
      else
        sqlNapovedKuh.SQL.Text := 'select DATUM, '' '' SKUPINA, SysDate PRIHOD, SysDate ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'+
                                  sqlOsnova.SQL.Text +
                                  ' group by DATUM,DRZAVA_ID,OZNAKA,NAZIV '+
                                  ' order by DATUM,DRZAVA_ID';
    end;

    sqlNapovedKuh.ParamByName('OdObrat').AsInteger := OdObrata;
    sqlNapovedKuh.ParamByName('DoObrat').AsInteger := DoObrata;
    sqlNapovedKuh.paramByName('Kat').AsInteger:=IzbranaKat;
    if not MsSql then
      sqlNapovedKuh.ParamByName('OtrokStar').AsInteger := Kuhinj_otrok_prm;
    sqlNapovedKuh.ParamByName('DatR_Od').AsDateTime := DatumOd;
    sqlNapovedKuh.ParamByName('DatR_Do').AsDateTime := DatumDo;
    sqlNapovedKuh.ParamByName('DatDanes').AsDateTime := Date;
    sqlNapovedKuh.ParamByName('TG').AsInteger := TG;
    sqlNapovedKuh.ParamByName('TP').AsInteger := TP;
    sqlNapovedKuh.ParamByName('Od_K').AsInteger := OdK;
    sqlNapovedKuh.ParamByName('Do_K').AsInteger := DoK;
    sqlNapovedKuh.Prepare;
    sqlNapovedKuh.Open;
  end;

  dmListe.sqlNapovedKuhSKUPINA.Visible := cbSkupine.Checked;
  dmListe.sqlNapovedKuhPRIHOD.Visible := cbSkupine.Checked;
  dmListe.sqlNapovedKuhODHOD.Visible := cbSkupine.Checked;

  NapolniGrid;


  DolociSkupneVrednosti;


end;

procedure TfrmNapovedKuhinji.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNapovedKuhinji.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmNapovedKuhinji.grdNapovedKuhEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmNapovedKuhinji.btnTiskajClick(Sender: TObject);
begin
  try
    if QRNapovedKuh = nil then begin
      QRNapovedKuh:=TQRNapovedKuh.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRNapovedKuh');
      Prevedi_formo(16, QRNapovedKuh);
    end;

    TiskajNapovedKuhinji(1);
  finally
    QRNapovedKuh.Free;
    QRNapovedKuh:=Nil;
  end;
end;


{
select INVERTI.DATUM,
	   REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,
           sum(Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Oseb,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'Z',SubStr(REZERV_DOLOCILA.OBROKI,1,1),'0'),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
			     decode(REZERV_DOLOCILA.TIP_OBROK_O,'N','0',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),
			  SubStr(REZERV_DOLOCILA.OBROKI,1,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_Z,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'Z',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'K',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'0'),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_O,'V',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'K',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'0'),
			  SubStr(REZERV_DOLOCILA.OBROKI,2,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_K,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'N','0',SubStr(REZERV_DOLOCILA.OBROKI,3,1)),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
			     decode(REZERV_DOLOCILA.TIP_OBROK_O,'V',SubStr(REZERV_DOLOCILA.OBROKI,3,1),'0'),
			  SubStr(REZERV_DOLOCILA.OBROKI,3,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_V
from REZERV_DOLOCILA,DRZAVA,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=1 and inverti.OBRAT_ID = 2101011 AND
      inverti.datum >= to_date('22.12.2001','dd.mm.yyyy') AND
      inverti.datum <= to_date('31.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      REZERV_DOLOCILA.DATUM_KON >= to_date('22.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DATUM_ZAC <= to_date('31.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DATUM_ZAC >= to_date('22.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.OBRAT_ID = 2101011 AND
	  nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' AND
	  INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON
group by INVERTI.DATUM,REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA
order by INVERTI.DATUM,REZERV_DOLOCILA.DRZAVA_ID

---------

select DATUM,DRZAVA_ID,OZNAKA,
       sum(OSEB) as Oseb,
	   sum(KOLICINA_Z) as KOLICINA_Z,
	   sum(KOLICINA_K) as KOLICINA_K,
	   sum(KOLICINA_V) as KOLICINA_V
from (
select PRIJAVA_OBROKI.DATUM,GOST.DRZAVA_ID,DRZAVA.OZNAKA,
       count(1) as Oseb,
       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,
	   sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,
	   sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V
from PRIJAVA_OBROKI,PRIJAVA,GOST,DRZAVA
where PRIJAVA_OBROKI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND
      PRIJAVA.OBRAT_ID = 1102011 AND
      PRIJAVA.GOST_ID = GOST.GOST_ID AND
	  GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND
      PRIJAVA_OBROKI.OBRAT_ID = 1102011 AND
      PRIJAVA_OBROKI.datum >= to_date('09.12.2001','dd.mm.yyyy') AND
      PRIJAVA_OBROKI.datum <= to_date('31.12.2001','dd.mm.yyyy')
group by PRIJAVA_OBROKI.DATUM,GOST.DRZAVA_ID,DRZAVA.OZNAKA
--order by PRIJAVA_OBROKI.DATUM,GOST.DRZAVA_ID
UNION ALL
select INVERTI.DATUM,
	   REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,
       sum(Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Oseb,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'Z',SubStr(REZERV_DOLOCILA.OBROKI,1,1),'0'),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
			     decode(REZERV_DOLOCILA.TIP_OBROK_O,'N','0',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),
			  SubStr(REZERV_DOLOCILA.OBROKI,1,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_Z,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'Z',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'K',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'0'),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_O,'V',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'K',SubStr(REZERV_DOLOCILA.OBROKI,2,1),'0'),
			  SubStr(REZERV_DOLOCILA.OBROKI,2,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_K,
	   sum(
	   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,
	             decode(REZERV_DOLOCILA.TIP_OBROK_P,'N','0',SubStr(REZERV_DOLOCILA.OBROKI,3,1)),
	          decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,
			     decode(REZERV_DOLOCILA.TIP_OBROK_O,'V',SubStr(REZERV_DOLOCILA.OBROKI,3,1),'0'),
			  SubStr(REZERV_DOLOCILA.OBROKI,3,1)))
	   *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_V
from REZERV_DOLOCILA,DRZAVA,INVERTI
where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=1 and inverti.OBRAT_ID = 1102011 AND
      inverti.datum >= to_date('01.12.2001','dd.mm.yyyy') AND
      inverti.datum <= to_date('31.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND
      REZERV_DOLOCILA.DATUM_KON >= to_date('01.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DATUM_ZAC <= to_date('31.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.DATUM_ZAC >= to_date('01.12.2001','dd.mm.yyyy') AND
      REZERV_DOLOCILA.OBRAT_ID = 1102011 AND
	  nvl(REZERV_DOLOCILA.STATUS,' ') <> 'S' AND
	  INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLOCILA.DATUM_KON
group by INVERTI.DATUM,REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA
--order by INVERTI.DATUM,REZERV_DOLOCILA.DRZAVA_ID
)
group by DATUM,DRZAVA_ID,OZNAKA
order by DATUM,DRZAVA_ID

}
procedure TfrmNapovedKuhinji.rgTip_GostClick(Sender: TObject);
begin
  if rgTip_Gost.ItemIndex = 0 then begin
    cmbTip_gost.Visible := false;
    Label7.Visible := false;
  end
  else begin
    cmbTip_gost.Visible := true;
    Label7.Visible := true;
    //ActiveControl := cmbTip_gost;
  end;
end;

procedure TfrmNapovedKuhinji.rgTip_ProgClick(Sender: TObject);
begin
  if rgTip_Prog.ItemIndex = 0 then begin
    cmbTip_Prog.Visible := false;
    Label18.Visible := false;
  end
  else begin
    cmbTip_Prog.Visible := true;
    Label18.Visible := true;
    //ActiveControl := cmbTip_Prog;
  end;
end;

procedure TfrmNapovedKuhinji.cmbTip_gostChange(Sender: TObject);
begin
  Tip_gost := sqlTip_gostTIP_GOST_ID.AsInteger;
end;

procedure TfrmNapovedKuhinji.cmbTip_progChange(Sender: TObject);
begin
  Tip_prog := sqlTip_progTIP_PROGRAM_ID.AsInteger;
end;

procedure TfrmNapovedKuhinji.edOdKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

procedure TfrmNapovedKuhinji.FormCreate(Sender: TObject);
begin
  sqlTip_gost.SQL.Text := KonvertSQL.Prevedi_SQL(sqlTip_gost.SQL.Text);
  sqlTip_prog.SQL.Text := KonvertSQL.Prevedi_SQL(sqlTip_prog.SQL.Text);
end;

procedure TfrmNapovedKuhinji.edDoKredKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmNapovedKuhinji.cbObratOdChange(Sender: TObject);
begin
  with dmListe do begin
    OdObrata := dmListe.SifraObrataIzPozicije(cbObratOd.ItemIndex);

    if (not ObdelajOdDoObrat_prm) OR (OdObrata > DoObrata) then
      DoObrata := OdObrata;
    cbObratDo.ItemIndex := PozicijaObrata(DoObrata);

    if VecKategorij_prm then begin
      IzbranaKat := 0;
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

  end;
end;

procedure TfrmNapovedKuhinji.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmNapovedKuhinji.cbObratDoChange(Sender: TObject);
begin
  with dmListe do begin
    DoObrata := dmListe.SifraObrataIzPozicije(cbObratDo.ItemIndex);

    if OdObrata > DoObrata then
      OdObrata := DoObrata;
    cbObratOd.ItemIndex := PozicijaObrata(OdObrata);

    if VecKategorij_prm then begin
      IzbranaKat := 0;
      KreirajSeznamKategorij(0, OdObrata,DoObrata);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

  end;
end;

end.
