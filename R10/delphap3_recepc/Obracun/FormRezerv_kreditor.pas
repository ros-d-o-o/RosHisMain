unit FormRezerv_kreditor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmRezerv_kreditor = class(TForm)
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
    sqlRez_kred: TFDQuery;
    Label2: TLabel;
    SkupGostov: TEdit;
    SkupNocitev: TEdit;
    grdRez_kred: TDBGrid;
    dsRez_kred: TDataSource;
    SkupSob: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    sqlRez_kredOBRAT: TStringField;
    sqlRez_kredDATUM_ZAC: TDateTimeField;
    sqlRez_kredDATUM_KON: TDateTimeField;
    sqlRez_kredKOLIKO_DNI: TFloatField;
    sqlRez_kredPARTNER: TStringField;
    sqlRez_kredPOSREDNIK: TStringField;
    sqlRez_kredIME_SKUPINE: TStringField;
    sqlRez_kredNAZIV_TG: TStringField;
    sqlRez_kredNAZIV_TP: TStringField;
    sqlRez_kredOZNAKA: TStringField;
    sqlRez_kredTIP_OBROK_P: TStringField;
    sqlRez_kredENA: TFloatField;
    sqlRez_kredDVA: TFloatField;
    sqlRez_kredVEC: TFloatField;
    sqlRez_kredKOLIKO_SOB: TFloatField;
    sqlRez_kredKOLIKO_OSEB: TFloatField;
    sqlRez_kredKOLIKO_NOCI: TFloatField;
    sqlRez_kredSTATUS: TStringField;
    sqlRez_kredDAT_OPCIJA: TDateTimeField;
    BitBtn1: TBitBtn;
    sqlRez_kredNOSILEC: TStringField;
    Label14: TLabel;
    cbDestinac: TComboBox;
    sqlRez_kred_org: TFDQuery;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    FloatField1: TFloatField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    StringField9: TStringField;
    DateTimeField3: TDateTimeField;
    StringField10: TStringField;
    sqlRK_MsSql: TFDQuery;
    StringField11: TStringField;
    DateTimeField4: TDateTimeField;
    DateTimeField5: TDateTimeField;
    FloatField8: TFloatField;
    StringField12: TStringField;
    StringField13: TStringField;
    StringField14: TStringField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    FloatField9: TFloatField;
    FloatField10: TFloatField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    FloatField13: TFloatField;
    FloatField14: TFloatField;
    StringField19: TStringField;
    DateTimeField6: TDateTimeField;
    StringField20: TStringField;
    sqlRez_kredREZERVACIJA_ID: TFloatField;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdRez_kredEnter(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
  private
    { Private declarations }
    IzbranaDestinac : Integer;
    SeznamDestinac : TStringList;

    OdKreditor,DoKreditor : LongInt;
    S_Sob,S_Gostov,S_Nocitev : LongInt;

    procedure PostaviPregled;
    procedure KreirajSeznamDestinac;
  public
    { Public declarations }
    procedure ObdelajRezervacijeKreditorjev;
  end;

var
  frmRezerv_kreditor: TfrmRezerv_kreditor;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, Global_params, UnitKonvertSQL, 
  FormQR_Rezerv_kreditor, StrFunc, UnitPrevod, AsciiStandard, OdjavaGlob, 
  RecpGlob, AppGlob, FormStylesRcp;

{$R *.DFM}

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmRezerv_kreditor.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmRezerv_kreditor.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmRezerv_kreditor.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmRezerv_kreditor.KreirajSeznamDestinac;
var
  Stavek : string;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  Stavek := 'select DESTINACIJA_ID, NAZIV from DESTINACIJE ';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' where DESTINACIJA_ID in ('+NaborDestinacija_prm+')';
  Stavek := Stavek + ' order by DESTINACIJA_ID';
  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TfrmRezerv_kreditor.ObdelajRezervacijeKreditorjev;
var
  D : TDateTime;
begin
  with dmObracun do begin
    {EditObrat.Text := NazivObrata(TekociObrat);}
    IzbranaDestinac := 0;
    if RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm<>0) then
      IzbranaDestinac := Destinacija_prm;

    cbDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
    Label14.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
    if cbDestinac.Visible then begin
      KreirajSeznamDestinac;
      with cbDestinac do begin
        Items.Assign(SeznamDestinac);
        ItemIndex := 0;
      end;
    end;


    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    SkupSob.Text := '';
    SkupGostov.Text := '';
    SkupNocitev.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlRez_kred.Close;
  end;
end;

procedure TfrmRezerv_kreditor.PostaviPregled;
var
  OdK,DoK,TG_S : LongInt;
  Stavek : string;

  procedure DolociSkupneVrednosti;
  begin
    S_Sob := 0;
    S_Gostov := 0;
    S_Nocitev := 0;

    sqlRez_kred.DisableControls;
    sqlRez_kred.First;
    while not sqlRez_kred.Eof do begin

      S_Sob     := S_Sob + sqlRez_kredKOLIKO_SOB.AsInteger;
      S_Gostov  := S_Gostov + sqlRez_kredKOLIKO_OSEB.AsInteger;
      S_Nocitev := S_Nocitev + sqlRez_kredKOLIKO_NOCI.AsInteger;

      sqlRez_kred.Next;
    end;
    sqlRez_kred.First;
    sqlRez_kred.EnableControls;

    SkupSob.Text := IntToStr(S_Sob);
    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);
  end;

begin
  with dmObracun do begin

    if Pos(',', TG_Skupina_prm) > 0 then
      TG_S := StrToInt(copy(TG_Skupina_prm,1,Pos(',', TG_Skupina_prm)-1))
    else
      TG_S := StrToInt(TG_Skupina_prm);

    sqlRez_kred.Close;
    if MsSql then
      Stavek := sqlRK_MsSql.SQL.Text
    else
      Stavek := sqlRez_kred.SQL.Text;
    sqlRez_kred.SQL.Text := Replace(Stavek,' individualni',PrevedenTekst(' individualni'),false);

    sqlRez_kred.ParamByName('Destinac').AsInteger := IzbranaDestinac;
    sqlRez_kred.ParamByName('DOd').AsDateTime := DatumOd;
    sqlRez_kred.ParamByName('DDo').AsDateTime := DatumDo;
    sqlRez_kred.ParamByName('TG_Skup').AsInteger := TG_S;


(*    sqlRez_kred.SQL.Clear;
    if rgOblika.ItemIndex = 0 then begin
      sqlRez_kred.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV,TIP_PROSTOR.NAZIV,REZERV_DOLOCILA.STATUS,'+
                 'decode(STORITEV.NAZIV,null,'+#39+'ni storitve'+#39+',STORITEV.NAZIV) as Storitev,'+
                 'COUNT(1) as Rezervacija,'+
                 'substr(PARTNER.NAZIV,1,40) as Oseba,'+
                 'SUM(REZERV_DOLOCILA.KOLIKO_SOB) as Koliko_sob,'+
                 'SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as Koliko_oseb,'+
                 'SUM(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi_oseb,'+
                 'SUM((to_number(REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)*REZERV_DOLOCILA.KOLIKO_OSEB)) as Nocitev,'+
                 'SYSDATE as DATUM_ZAC,SYSDATE as DATUM_KON '+
          'from TIP_PROSTOR,PARTNER,REZERV_DOLOCILA,REZERV_STORITVE,STORITEV '+
          'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
                'REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) and '+
                'REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) and '+
                'REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                'REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                'REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND '+
                'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
                'REZERV_DOLOCILA.PARTNER_ID >= ' +IntToStr(OdK)+ ' and ' +
                'REZERV_DOLOCILA.PARTNER_ID <= ' +IntToStr(DoK)+ ' and ' +
                'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') and ' +
                'REZERV_DOLOCILA.DATUM_KON > To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') ' +
          'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV,TIP_PROSTOR.NAZIV,REZERV_DOLOCILA.STATUS,'+
                   'decode(STORITEV.NAZIV,null,'+#39+'ni storitve'+#39+',STORITEV.NAZIV) '+
          'order by REZERV_DOLOCILA.PARTNER_ID,TIP_PROSTOR.NAZIV,Storitev'));
    end
    else begin
      sqlRez_kred.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV,REZERV_DOLOCILA.STATUS,'+
                 'REZERV_DOLOCILA.REZERVACIJA_ID as Rezervacija,TIP_PROSTOR.NAZIV,'+
                 'substr(REZERV_DOLOCILA.NAZIV_OSEBA,1,40) as Oseba,'+
                 'decode(STORITEV.NAZIV,null,'+#39+'ni storitve'+#39+',STORITEV.NAZIV) as Storitev,'+
                 'REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB,'+
                 '(to_number(REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)*REZERV_DOLOCILA.KOLIKO_OSEB) as Nocitev,'+
                 'REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON '+
          'from TIP_PROSTOR,PARTNER,REZERV_DOLOCILA,REZERV_STORITVE,STORITEV '+
          'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID and '+
                'REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID(+) and '+
                'REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(+) and '+
                'REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) and '+
                'REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and '+
                'REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND '+
                'REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
                'REZERV_DOLOCILA.PARTNER_ID >= ' +IntToStr(OdK)+ ' and ' +
                'REZERV_DOLOCILA.PARTNER_ID <= ' +IntToStr(DoK)+ ' and ' +
                'REZERV_DOLOCILA.DATUM_ZAC <= To_Date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') and ' +
                'REZERV_DOLOCILA.DATUM_KON > To_Date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') ' +
          'order by REZERV_DOLOCILA.PARTNER_ID,'+
                'REZERV_DOLOCILA.DATUM_ZAC'));
    end;     *)

    sqlRez_kred.Prepare;
    sqlRez_kred.Open;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmRezerv_kreditor.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmRezerv_kreditor.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmRezerv_kreditor.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Rezerv_kreditor = nil then begin
      QR_Rezerv_kreditor:=TQR_Rezerv_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Rezerv_kreditor');
      Prevedi_formo(19, QR_Rezerv_kreditor);
    end;

    TiskajRezervacijeKreditorjev;
  finally
    QR_Rezerv_kreditor.Free;
    QR_Rezerv_kreditor:=Nil;
  end;
end;

procedure TfrmRezerv_kreditor.grdRez_kredEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmRezerv_kreditor.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'PRIHODI_SKUPINE', ImeDat) then begin
        SaveToAscii(sqlRez_kred,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlRez_kred,PotGosti_prm+'PRIHODI_SKUPINE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmRezerv_kreditor.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
end;

end.
