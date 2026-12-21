unit FormAnaliza_kreditor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAnaliza_kreditor = class(TForm)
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
    sqlPrij_Rez: TFDQuery;
    edOdKred: TEdit;
    Label3: TLabel;
    NazivOdKred: TEdit;
    Label6: TLabel;
    Label2: TLabel;
    SkupStorno: TEdit;
    SkupNoShow: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    grdPrij_Rez: TwwDBGrid;
    dsPrij_Rez: TwwDataSource;
    SkupGosti: TEdit;
    SkupRezerv: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    sqlPrij_RezGOSTOV: TFloatField;
    sqlPrij_RezNOCITEV: TFloatField;
    sqlPrij_RezREZ_SOB: TFloatField;
    sqlPrij_RezREZ_OSEB: TFloatField;
    sqlPrij_RezK_OSEB: TFloatField;
    sqlPrij_RezREZ_NOCI: TFloatField;
    sqlPrij_RezK_NOCI: TFloatField;
    sqlPrij_RezREZERV: TFloatField;
    sqlPrij_RezSKUPINA: TFloatField;
    sqlPrij_RezSKUP_ID: TFloatField;
    sqlPrij_RezNAZIV: TStringField;
    sqlPrij_RezSTATUS: TStringField;
    sqlPrij_RezOpis: TStringField;
    sqlPrij_RezOpisStatus: TStringField;
    sqlPrij_RezNo_show_g: TFloatField;
    sqlPrij_RezNo_show_n: TFloatField;
    Label15: TLabel;
    SkupGostiN: TEdit;
    SkupRezervN: TEdit;
    SkupStornoN: TEdit;
    SkupNoShowN: TEdit;
    sqlPrij_RezSOBE: TFloatField;
    sqlPrij_RezNo_show_s: TFloatField;
    SkupGostiS: TEdit;
    SkupRezervS: TEdit;
    SkupStornoS: TEdit;
    SkupNoShowS: TEdit;
    Label16: TLabel;
    //sgrdProm_kred: TStringGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    Label7: TLabel;
    SkupPromet: TMaskEdit;
    SkupPopust: TMaskEdit;
    SkupGostov: TEdit;
    SkupNocitev: TEdit;
    SkupProcPop: TMaskEdit;
    SkupPovpProm: TMaskEdit;
    Panel3: TPanel;
    sqlProm_kred: TFDQuery;
    sqlProm_kredRACUN_ID: TFloatField;
    sqlProm_kredPARTNER_ID: TFloatField;
    sqlProm_kredNAZIV: TStringField;
    sqlProm_kredBRUTO: TFloatField;
    sqlProm_kredNETO: TFloatField;
    sqlProm_kredGostov: TIntegerField;
    sqlProm_kredNocitev: TIntegerField;
    sqlProm_kredProm_H: TFloatField;
    sqlProm_kredProm_D: TFloatField;
    sqlProm_kredProm_TT: TFloatField;
    sqlProm_kredPopust: TFloatField;
    sqlProm_kredProc_pop: TFloatField;
    sqlProm_kredPovp_prom: TFloatField;
    Label17: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Splitter1: TSplitter;
    sgrdProm_kred: TStringGrid;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdPrij_RezEnter(Sender: TObject);
    procedure sqlPrij_RezCalcFields(DataSet: TDataSet);
    procedure grdPrij_RezCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure sqlProm_kredCalcFields(DataSet: TDataSet);
    procedure sgrdProm_kredGetAlignment(Sender: TObject; Col, Row: Integer;
      State: TGridDrawState; var Alignment: TAlignment);
    procedure sgrdProm_kredEnter(Sender: TObject);
    procedure rgOblikaExit(Sender: TObject);
  private
    { Private declarations }
    OdKreditor,DoKreditor : LongInt;
    OdObrat,DoObrat : LongInt;

    S_Gosti,S_Rezerv,S_Storno,S_NoShow,
    S_GostiS,S_RezervS,S_StornoS,S_NoShowS,
    S_GostiN,S_RezervN,S_StornoN,S_NoShowN : LongInt;

    S_Gostov,S_Nocitev : LongInt;
    S_Promet,S_Popust,S_ProcPop,S_PovpProm,
    S_H,S_D,S_TT : Double;

    procedure PostaviPregled_PrijRez;
    procedure PostaviPregled_Promet;
    procedure InitGrid;
  public
    { Public declarations }
    procedure ObdelajAnalizoKreditorja;
  end;

var
  frmAnaliza_kreditor: TfrmAnaliza_kreditor;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, UnitKonvertSQL, Global_params, 
  FormQR_Analiza_kreditor, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmAnaliza_kreditor.InitGrid;
begin
  sgrdProm_kred.ColCount := 14;
  sgrdProm_kred.ColWidths[0] := 10;
  sgrdProm_kred.ColWidths[1] := 50;
  sgrdProm_kred.ColWidths[2] := 220;
  sgrdProm_kred.ColWidths[3] := 50;
  sgrdProm_kred.ColWidths[4] := 50;
  sgrdProm_kred.ColWidths[5] := 80;
  sgrdProm_kred.ColWidths[6] := 80;
  sgrdProm_kred.ColWidths[7] := 60;
  sgrdProm_kred.ColWidths[8] := 80;
  sgrdProm_kred.ColWidths[9] := 80;
  sgrdProm_kred.ColWidths[10]:= 80;
  sgrdProm_kred.ColWidths[11]:= 80;
  sgrdProm_kred.ColWidths[12]:= 80;
  sgrdProm_kred.ColWidths[13] := 50;
  sgrdProm_kred.Cells[1,0] := PrevedenTekst('Šifra');
  sgrdProm_kred.Cells[2,0] := PrevedenTekst('Naziv kreditorja');
  sgrdProm_kred.Cells[3,0] := PrevedenTekst('Gostov');
  sgrdProm_kred.Cells[4,0] := PrevedenTekst('Noèitev');
  sgrdProm_kred.Cells[5,0] := PrevedenTekst('Promet');
  sgrdProm_kred.Cells[6,0] := PrevedenTekst('Popust');
  sgrdProm_kred.Cells[7,0] := PrevedenTekst('% popusta');
  sgrdProm_kred.Cells[8,0] := PrevedenTekst('Povp. promet');
  sgrdProm_kred.Cells[9,0] := PrevedenTekst('Hotelske stor.');
  sgrdProm_kred.Cells[10,0]:= PrevedenTekst('Dodatne stor.');
  sgrdProm_kred.Cells[11,0]:= PrevedenTekst('Dajatve');
  sgrdProm_kred.Cells[12,0]:= PrevedenTekst('Neto promet');
  sgrdProm_kred.Cells[13,0]:= PrevedenTekst('Raèun');

  sgrdProm_kred.RowCount := 2;
  sgrdProm_kred.Cells[1,1] := '';
  sgrdProm_kred.Cells[2,1] := '';
  sgrdProm_kred.Cells[3,1] := '';
  sgrdProm_kred.Cells[4,1] := '';
  sgrdProm_kred.Cells[5,1] := '';
  sgrdProm_kred.Cells[6,1] := '';
  sgrdProm_kred.Cells[7,1] := '';
  sgrdProm_kred.Cells[8,1] := '';
  sgrdProm_kred.Cells[9,1] := '';
  sgrdProm_kred.Cells[10,1]:= '';
  sgrdProm_kred.Cells[11,1]:= '';
  sgrdProm_kred.Cells[12,1]:= '';
  sgrdProm_kred.Cells[13,1]:= '';

  if rgOblika.ItemIndex = 0 then
    sgrdProm_kred.ColCount := 13;

end;
procedure TfrmAnaliza_kreditor.ObdelajAnalizoKreditorja;
var
  D : TDateTime;

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

   { try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Min(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        OdKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edOdKred.Text := IntToStr(OdKreditor);
        NazivOdKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;

    try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Max(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        DoKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edDoKred.Text := IntToStr(DoKreditor);
        NazivDoKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;  }
  end;

  procedure InitOdDoObrat;
  begin
    OdObrat:=0;
    DoObrat:=999999999;

    with dmObracun do
      try
        OdObrat := Integer(SeznamObratov.Objects[0]);
        DoObrat := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      except
      end;
  end;

begin
  with dmObracun do begin
    {EditObrat.Text := NazivObrata(TekociObrat);}

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    InitOdDoKreditor;
    InitOdDoObrat;

    rgOblika.ItemIndex := 0;

    SkupGosti.Text := '';
    SkupRezerv.Text := '';
    SkupStorno.Text := '';
    SkupNoShow.Text := '';

    SkupGostiS.Text := '';
    SkupRezervS.Text := '';
    SkupStornoS.Text := '';
    SkupNoShowS.Text := '';

    SkupGostiN.Text := '';
    SkupRezervN.Text := '';
    SkupStornoN.Text := '';
    SkupNoShowN.Text := '';

    InitGrid;


    SkupGostov.Text := '';
    SkupNocitev.Text := '';
    SkupPromet.Text := '';
    SkupPopust.Text := '';
    SkupProcPop.Text := '';
    SkupPovpProm.Text := '';


    ActiveControl := EditDatumOd;

    ShowModal;

    sqlPrij_Rez.Close;
    sqlProm_kred.Close;
  end;
end;

procedure TfrmAnaliza_kreditor.PostaviPregled_Promet;
var
  Stavek : string;
  OdK,DoK : LongInt;
  CurrKred : LongInt;
  Row : LOngInt;

 { procedure DolociSkupneVrednosti;
  begin
    S_Gostov := 0;
    S_Nocitev := 0;
    S_Bruto := 0;
    S_Neto := 0;

    sqlProm_kred.DisableControls;
    sqlProm_kred.First;
    while not sqlProm_kred.Eof do begin

      S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
      S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;
      S_Bruto   := S_Bruto   + sqlProm_kredBRUTO.AsFloat;
      S_Neto    := S_Neto    + sqlProm_kredNETO.AsFloat;

      sqlProm_kred.Next;
    end;
    sqlProm_kred.First;
    sqlProm_kred.EnableControls;

    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);
    SkupBruto.Text := FormatFloat('###,###,##0.00',S_Bruto);
    SkupNeto.Text := FormatFloat('###,###,##0.00',S_Neto);
  end;  }

  procedure ObdelajCurrKred;
  var
    K_Gostov,K_Nocitev : LongInt;
    K_Bruto,K_Neto : Double;
    K_H,K_D,K_TT,K_pop,
    K_Proc_pop,K_Povp_prom : Double;
  begin
    K_Gostov := 0;
    K_Nocitev := 0;
    K_Bruto := 0;
    K_Neto := 0;

    K_H := 0;
    K_D := 0;
    K_TT := 0;
    K_pop := 0;

    Inc(Row);
    sgrdProm_kred.RowCount := Row + 1;

    sgrdProm_kred.Cells[1,Row] := IntToStr(sqlProm_kredPARTNER_ID.AsInteger);
    sgrdProm_kred.Cells[2,Row] := sqlProm_kredNAZIV.AsString;

    while (not sqlProm_kred.Eof) AND
          (CurrKred = sqlProm_kredPARTNER_ID.AsInteger) do begin

      K_Gostov  := K_Gostov  + sqlProm_kredGostov.AsInteger;
      K_Nocitev := K_Nocitev + sqlProm_kredNocitev.AsInteger;
      K_Bruto   := K_Bruto   + sqlProm_kredBRUTO.AsFloat;
      K_Neto    := K_Neto    + sqlProm_kredNETO.AsFloat;

      K_H   := K_H   + sqlProm_kredProm_H.AsFloat;
      K_D   := K_D   + sqlProm_kredProm_D.AsFloat;
      K_TT  := K_TT  + sqlProm_kredProm_TT.AsFloat;
      K_pop := K_pop + sqlProm_kredPopust.AsFloat;

      S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
      S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;

      S_Promet := S_Promet + sqlProm_kredBRUTO.AsFloat;
      S_Popust := S_Popust + sqlProm_kredPopust.AsFloat;
      S_H   := S_H   + sqlProm_kredProm_H.AsFloat;
      S_D   := S_D   + sqlProm_kredProm_D.AsFloat;
      S_TT  := S_TT  + sqlProm_kredProm_TT.AsFloat;

      sqlProm_kred.Next;
    end;

    sgrdProm_kred.Cells[3,Row] := IntToStr(K_Gostov);
    sgrdProm_kred.Cells[4,Row] := IntToStr(K_Nocitev);
 //   sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',K_Bruto);
 //   sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',K_Neto);

    if K_H + K_D <> 0 then
      K_Proc_pop := K_pop * 100 / (K_H + K_D)
    else
      K_Proc_pop := 0;

    if K_Nocitev <> 0 then
      K_Povp_prom := (K_H + K_D - K_pop) / K_Nocitev
    else
      K_Povp_prom := 0;


    sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',K_Bruto);
    sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',K_pop);
    sgrdProm_kred.Cells[7,Row] := FormatFloat('###,###,##0.00',K_Proc_pop);
    sgrdProm_kred.Cells[8,Row] := FormatFloat('###,###,##0.00',K_Povp_prom);
    sgrdProm_kred.Cells[9,Row] := FormatFloat('###,###,##0.00',K_H);
    sgrdProm_kred.Cells[10,Row] := FormatFloat('###,###,##0.00',K_D);
    sgrdProm_kred.Cells[11,Row] := FormatFloat('###,###,##0.00',K_TT);
    sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',K_Neto);
  end;

  procedure PostaviVrstico;
  begin
    Inc(Row);
    sgrdProm_kred.RowCount := Row + 1;

    sgrdProm_kred.Cells[1,Row] := IntToStr(sqlProm_kredPARTNER_ID.AsInteger);
    sgrdProm_kred.Cells[2,Row] := sqlProm_kredNAZIV.AsString;
    sgrdProm_kred.Cells[3,Row] := IntToStr(sqlProm_kredGostov.AsInteger);
    sgrdProm_kred.Cells[4,Row] := IntToStr(sqlProm_kredNocitev.AsInteger);

    sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',sqlProm_kredBRUTO.AsFloat);
    sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',sqlProm_kredPopust.AsFloat);
    sgrdProm_kred.Cells[7,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProc_pop.AsFloat);
    sgrdProm_kred.Cells[8,Row] := FormatFloat('###,###,##0.00',sqlProm_kredPovp_prom.AsFloat);
    sgrdProm_kred.Cells[9,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_H.AsFloat);
    sgrdProm_kred.Cells[10,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_D.AsFloat);
    sgrdProm_kred.Cells[11,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_TT.AsFloat);
    sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',sqlProm_kredNETO.AsFloat);
    sgrdProm_kred.Cells[13,Row] := IntToStr(sqlProm_kredRACUN_ID.AsInteger);

    S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
    S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;

    S_Promet := S_Promet + sqlProm_kredBRUTO.AsFloat;
    S_Popust := S_Popust + sqlProm_kredPopust.AsFloat;
    S_H   := S_H   + sqlProm_kredProm_H.AsFloat;
    S_D   := S_D   + sqlProm_kredProm_D.AsFloat;
    S_TT  := S_TT  + sqlProm_kredProm_TT.AsFloat;
  end;

  procedure PostaviGrid;
  begin
    S_Gostov := 0;
    S_Nocitev := 0;

    S_Promet := 0;
    S_Popust := 0;
    S_ProcPop := 0;
    S_PovpProm := 0;
    S_H := 0;
    S_D := 0;
    S_TT := 0;

    Row := 0;

    InitGrid;


    sqlProm_kred.DisableControls;
    sqlProm_kred.First;
    while not sqlProm_kred.Eof do begin

      if rgOblika.ItemIndex = 0 then begin
        CurrKred := sqlProm_kredPARTNER_ID.AsInteger;
        ObdelajCurrKred;
      end
      else begin
        PostaviVrstico;
        sqlProm_kred.Next;
      end;
    end;

    sqlProm_kred.First;
    sqlProm_kred.EnableControls;

    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);

    SkupPromet.Text := FormatFloat('###,###,##0.00',S_Promet);
    SkupPopust.Text := FormatFloat('###,###,##0.00',S_Popust);

    if S_H + S_D <> 0 then
      S_ProcPop := S_Popust * 100 / (S_H + S_D)
    else
      S_ProcPop := 0;

    if S_Nocitev <> 0 then
      S_PovpProm := (S_H + S_D - S_Popust) / S_Nocitev
    else
      S_PovpProm := 0;

    SkupProcPop.Text := FormatFloat('###,###,##0.00',S_ProcPop);
    SkupPovpProm.Text := FormatFloat('###,###,##0.00',S_PovpProm);
  end;

begin
  with dmObracun do begin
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
      OdK := 1;
      DoK := 99999999;
    end;

  {  if ID_oper = 1 then begin
      Stavek := 'select RACUNI_PLACILA.RACUN_ID, '+
                       'RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV, '+
                       'sum(RACUNI_PLACILA.ZNESEK) as Bruto, '+
                       'sum(RACUNI_PLACILA.NETO_ZNESEK) as Neto '+
                'from RACUNI_PLACILA,PARTNER '+
                'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
                     ' PARTNER.TIP_PARTNER <> :KK and '+
                     ' RACUNI_PLACILA.PARTNER_ID >= :OdKred and '+
                     ' RACUNI_PLACILA.PARTNER_ID <= :DoKred and '+
                     ' RACUNI_PLACILA.DATUM_PLAC >= :OdDatum and '+
                     ' RACUNI_PLACILA.DATUM_PLAC <= :DoDatum and '+
                     ' RACUNI_PLACILA.OBRAT_ID >= :OdObr and '+
                     ' RACUNI_PLACILA.OBRAT_ID <= :DoObr and '+
                     ' RACUNI_PLACILA.STATUS <> 3 '+
                ' group by RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV '+
                ' order by RACUNI_PLACILA.PARTNER_ID ';
    end
    else begin }
      Stavek := 'select RACUNI.RACUN_ID, '+
                       'RACUNI.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV, '+
                       'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Bruto, '+
                       'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Neto '+
                'from RACUNI,PARTNER '+
                'where RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+) and '+
                     ' PARTNER.TIP_PARTNER <> :KK and '+
                     ' RACUNI.SKUPINA_ID >= :OdKred and '+
                     ' RACUNI.SKUPINA_ID <= :DoKred and '+
                     ' RACUNI.DATUM_RACUNA >= :OdDatum and '+
                     ' RACUNI.DATUM_RACUNA <= :DoDatum and '+
                     ' RACUNI.OBRAT_ID >= :OdObr and '+
                     ' RACUNI.OBRAT_ID <= :DoObr and '+
                     ' RACUNI.STATUS <> 3 '+
                ' group by RACUNI.RACUN_ID,RACUNI.SKUPINA_ID, PARTNER.NAZIV '+
                ' order by RACUNI.SKUPINA_ID ';
    {end;}

    sqlProm_kred.Close;
    sqlProm_kred.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
    sqlProm_kred.ParamByName('OdKred').AsInteger := OdK;
    sqlProm_kred.ParamByName('DoKred').AsInteger := DoK;
    sqlProm_kred.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlProm_kred.ParamByName('DoDatum').AsDateTime := DatumDo+1;
    sqlProm_kred.ParamByName('OdObr').AsInteger := OdObrat;
    sqlProm_kred.ParamByName('DoObr').AsInteger := DoObrat;
    sqlProm_kred.ParamByName('KK').AsInteger := TipKreditor_prm;
    sqlProm_kred.Prepare;
    sqlProm_kred.Open;
  end;

  PostaviGrid;
  {DolociSkupneVrednosti;}
end;

procedure TfrmAnaliza_kreditor.PostaviPregled_PrijRez;
var
  OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  begin
    S_Gosti := 0;
    S_Rezerv := 0;
    S_Storno := 0;
    S_NoShow := 0;

    S_GostiS := 0;
    S_RezervS := 0;
    S_StornoS := 0;
    S_NoShowS := 0;

    S_GostiN := 0;
    S_RezervN := 0;
    S_StornoN := 0;
    S_NoShowN := 0;

    sqlPrij_Rez.DisableControls;
    sqlPrij_Rez.First;
    while not sqlPrij_Rez.Eof do begin

      if sqlPrij_RezStatus.AsString <> 'S' then begin
        S_Gosti  := S_Gosti  + sqlPrij_RezGOSTOV.AsInteger;
        S_GostiS := S_GostiS + sqlPrij_RezSOBE.AsInteger;
        S_GostiN := S_GostiN + sqlPrij_RezNOCITEV.AsInteger;

        S_NoShow  := S_NoShow  + sqlPrij_RezNo_show_g.AsInteger;
        S_NoShowS := S_NoShowS + sqlPrij_RezNo_show_s.AsInteger;
        S_NoShowN := S_NoShowN + sqlPrij_RezNo_show_n.AsInteger;
      end
      else begin
        S_Storno  := S_Storno  + sqlPrij_RezREZ_OSEB.AsInteger;
        S_StornoS := S_StornoS + sqlPrij_RezREZ_SOB.AsInteger;
        S_StornoN := S_StornoN + sqlPrij_RezREZ_NOCI.AsInteger;
      end;

      S_Rezerv  := S_Rezerv  + sqlPrij_RezREZ_OSEB.AsInteger;
      S_RezervS := S_RezervS + sqlPrij_RezREZ_SOB.AsInteger;
      S_RezervN := S_RezervN + sqlPrij_RezREZ_NOCI.AsInteger;

      sqlPrij_Rez.Next;
    end;
    sqlPrij_Rez.First;
    sqlPrij_Rez.EnableControls;

    SkupGosti.Text := IntToStr(S_Gosti);
    SkupRezerv.Text := IntToStr(S_Rezerv);
    SkupStorno.Text := IntToStr(S_Storno);
    SkupNoShow.Text := IntToStr(S_NoShow);

    SkupGostiS.Text := IntToStr(S_GostiS);
    SkupRezervS.Text := IntToStr(S_RezervS);
    SkupStornoS.Text := IntToStr(S_StornoS);
    SkupNoShowS.Text := IntToStr(S_NoShowS);

    SkupGostiN.Text := IntToStr(S_GostiN);
    SkupRezervN.Text := IntToStr(S_RezervN);
    SkupStornoN.Text := IntToStr(S_StornoN);
    SkupNoShowN.Text := IntToStr(S_NoShowN);
  end;

begin
  with dmObracun do begin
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
      OdK := 1;
      DoK := 99999999;
    end;


    sqlPrij_Rez.Close;
   { sqlPrij_Rez.ParamByName('OdKred').AsInteger := OdK;
    sqlPrij_Rez.ParamByName('DoKred').AsInteger := DoK;
    sqlPrij_Rez.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlPrij_Rez.ParamByName('DoDatum').AsDateTime:= DatumDo; }


    sqlPrij_Rez.SQL.Clear;
    if rgOblika.ItemIndex = 99{0} then begin
      sqlPrij_Rez.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                 'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                 'sum(Koristi) as K_oseb, '+
                 'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                 'Rezerv, Skupina, 0 as Skup_id, '+#39+'--------------------------------------------------------------------------------'+#39+' as Naziv, Status from '+
          '(( '+
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                 '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, ' +
                 'Rezerv, Skupina, Skup_id, Naziv, Status ' +
          'from ' +
          '(select count(PRIJAVA.PRIJAVA_ID) as Gostov, '+
                 'count(distinct(PREMESTITEV.PROSTOR_ID)) as Sobe, '+
                 'sum(least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),PRIJAVA.DAT_ODH)- '+
                     'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),trunc(PRIJAVA.DAT_PRI))) as Nocitev, '+
                     '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, '+
                 'decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv, '+
                     'decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina, '+
                 'nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                     'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+') as Status '+
          'from PRIJAVA,PREMESTITEV,PARTNER '+
          'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) and '+
                'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                'PREMESTITEV.VRSTA_STORITVE=3 and '+
                'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
                'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by trunc(PRIJAVA.DAT_PRI),trunc(PRIJAVA.DAT_ODH), ' +
                   'decode(PRIJAVA.REZERVACIJA_ID,0,0,1), '+
                   'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                   'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+')) '+
          'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
          ') union '+
          '(select 0 as Gostov, 0 as Sobe, 0 as Nocitev, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                  'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                  '1 as Rezerv, '+
                  'decode(nvl(REZERV_DOLOCILA.PARTNER_ID,0),0,0,1) as Skupina, '+
                  'nvl(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                  'nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
          'from REZERV_DOLOCILA,PARTNER '+
          'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
                'REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
                'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                   'REZERV_DOLOCILA.STATUS) '+
          ') '+
          'group by Rezerv, Skupina, Status'));
    end
    else if (OdKreditor=0) AND (DoKreditor=0) then begin
      sqlPrij_Rez.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                 'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                 'sum(Koristi) as K_oseb, '+
                 'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                 'Rezerv, Skupina, Skup_id, Naziv, Status from '+
          '(( '+
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                 '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, ' +
                 'Rezerv, Skupina, Skup_id, Naziv, Status ' +
          'from ' +
          '(select count(PRIJAVA.PRIJAVA_ID) as Gostov, '+
                 'count(distinct(PREMESTITEV.PROSTOR_ID)) as Sobe, '+
                 'sum(least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),PRIJAVA.DAT_ODH)- '+
                     'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),trunc(PRIJAVA.DAT_PRI))) as Nocitev, '+
                     '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, '+
                 'decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv, '+
                     'decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina, '+
                 'nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                     'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+') as Status '+
          'from PRIJAVA,PREMESTITEV,PARTNER '+
          'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) and '+
                'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                'PREMESTITEV.VRSTA_STORITVE=3 and '+
                'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
                'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by trunc(PRIJAVA.DAT_PRI),trunc(PRIJAVA.DAT_ODH), ' +
                   'decode(PRIJAVA.REZERVACIJA_ID,0,0,1), '+
                   'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                   'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+')) '+
          'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
          ') union '+
          '(select 0 as Gostov, 0 as Sobe, 0 as Nocitev, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                  'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                  '1 as Rezerv, '+
                  'decode(nvl(REZERV_DOLOCILA.PARTNER_ID,0),0,0,1) as Skupina, '+
                  'nvl(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                  'nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
          'from REZERV_DOLOCILA,PARTNER '+
          'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
                'REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
                'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                   'REZERV_DOLOCILA.STATUS) '+
          ') '+
          'group by Rezerv, Skupina, Skup_id, Naziv, Status'));
    end
    else begin
      sqlPrij_Rez.SQL.Add(KonvertSQL.Prevedi_SQL(
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                 'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                 'sum(Koristi) as K_oseb, '+
                 'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                 'Rezerv, Skupina, Skup_id, Naziv, Status from '+
          '(( '+
          'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                 '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, ' +
                 'Rezerv, Skupina, Skup_id, Naziv, Status ' +
          'from ' +
          '(select count(PRIJAVA.PRIJAVA_ID) as Gostov, '+
                 'count(distinct(PREMESTITEV.PROSTOR_ID)) as Sobe, '+
                 'sum(least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),PRIJAVA.DAT_ODH)- '+
                     'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),trunc(PRIJAVA.DAT_PRI))) as Nocitev, '+
                     '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, '+
                 'decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv, '+
                     'decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina, '+
                 'nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                     'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+') as Status '+
          'from PRIJAVA,PREMESTITEV,PARTNER '+
          'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) and '+
                'PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                'PREMESTITEV.VRSTA_STORITVE=3 and '+
                'PRIJAVA.SKUPINA_ID >= ' +IntToStr(OdK)+ ' and ' +
                'PRIJAVA.SKUPINA_ID <= ' +IntToStr(DoK)+ ' and ' +
                'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
                'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by trunc(PRIJAVA.DAT_PRI),trunc(PRIJAVA.DAT_ODH), ' +
                   'decode(PRIJAVA.REZERVACIJA_ID,0,0,1), '+
                   'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                   'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+')) '+
          'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
          ') union '+
          '(select 0 as Gostov, 0 as Sobe, 0 as Nocitev, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                  'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                  '1 as Rezerv, '+
                  'decode(nvl(REZERV_DOLOCILA.PARTNER_ID,0),0,0,1) as Skupina, '+
                  'nvl(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                  'nvl(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
          'from REZERV_DOLOCILA,PARTNER '+
          'where REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND '+
                'REZERV_DOLOCILA.PARTNER_ID >= ' +IntToStr(OdK)+ ' and ' +
                'REZERV_DOLOCILA.PARTNER_ID <= ' +IntToStr(DoK)+ ' and ' +
                'REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
                'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                   'REZERV_DOLOCILA.STATUS) '+
          ') '+
          'group by Rezerv, Skupina, Skup_id, Naziv, Status'));
    end;

    sqlPrij_Rez.Prepare;
    sqlPrij_Rez.Open;

    if rgOblika.ItemIndex = 0 then begin
      grdPrij_Rez.ColWidthsPixels[1] := 114;
      grdPrij_Rez.ColWidthsPixels[2] := 0;

      grdPrij_Rez.ColWidthsPixels[3] := 66;
      grdPrij_Rez.ColWidthsPixels[4] := 66;
      grdPrij_Rez.ColWidthsPixels[5] := 66;

      grdPrij_Rez.ColWidthsPixels[6] := 66;
      grdPrij_Rez.ColWidthsPixels[7] := 66;
      grdPrij_Rez.ColWidthsPixels[8] := 66;

      grdPrij_Rez.ColWidthsPixels[9] := 66;
      grdPrij_Rez.ColWidthsPixels[10] := 66;
      grdPrij_Rez.ColWidthsPixels[11] := 66;

      grdPrij_Rez.ColWidthsPixels[12] := 45;
    end
    else begin
      grdPrij_Rez.ColWidthsPixels[1] := 82;
      grdPrij_Rez.ColWidthsPixels[2] := 200;

      grdPrij_Rez.ColWidthsPixels[3] := 55;
      grdPrij_Rez.ColWidthsPixels[4] := 55;
      grdPrij_Rez.ColWidthsPixels[5] := 55;

      grdPrij_Rez.ColWidthsPixels[6] := 55;
      grdPrij_Rez.ColWidthsPixels[7] := 55;
      grdPrij_Rez.ColWidthsPixels[8] := 55;

      grdPrij_Rez.ColWidthsPixels[9] := 55;
      grdPrij_Rez.ColWidthsPixels[10] := 55;
      grdPrij_Rez.ColWidthsPixels[11] := 55;

      grdPrij_Rez.ColWidthsPixels[12] := 35;
    end;
  end;

  DolociSkupneVrednosti;
end;

procedure TfrmAnaliza_kreditor.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmAnaliza_kreditor.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmAnaliza_kreditor.edOdKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmAnaliza_kreditor.edDoKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmAnaliza_kreditor.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Analiza_kreditor = nil then begin
      QR_Analiza_kreditor:=TQR_Analiza_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Analiza_kreditor');
      Prevedi_formo(19, QR_Analiza_kreditor);
    end;

    TiskajAnalizaKreditorjev(rgOblika.ItemIndex);
  finally
    QR_Analiza_kreditor.Free;
    QR_Analiza_kreditor:=Nil;
  end;
end;

procedure TfrmAnaliza_kreditor.grdPrij_RezEnter(Sender: TObject);
begin
  {PostaviPregled_PrijRez;}
end;

procedure TfrmAnaliza_kreditor.sqlPrij_RezCalcFields(DataSet: TDataSet);
begin
  if sqlPrij_RezREZERV.AsInteger = 0 then begin
    if sqlPrij_RezSKUPINA.AsInteger = 0 then
      sqlPrij_Rez['Opis'] := 'IND. S CESTE'
    else
      sqlPrij_Rez['Opis'] := 'SKUP. S CESTE';
  end
  else begin
    if sqlPrij_RezSKUPINA.AsInteger = 0 then
      sqlPrij_Rez['Opis'] := 'INDIVIDUALNI'
    else
      sqlPrij_Rez['Opis'] := 'SKUPINSKI';
  end;

  if sqlPrij_RezStatus.AsString = 'S' then
    sqlPrij_Rez['OpisStatus'] := 'Storno';

  if (sqlPrij_RezStatus.AsString<>'S') AND (sqlPrij_RezREZERV.AsInteger<>0) then begin
    sqlPrij_Rez['No_show_g'] := sqlPrij_RezREZ_OSEB.AsInteger - sqlPrij_RezGOSTOV.AsInteger;
    sqlPrij_Rez['No_show_s'] := sqlPrij_RezREZ_SOB.AsInteger - sqlPrij_RezSOBE.AsInteger;
    sqlPrij_Rez['No_show_n'] := sqlPrij_RezREZ_NOCI.AsInteger - sqlPrij_RezNOCITEV.AsInteger;
  end;
end;

procedure TfrmAnaliza_kreditor.grdPrij_RezCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if Field.Index in [0,1] then begin
    ABrush.Color := clLtGray;
  end
  else if Field.Index in [2,3,4] then begin
    AFont.Style := [fsBold];
  end
  else if Field.Index in [5,6,7] then begin
    AFont.Color := clBlue;
    AFont.Style := [fsBold];
  end
  else if Field.Index in [8,9,10] then begin
    AFont.Color := clGreen;
    AFont.Style := [fsBold];
  end;
end;

procedure TfrmAnaliza_kreditor.sqlProm_kredCalcFields(DataSet: TDataSet);

  function SteviloGostov(Racun : LongInt) : LongInt;
  begin
    Result := 0;
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select count(distinct RACUNI.PRIJAVA_ID) + ' +
                         'count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti ' +
                    'from RACUNI,RACUN_PRIJAVE ' +
                   'where RACUNI.RACUN_ID = ' + IntToStr(Racun) +
                    ' and RACUNI.STATUS <> 3 ' +
                    ' and RACUNI.PRIJAVA_ID > 0 ' +
                    ' and RACUNI.HOTEL_PROST = 0 ' +
                    ' and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) ' +
                    ' and nvl(RACUN_PRIJAVE.STATUS,0) <> 3'), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('Gosti').AsInteger;
    except
    end;
  end;

  procedure DolociVrednostiPrometa(Racun : LongInt);
  begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve, '+
                         'sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as Promet_H, '+
                         'sum(decode(sign(VRSTA_STORITVE-4),1,KOLICINA*CENA_SIT,0)) as Promet_D, '+
                         'sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as Promet_TT, '+
	                 'sum(VREDNOST_POPUSTA) as Popust '+
                    'from RACUN_STORITVE ' +
                   'where RACUN_STORITVE.RACUN_ID = ' + IntToStr(Racun) +
                    ' and RACUN_STORITVE.STATUS <> 3'), 'dbRecepc');

      if not dmSQL.Prazno then
        sqlProm_kred['Nocitev'] := dmSQL.SQL.FieldByName('Nocitve').AsInteger;
        sqlProm_kred['Prom_H'] := dmSQL.SQL.FieldByName('Promet_H').AsInteger;
        sqlProm_kred['Prom_D'] := dmSQL.SQL.FieldByName('Promet_D').AsInteger;
        sqlProm_kred['Prom_TT'] := dmSQL.SQL.FieldByName('Promet_TT').AsInteger;
        sqlProm_kred['Popust'] := dmSQL.SQL.FieldByName('Popust').AsInteger;

        if sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat <> 0 then
          sqlProm_kred['Proc_pop'] := sqlProm_kredPopust.AsFloat * 100 /
                                      (sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat)
        else
          sqlProm_kred['Proc_pop'] := 0;

        if sqlProm_kredNocitev.AsInteger <> 0 then
          sqlProm_kred['Povp_prom'] := (sqlProm_kredProm_H.AsFloat +
                                        sqlProm_kredProm_D.AsFloat -
                                        sqlProm_kredPopust.AsFloat) / sqlProm_kredNocitev.AsInteger
        else
          sqlProm_kred['Povp_prom'] := 0;
    except
    end;
  end;

begin
  sqlProm_kred['Gostov'] := SteviloGostov(sqlProm_kredRACUN_ID.AsInteger);

  DolociVrednostiPrometa(sqlProm_kredRACUN_ID.AsInteger);
end;

procedure TfrmAnaliza_kreditor.sgrdProm_kredGetAlignment(Sender: TObject;
  Col, Row: Integer; State: TGridDrawState; var Alignment: TAlignment);
begin
  if (Row > 0) AND ((Col >= 5) AND (Col <= 12)) then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmAnaliza_kreditor.sgrdProm_kredEnter(Sender: TObject);
begin
  {PostaviPregled_Promet;}
end;

procedure TfrmAnaliza_kreditor.rgOblikaExit(Sender: TObject);
begin
  PostaviPregled_Promet;
  PostaviPregled_PrijRez;
end;

end.
