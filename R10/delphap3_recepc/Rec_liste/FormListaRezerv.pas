unit FormListaRezerv;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmListaRezerv = class(TForm)
    StatusBar1: TStatusBar;
    grdRezervac: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label5: TLabel;
    rgOblika: TRadioGroup;
    btnTiskajBC: TBitBtn;
    Label6: TLabel;
    rgPrikaz: TRadioGroup;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    SkupRezerv: TEdit;
    SkupOsebe: TEdit;
    SkupSobe: TEdit;
    Label8: TLabel;
    SkupNocitev: TEdit;
    Label9: TLabel;
    SkupPromet: TEdit;
    btnTiskajOP: TBitBtn;
    Label11: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label12: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    SkupOtrok: TEdit;
    Label16: TLabel;
    cbKategorija: TComboBox;
    BitBtn1: TBitBtn;
    SpeedButton5: TSpeedButton;
    cbObrat: TComboBox;
    Panel1: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    Label17: TLabel;
    rgPrevoz: TRadioGroup;
    sql_osn: TFDQuery;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgOblikaExit(Sender: TObject);
    procedure btnTiskajBCClick(Sender: TObject);
    procedure btnTiskajOPClick(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdRezervacEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbKategorijaChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure grdRezervacDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbObratChange(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
  private
    { Private declarations }
    OdKreditor,DoKreditor : LongInt;

    procedure KontrolaNonShow;
  public
    { Public declarations }
    IzbraniObrat,IzbranaKat : Integer;
    procedure ObdelajListoRezervacij;
  end;

var
  frmListaRezerv: TfrmListaRezerv;

implementation

uses DataListe, OdjavaGlob, FormQR_ListaRezerv, Global_params, UnitKonvertSQL,
  UnitListeREC, AppGlob, UnitPrevod, AsciiStandard, FormOpombeCrmGost, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmListaRezerv.ObdelajListoRezervacij;
begin
  with dmListe do begin
    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;


    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;


    cbKategorija.Visible := VecKategorij_prm;
    Label16.Visible := VecKategorij_prm;
    IzbranaKat := 0;

    if VecKategorij_prm then begin
      KreirajSeznamKategorij(0, IzbraniObrat,IzbraniObrat);
      with cbKategorija do begin
        Items.Assign(SeznamKategorij);
        cbKategorija.ItemIndex := 0;
      end;
    end;

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
//    cbVsiVezaniObratiClick(Self);


    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    //ActiveControl := EditDatumOd;
    if IzbraniObrat=2 then
      rgOblika.ItemIndex := 4
    else if Recepcija_prm='DELFIN' then
      rgOblika.ItemIndex := 1
    else
      rgOblika.ItemIndex := 0;
    rgPrikaz.ItemIndex := 0;

    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

    SpeedButton5.Visible := SAVA_Tocka_prm;

    Aktiv_vsi := rgPrikaz.ItemIndex;

    Label17.Visible := ShowRelacija_prm;
    rgPrevoz.Visible := ShowRelacija_prm;

    if VezaniObrati_prm then
      cbVsiVezaniObratiClick(self)
    else
      PostaviPregled(Self);
    {tblRezerv_doloc.Refresh;}

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    {tblRezerv_doloc.CancelRange;}
  end;
end;

procedure TfrmListaRezerv.PostaviPregled(Sender: TObject);
var
  OdK,DoK : LongInt;
  Stavek : string;
  I,S,O,K,G,B,H : integer;

  procedure DolociSkupaj;
  var
    SkupajRezerv,SkupajSobe,SkupajOsebe,SkupajOtrok,SkupajNocitev : LongInt;
    SkupajPromet : Double;
  begin
    with dmListe do begin
      sqlRezerv_doloc.DisableControls;

      SkupajRezerv := 0;
      SkupajSobe := 0;
      SkupajOsebe := 0;
      SkupajOtrok := 0;
      SkupajNocitev := 0;
      SkupajPromet := 0;

      sqlRezerv_doloc.First;
      while not sqlRezerv_doloc.Eof do begin

        if (sqlRezerv_dolocSTATUS.value <> 'S') {AND (sqlRezerv_dolocSTATUS_R.value <> 'U')} then begin
          Inc(SkupajRezerv);

          if rgPrikaz.ItemIndex = 0 then begin
            SkupajSobe := SkupajSobe + sqlRezerv_doloc['Aktivnih_sob'];
            SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['Aktivnih_oseb'];
            SkupajOtrok := SkupajOtrok + sqlRezerv_dolocAktivnih_otrok.AsInteger;
            SkupajNocitev := SkupajNocitev +
                             ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                               * sqlRezerv_doloc['Aktivnih_oseb'])
          end
          else begin
            SkupajSobe := SkupajSobe + sqlRezerv_doloc['KOLIKO_SOB'];
            SkupajOsebe := SkupajOsebe + sqlRezerv_doloc['KOLIKO_OSEB'];
            SkupajOtrok := SkupajOtrok + sqlRezerv_dolocKOLIKO_OTROK.AsInteger;
            SkupajNocitev := SkupajNocitev +
                             ( (Trunc(sqlRezerv_doloc['DATUM_KON'])-Trunc(sqlRezerv_doloc['DATUM_ZAC']))
                               * sqlRezerv_doloc['KOLIKO_OSEB']);  {!!!!}
          end;
          SkupajPromet := SkupajPromet + sqlRezerv_dolocPromet.AsFloat;
        end;

        sqlRezerv_doloc.Next;
      end;

      SkupRezerv.Text := IntToStr(SkupajRezerv);
      SkupSobe.Text := IntToStr(SkupajSobe);
      SkupOsebe.Text := IntToStr(SkupajOsebe);
      SkupOtrok.Text := IntToStr(SkupajOtrok);
      SkupNocitev.Text := IntToStr(SkupajNocitev);
      SkupPromet.Text := Trim(FormatFloat('###,###,##0.00',SkupajPromet));

      sqlRezerv_doloc.First;
      sqlRezerv_doloc.EnableControls;
    end;
  end;

begin
  with dmListe do begin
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
      DoK := 2147483647;
    end;

    KontrolaNonShow;


    sqlRezerv_doloc.Close;
    sqlRezerv_doloc.SQL.Clear;

    Stavek :=  sql_osn.SQL.text;


//    if MsSQL then
//      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID, ' +
//                       'REZERV_DOLOCILA.NAZIV_OSEBA,'+
//                       'STR_MESTO.NAZIV as Obrat, '+
//                       'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,DRZAVA.OZNAKA, ' +
//                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
//                       'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as NAZIV_TG, '+
//                       'REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as NAZIV_PK, '+
//                       'REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as NAZAV_TP, '+
//                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
//                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,'+
//                       'IsNull(REZERV_DOLOCILA.KOLIKO_OTROK,0) + IsNull(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + IsNull(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '+
//                       'REZERV_DOLOCILA.KORISTI_OSEB, ' +
//                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS, ' +
//                       'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.OPOMBA2,REZERVACIJA.OPOMBA as OPOMBA_R, REZERVACIJA.RELACIJA, REZERVACIJA.PREVOZ, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA, '+
//                       'REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.STATUS_GOSTA, coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID) NAR_PARTNER_ID, '+
//                       'REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.OBRAT_ID, ' +
//                       'REZERV_DOLOCILA.PROMO_KODA, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, '+
//                       'REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z, REZERV_DOLOCILA.OPOMBA_Z2 '+
//                'from REZERV_DOLOCILA '+
//                    ' inner join REZERVACIJA on REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
//                    ' inner join STR_MESTO on REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID '+
//                    ' inner join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID '+
//                    ' inner join TIP_PROGRAM on REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID '+
//                    ' LEFT OUTER JOIN TIP_PRODKANAL ON REZERV_DOLOCILA.TIP_PK_ID=TIP_PRODKANAL.TIP_PK_ID '+
//                    ' LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.DRZAVA_ID=DRZAVA.DRZAVA_ID '+
//                    ' LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID '+
//                    ' LEFT OUTER JOIN TIP_PROSTOR ON REZERV_DOLOCILA.TIP_PROSTORA=TIP_PROSTOR.TIP_PROSTOR_ID '+
//                                               ' AND TIP_PROSTOR.VRSTA_PROSTORA = 0 '+
//                'where REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
//                      'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
////                      'REZERV_DOLOCILA.OBRAT_ID = :Obrat '
//                      'REZERV_DOLOCILA.OBRAT_ID :VezaniObrazi_replace '
//    else
//      Stavek := 'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID,REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.NAZIV_OSEBA,'+
//                       'STR_MESTO.NAZIV as Obrat, '+
//                       'decode(REZERV_DOLOCILA.URA_PRIHODA, '+
//                              'null,REZERV_DOLOCILA.DATUM_ZAC,'+
//        	                   'to_date((to_char(REZERV_DOLOCILA.DATUM_ZAC,''dd.mm.yyyy'')||'' ''||to_char(REZERV_DOLOCILA.URA_PRIHODA,''hh24:mi'')),''dd.mm.yyyy hh24:mi'')'+
//                              ') as DATUM_ZAC,'+
//                       'REZERV_DOLOCILA.DATUM_KON,DRZAVA.OZNAKA, ' +
//                       'REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA, ' +
//                       'REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as NAZIV_TG, '+
//                       'REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as NAZIV_PK, '+
//                       'REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as NAZAV_TP, '+
//                       'PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTipProstor, ' +
//                       'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,'+
//                       'nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) as KOLIKO_OTROK,'+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PROC as POPUST_PROC_1, '+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_PROC_1 as POPUST_PROC_2, '+
//                       'REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_PROC_2 as POPUST_PROC_3 , '+
//                       'REZERV_DOLOCILA.KORISTI_OSEB, ' +
//                       'REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,REZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS, ' +
//                       'REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.OPOMBA2,REZERVACIJA.OPOMBA as OPOMBA_R, REZERVACIJA.RELACIJA, REZERVACIJA.PREVOZ, REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA, '+
//                       'REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.STATUS_GOSTA, coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID) NAR_PARTNER_ID, '+
//                       'REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.OBRAT_ID, ' +
//                       'REZERV_DOLOCILA.PROMO_KODA, REZERVACIJA.NAS_ULICA, REZERVACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, REZERVACIJA.TEL, REZERVACIJA.TEL_GSM, '+
//                       'REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z, REZERV_DOLOCILA.OPOMBA_Z2 '+
//                'from REZERV_DOLOCILA,REZERVACIJA,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,DRZAVA,PARTNER,TIP_PROSTOR,STR_MESTO ' +
//                'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND '+
//                      'REZERVACIJA.STATUS not in (''W'',''X'',''L'',''Y'') AND '+
//                      'REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND '+
//                      'REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND '+
//                      'REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) AND '+
//                      'REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND '+
//                      'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND ' +
//                      'REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND ' +
//                      'TIP_PROSTOR.VRSTA_PROSTORA = 0 AND ' +
//                      'REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(+) AND ' +
//                      'REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND ' +
//                      'REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND ' +
//                      'REZERV_DOLOCILA.OBRAT_ID :VezaniObrazi_replace ';

//    if VezaniObrati_prm AND cbVsiVezaniObrati.Checked then
//      Stavek := Stavek + 'REZERV_DOLOCILA.OBRAT_ID in ( select OBRAT_ID from ( '+
//                                                        'select :Obrat OBRAT_ID from dual '+
//                                                        'union '+
//                                                        'select OV.OBRAT_ID OBRAT_ID '+
//                                                        'from OBRAT_VEZANI OV, OBRAT_VEZANI O '+
//                                                        'where O.ID = OV.ID '+
//                                                        '  and O.OBRAT_ID = :Obrat '+
//                                                        ')) '
//    else
//      Stavek := Stavek + 'REZERV_DOLOCILA.OBRAT_ID = :Obrat ';


    if IzbranaKat <> 0 then
      Stavek := Stavek + ' AND TIP_PROSTOR.KATEGORIJA_ID='+IntToStr(IzbranaKat);


    if rgPrikaz.ItemIndex = 0 then begin
      Stavek := Stavek + ' AND NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'S'+#39+
                         ' AND REZERV_DOLOCILA.KOLIKO_OSEB > REZERV_DOLOCILA.KORISTI_OSEB ';

      {if Recepcija_prm='OLIMJE' then
        Stavek := Stavek + ' AND NVL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') <> '+#39+'V'+#39;}
    end;

    if (OdK<>0) then
      Stavek := Stavek + ' AND REZERV_DOLOCILA.PARTNER_ID between ' + IntToStr(OdK) + ' and ' + IntToStr(DoK);

    if ShowRelacija_prm and (rgPrevoz.ItemIndex = 1) then
      Stavek := Stavek + ' AND coalesce(REZERVACIJA.PREVOZ,0) = 1 ';

    if rgOblika.ItemIndex = 1 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_ID'
    else if rgOblika.ItemIndex = 2 then
      Stavek := Stavek + ' order by PARTNER.NAZIV,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 3 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.URA_PRIHODA,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 4 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 5 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID,'+
                                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 6 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_PROGRAM_ID,REZERV_DOLOCILA.TIP_GOST_ID,'+
                                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 7 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.TIP_PK_ID,REZERV_DOLOCILA.TIP_GOST_ID,REZERV_DOLOCILA.TIP_PROGRAM_ID,'+
                                   'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 8 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.STATUS_GOSTA DESC, REZERV_DOLOCILA.NAZIV_OSEBA'
    else if rgOblika.ItemIndex = 9 then
      Stavek := Stavek + ' order by REZERV_DOLOCILA.DRZAVA_ID,REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.NAZIV_OSEBA'
    else
      Stavek := Stavek + ' order by REZERV_DOLOCILA.NAZIV_OSEBA';

    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

    sqlRezerv_doloc.SQL.Add(KonvertSQL.Prevedi_SQL(Stavek));
    sqlRezerv_doloc.paramByName('Obrat').AsInteger := IzbraniObrat;
    sqlRezerv_doloc.paramByName('OdDatuma').AsDateTime := DatumOd;
    sqlRezerv_doloc.paramByName('DoDatuma').AsDateTime := DatumDo;
    sqlRezerv_doloc.Open;

    DolociSkupaj;



    S:=12;  O:=13;  K:=14; G:=5; B:=7; H:=10;
    for I:=0 to grdRezervac.Columns.Count-1 do begin
      if grdRezervac.Columns.Items[I].Title.Caption = PrevedenTekst('Št. sob') then
        S := I;
//      if grdRezervac.Columns.Items[I].Title.Caption = PrevedenTekst('Št. oseb') then
//        O := I;
      if grdRezervac.Columns.Items[I].FieldName = 'SteviloOseb' then
        O := I;
      if grdRezervac.Columns.Items[I].FieldName = 'KORISTI_OSEB' then
        K := I;
      if grdRezervac.Columns.Items[I].FieldName = 'OpisStatG' then
        G := I;
      if grdRezervac.Columns.Items[I].FieldName = 'StBivanj' then
        B := I;
      if grdRezervac.Columns.Items[I].FieldName = 'OBRAT' then
        H := I;
    end;

    if (RezOtrok_prm OR RezOtrokPopust_prm) then
      grdRezervac.Columns.Items[O].Title.Caption := PrevedenTekst('Oseb(otrok)')
    else
      grdRezervac.Columns.Items[O].Title.Caption := PrevedenTekst('Št. oseb');

    if rgPrikaz.ItemIndex = 0 then begin
      grdRezervac.Columns.Items[S].FieldName := 'Aktivnih_sob';
//      grdRezervac.Columns.Items[O].FieldName := 'Aktivnih_oseb';
      grdRezervac.Columns.Items[K].Visible := false;
    end
    else begin
      grdRezervac.Columns.Items[S].FieldName := 'KOLIKO_SOB';
//      grdRezervac.Columns.Items[O].FieldName := 'KOLIKO_OSEB';
      grdRezervac.Columns.Items[K].Visible := true;
    end;

    if (Recepcija_prm <> 'PALACE') AND (not SAVA_Tocka_prm) AND (not RezStatusGosta_prm) then
      grdRezervac.Columns.Items[G].Visible := false;

    grdRezervac.Columns.Items[B].Visible := Recepcija_prm = 'CATEZ';

    grdRezervac.Columns.Items[H].Visible := VezaniObrati_prm and cbVsiVezaniObrati.Checked;

{    if Recepcija_prm = 'HIT' then begin

    end;  }
  end;
end;

procedure TfrmListaRezerv.KontrolaNonShow;
begin
  with dmListe do begin
    if (DatumOd < Date) AND (DatumDo < Date) AND (rgPrikaz.ItemIndex = 0) then
      Panel1.Caption := 'NON SHOW'
    else begin
      if Prevedi_prm then
        Panel1.Caption := PrevedenTekst('LISTA DOLAZAKA - rezervacije')
      else
        Panel1.Caption := PrevedenTekst('LISTA PRIHODOV - rezervacije');
    end;
  end;
end;

procedure TfrmListaRezerv.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));

    if (DatumOd >= Date) AND (DatumDo >= Date) then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;
    Aktiv_vsi := rgPrikaz.ItemIndex;

//    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));

    if (DatumOd >= Date) AND (DatumDo >= Date) then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;
    Aktiv_vsi := rgPrikaz.ItemIndex;

//    PostaviPregled(Self);
  end;
end;

procedure TfrmListaRezerv.btnTiskajClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(1);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

procedure TfrmListaRezerv.rgOblikaExit(Sender: TObject);
begin
  dmListe.Aktiv_vsi := rgPrikaz.ItemIndex;
//  PostaviPregled(Self);
end;

procedure TfrmListaRezerv.btnTiskajBCClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(2);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

procedure TfrmListaRezerv.btnTiskajOPClick(Sender: TObject);
begin
  try
    if QRListRezerv = nil then begin
      QRListRezerv:=TQRListRezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListRezerv');
      Prevedi_formo(16, QRListRezerv);
    end;

    TiskajListoRezervacij(3);
  finally
    QRListRezerv.Free;
    QRListRezerv:=Nil;
  end;
end;

procedure TfrmListaRezerv.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfrmListaRezerv.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfrmListaRezerv.grdRezervacEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmListaRezerv.FormCreate(Sender: TObject);
var
  I : integer;
begin
  with dmListe do begin
    if Auto_Agenc_prm AND (Recepcija_prm<>'HIT') {OR (Recepcija_prm='BLED_GHT')} then begin
      for I:=20 downto 7 do begin
        grdRezervac.Columns.Items[I].FieldName := grdRezervac.Columns.Items[I-1].FieldName;
        grdRezervac.Columns.Items[I].Title.Caption := grdRezervac.Columns.Items[I-1].Title.Caption;
        grdRezervac.Columns.Items[I].Width := grdRezervac.Columns.Items[I-1].Width;
      end;

      grdRezervac.Columns.Items[7].FieldName := 'Placnik';
      grdRezervac.Columns.Items[7].Title.Caption := PrevedenTekst('Plaènik');
      grdRezervac.Columns.Items[7].Width := 124;
    end;



    if Recepcija_prm='HIT' then begin
      grdRezervac.Columns.Items[4].Width := 272;


      grdRezervac.Columns.Items[5].FieldName := grdRezervac.Columns.Items[7].FieldName;
      grdRezervac.Columns.Items[5].Title.Caption := grdRezervac.Columns.Items[7].Title.Caption;
      grdRezervac.Columns.Items[5].Width := grdRezervac.Columns.Items[7].Width;

      grdRezervac.Columns.Items[6].FieldName := grdRezervac.Columns.Items[11].FieldName;
      grdRezervac.Columns.Items[6].Title.Caption := grdRezervac.Columns.Items[11].Title.Caption;
      grdRezervac.Columns.Items[6].Width := grdRezervac.Columns.Items[11].Width;

      grdRezervac.Columns.Items[7].FieldName := grdRezervac.Columns.Items[12].FieldName;
      grdRezervac.Columns.Items[7].Title.Caption := grdRezervac.Columns.Items[12].Title.Caption;
      grdRezervac.Columns.Items[7].Width := grdRezervac.Columns.Items[12].Width;

      grdRezervac.Columns.Items[12].FieldName := grdRezervac.Columns.Items[8].FieldName;
      grdRezervac.Columns.Items[12].Title.Caption := grdRezervac.Columns.Items[8].Title.Caption;
      grdRezervac.Columns.Items[12].Width := grdRezervac.Columns.Items[8].Width;

      grdRezervac.Columns.Items[8].FieldName := grdRezervac.Columns.Items[13].FieldName;
      grdRezervac.Columns.Items[8].Title.Caption := grdRezervac.Columns.Items[13].Title.Caption;
      grdRezervac.Columns.Items[8].Width := grdRezervac.Columns.Items[13].Width;

      grdRezervac.Columns.Items[13].FieldName := grdRezervac.Columns.Items[9].FieldName;
      grdRezervac.Columns.Items[13].Title.Caption := grdRezervac.Columns.Items[9].Title.Caption;
      grdRezervac.Columns.Items[13].Width := grdRezervac.Columns.Items[9].Width;

      grdRezervac.Columns.Items[9].FieldName := grdRezervac.Columns.Items[14].FieldName;
      grdRezervac.Columns.Items[9].Title.Caption := grdRezervac.Columns.Items[14].Title.Caption;
      grdRezervac.Columns.Items[9].Width := grdRezervac.Columns.Items[14].Width;

      grdRezervac.Columns.Items[14].FieldName := grdRezervac.Columns.Items[10].FieldName;
      grdRezervac.Columns.Items[14].Title.Caption := grdRezervac.Columns.Items[10].Title.Caption;
      grdRezervac.Columns.Items[14].Width := grdRezervac.Columns.Items[10].Width;

      grdRezervac.Columns.Items[10].FieldName := grdRezervac.Columns.Items[15].FieldName;
      grdRezervac.Columns.Items[10].Title.Caption := grdRezervac.Columns.Items[15].Title.Caption;
      grdRezervac.Columns.Items[10].Width := grdRezervac.Columns.Items[15].Width;

      grdRezervac.Columns.Items[11].FieldName := grdRezervac.Columns.Items[13].FieldName;
      grdRezervac.Columns.Items[11].Title.Caption := grdRezervac.Columns.Items[13].Title.Caption;
      grdRezervac.Columns.Items[11].Width := grdRezervac.Columns.Items[13].Width;

      grdRezervac.Columns.Items[15].FieldName := grdRezervac.Columns.Items[12].FieldName;
      grdRezervac.Columns.Items[15].Title.Caption := grdRezervac.Columns.Items[12].Title.Caption;
      grdRezervac.Columns.Items[15].Width := grdRezervac.Columns.Items[12].Width;

      grdRezervac.Columns.Items[12].FieldName := grdRezervac.Columns.Items[14].FieldName;
      grdRezervac.Columns.Items[12].Title.Caption := grdRezervac.Columns.Items[14].Title.Caption;
      grdRezervac.Columns.Items[12].Width := grdRezervac.Columns.Items[14].Width;

      grdRezervac.Columns.Items[13].FieldName := grdRezervac.Columns.Items[26].FieldName;
      grdRezervac.Columns.Items[13].Title.Caption := grdRezervac.Columns.Items[26].Title.Caption;
      grdRezervac.Columns.Items[13].Width := grdRezervac.Columns.Items[26].Width;

      grdRezervac.Columns.Items[26].Free;
      grdRezervac.Columns.Items[14].Free;

    end;
  end;
end;

procedure TfrmListaRezerv.cbKategorijaChange(Sender: TObject);
begin
  with dmListe do
    IzbranaKat := dmListe.SifraKategorijeIzPozicije(cbKategorija.ItemIndex);
end;

procedure TfrmListaRezerv.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'LISTA_PRIHODOV', ImeDat) then begin
        SaveToAscii(dmListe.sqlRezerv_doloc,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmListe.sqlRezerv_doloc,PotGosti_prm+'LISTA_PRIHODOV.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmListaRezerv.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (dmListe.sqlRezerv_dolocJeCRM.AsInteger=1) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(dmListe.sqlRezerv_dolocGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmListaRezerv.grdRezervacDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (SAVA_Tocka_prm OR (Recepcija_prm = 'LARIX')) AND (dmListe.sqlRezerv_dolocJeCRM.AsInteger=1) then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

  if Pos('VIP',UpperCase(dmListe.sqlRezerv_dolocOpisStatG.AsString)) <> 0 then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold,fsItalic];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;



  if (Recepcija_prm='HIT') and (dmListe.sqlRezerv_dolocOSEBA_ID.AsInteger = 9998) and
     (dmListe.sqlRezerv_dolocOPOMBA.AsString<>'') and (dmListe.sqlRezerv_dolocAKONTACIJA.AsInteger<>1) then
    with Sender as TDBGrid do begin
   //   Canvas.Brush.Color:= clRed;
      if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
        Canvas.Font.Color:= clGreen;
  //    Canvas.Font.Color:= clBlue;
      Canvas.Font.Style := [fsBold];
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;

 { if (dmListe.DatumOd >= Date-1) AND (dmListe.DatumDo <= Date+1) AND
     (dmListe.sqlRezerv_doloc['StatusSoba'] <> null) AND (dmListe.sqlRezerv_dolocStatusSoba.AsInteger > -1) AND
     (Column.FieldName='FizicnaSoba') then begin
    with Sender as TDBGrid do begin
      case dmListe.sqlRezerv_dolocStatusSoba.AsInteger of
        0 : Canvas.Brush.Color:= clLime;
        1 : Canvas.Brush.Color:= clRed;
        2 : Canvas.Brush.Color:= clYellow;
        3 : Canvas.Brush.Color:= clGray;
      end;
      DefaultDrawColumnCell(Rect,DataCol,Column,State);
    end;
  end;  }

end;

procedure TfrmListaRezerv.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do begin
      IzbraniObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);

      if VecKategorij_prm then begin
        IzbranaKat := 0;
        KreirajSeznamKategorij(0, IzbraniObrat,IzbraniObrat);
        with cbKategorija do begin
          Items.Assign(SeznamKategorij);
          cbKategorija.ItemIndex := 0;
        end;
      end;

    end;

    cbVsiVezaniObratiClick(Self);
//    PostaviPregled(Self);
  except
  end;
end;

procedure TfrmListaRezerv.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(IzbraniObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

end.
