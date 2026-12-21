unit FormPrijave_Rezerv;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrijave_Rezerv = class(TForm)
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
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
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
    Panel4: TPanel;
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
    procedure rgOblikaClick(Sender: TObject);
  private
    { Private declarations }
    OdKreditor,DoKreditor : LongInt;
    OdObrat,DoObrat : LongInt;

    S_Gostov,S_Rezerv,S_Storno,S_NoShow,
    S_GostovS,S_RezervS,S_StornoS,S_NoShowS,
    S_GostovN,S_RezervN,S_StornoN,S_NoShowN : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajPrijaveInRezervacije;
  end;

var
  frmPrijave_Rezerv: TfrmPrijave_Rezerv;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, UnitKonvertSQL, Global_params, 
  FormQRPrijave_Rezerv, AppGlob, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmPrijave_Rezerv.ObdelajPrijaveInRezervacije;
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

    Label3.Visible := false;
    edOdKred.Visible := false;
    NazivOdKred.Visible := false;
    Label7.Visible := false;
    edDoKred.Visible := false;
    NazivDoKred.Visible := false;
    Label8.Visible := false;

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

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlPrij_Rez.Close;
  end;
end;

procedure TfrmPrijave_Rezerv.PostaviPregled;
var
  OdK,DoK : LongInt;

  procedure DolociSkupneVrednosti;
  begin
    S_Gostov := 0;
    S_Rezerv := 0;
    S_Storno := 0;
    S_NoShow := 0;

    S_GostovS := 0;
    S_RezervS := 0;
    S_StornoS := 0;
    S_NoShowS := 0;

    S_GostovN := 0;
    S_RezervN := 0;
    S_StornoN := 0;
    S_NoShowN := 0;

    sqlPrij_Rez.DisableControls;
    sqlPrij_Rez.First;
    while not sqlPrij_Rez.Eof do begin

      if sqlPrij_RezStatus.AsString <> 'S' then begin
        S_Gostov  := S_Gostov  + sqlPrij_RezGOSTOV.AsInteger;
        S_GostovS := S_GostovS + sqlPrij_RezSOBE.AsInteger;
        S_GostovN := S_GostovN + sqlPrij_RezNOCITEV.AsInteger;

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

    SkupGosti.Text := IntToStr(S_Gostov);
    SkupRezerv.Text := IntToStr(S_Rezerv);
    SkupStorno.Text := IntToStr(S_Storno);
    SkupNoShow.Text := IntToStr(S_NoShow);

    SkupGostiS.Text := IntToStr(S_GostovS);
    SkupRezervS.Text := IntToStr(S_RezervS);
    SkupStornoS.Text := IntToStr(S_StornoS);
    SkupNoShowS.Text := IntToStr(S_NoShowS);

    SkupGostiN.Text := IntToStr(S_GostovN);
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

    if MsSql then begin
      if rgOblika.ItemIndex = 0 then begin
        sqlPrij_Rez.SQL.Add(
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                   'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                   'sum(Koristi) as K_oseb, '+
                   'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                   'Rezerv, Skupina, 0.0 as Skup_id, '+#39+'--------------------------------------------------------------------------------'+#39+' as Naziv, Status from '+
            '(( '+
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                   '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, ' +
                   'Rezerv, Skupina, Skup_id, Naziv, Status ' +
            'from ' +
            '(select CAST(count(PRIJAVA.PRIJAVA_ID) as FLOAT) as Gostov, '+
                   'CAST(count(distinct PREMESTITEV.PROSTOR_ID) as FLOAT) as Sobe, '+
                   'CAST(sum( DATEDIFF(DAY, '+
                        'CASE '+
                        'WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:OdDatum AS DATETIME) '+
                        'ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:DoDatum AS DATETIME) '+
                        'ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) '+
                        'END) )as FLOAT)  as Nocitev, '+
                       '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, '+
                   'CASE PRIJAVA.REZERVACIJA_ID WHEN 0  THEN 0.0  ELSE 1.0 END as Rezerv, '+
                   'CASE ISNULL(PRIJAVA.SKUPINA_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                   'ISNULL(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                   'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END as Status '+
            'from PRIJAVA LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID, PREMESTITEV '+
            'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                  'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                  'PREMESTITEV.VRSTA_STORITVE=3 and '+
                  'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'PRIJAVA.DAT_ODH >:OdDatum and '+
                  'PRIJAVA.DAT_PRI <:DoDatum '+
//                  'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
//                  'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME), '+
                     'CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS DATETIME), ' +
                     'CASE PRIJAVA.REZERVACIJA_ID WHEN 0 THEN 0.0 ELSE 1.0 END, '+
                     'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                     'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END) a '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
            ') union '+
            '(select 0.0 as Gostov, 0.0 as Sobe, 0.0 as Nocitev, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                    'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                    '1.0 as Rezerv, '+
                    'CASE ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                    'ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                    'ISNULL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
            'from REZERV_DOLOCILA LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID '+
            'where REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'REZERV_DOLOCILA.DATUM_KON >:OdDatum and '+
                  'REZERV_DOLOCILA.DATUM_ZAC <:DoDatum '+
//                  'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
//                  'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                     'REZERV_DOLOCILA.STATUS) '+
            ') a '+
            'group by Rezerv, Skupina, Status');
      end
      else if (OdKreditor=0) AND (DoKreditor=0) then begin
        sqlPrij_Rez.SQL.Add(
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                   'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                   'sum(Koristi) as K_oseb, '+
                   'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                   'Rezerv, Skupina, Skup_id, Naziv, Status from '+
            '(( '+
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                   '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, ' +
                   'Rezerv, Skupina, Skup_id, Naziv, Status ' +
            'from ' +
            '(select CAST(count(PRIJAVA.PRIJAVA_ID) as FLOAT) as Gostov, '+
                   'CAST(count(distinct PREMESTITEV.PROSTOR_ID) as FLOAT) as Sobe, '+
                   'CAST(sum( DATEDIFF(DAY, '+
                        'CASE '+
                        'WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:OdDatum AS DATETIME) '+
                        'ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:DoDatum AS DATETIME) '+
                        'ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) '+
                        'END) )as FLOAT)  as Nocitev, '+
                       '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, '+
                   'CASE PRIJAVA.REZERVACIJA_ID WHEN 0  THEN 0.0  ELSE 1.0 END as Rezerv, '+
                   'CASE ISNULL(PRIJAVA.SKUPINA_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                   'ISNULL(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                   'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END as Status '+
            'from PRIJAVA LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID, PREMESTITEV '+
            'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                  'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                  'PREMESTITEV.VRSTA_STORITVE=3 and '+
                  'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'PRIJAVA.DAT_ODH >:OdDatum and '+
                  'PRIJAVA.DAT_PRI <:DoDatum '+
//                  'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
//                  'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME), '+
                     'CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS DATETIME), ' +
                     'CASE PRIJAVA.REZERVACIJA_ID WHEN 0 THEN 0.0 ELSE 1.0 END, '+
                     'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                     'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END) a '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
            ') union '+
            '(select 0.0 as Gostov, 0.0 as Sobe, 0.0 as Nocitev, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                    'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                    '1.0 as Rezerv, '+
                    'CASE ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                    'ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                    'ISNULL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
            'from REZERV_DOLOCILA LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID '+
            'where REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'REZERV_DOLOCILA.DATUM_KON >:OdDatum and '+
                  'REZERV_DOLOCILA.DATUM_ZAC <:DoDatum '+
//                  'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
//                  'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                     'REZERV_DOLOCILA.STATUS) '+
            ') a '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status');
      end
      else begin
        sqlPrij_Rez.SQL.Add(
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, '+
                   'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                   'sum(Koristi) as K_oseb, '+
                   'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                   'Rezerv, Skupina, Skup_id, Naziv, Status from '+
            '(( '+
            'select sum(Gostov) as Gostov, sum(Sobe) as Sobe, sum(Nocitev) as Nocitev, ' +
                   '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, ' +
                   'Rezerv, Skupina, Skup_id, Naziv, Status ' +
            'from ' +
            '(select CAST(count(PRIJAVA.PRIJAVA_ID) as FLOAT) as Gostov, '+
                   'CAST(count(distinct PREMESTITEV.PROSTOR_ID) as FLOAT) as Sobe, '+
                   'CAST(sum( DATEDIFF(DAY, '+
                        'CASE '+
                        'WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:OdDatum AS DATETIME) '+
                        'ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1)AS DATETIME) '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1)AS DATETIME) '+
                        'THEN CAST(:DoDatum AS DATETIME) '+
                        'ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) '+
                        'END) )as FLOAT)  as Nocitev, '+
                       '0.0 as Sob, 0.0 as Oseb, 0.0 as Koristi, 0.0 as R_Nocitev, 0.0 as K_Nocitev, '+
                   'CASE PRIJAVA.REZERVACIJA_ID WHEN 0  THEN 0.0  ELSE 1.0 END as Rezerv, '+
                   'CASE ISNULL(PRIJAVA.SKUPINA_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                   'ISNULL(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                   'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END as Status '+
            'from PRIJAVA LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID, PREMESTITEV '+
            'where PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and '+
                  'PREMESTITEV.STATUS='+#39+'A'+#39+' and '+
                  'PREMESTITEV.VRSTA_STORITVE=3 and '+
                  'PRIJAVA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'PRIJAVA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'PRIJAVA.SKUPINA_ID >= ' +IntToStr(OdK)+ ' and ' +
                  'PRIJAVA.SKUPINA_ID <= ' +IntToStr(DoK)+ ' and ' +
                  'PRIJAVA.DAT_ODH >:OdDatum and '+
                  'PRIJAVA.DAT_PRI <:DoDatum '+
//                  'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
//                  'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME), '+
                     'CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS DATETIME), ' +
                     'CASE PRIJAVA.REZERVACIJA_ID WHEN 0 THEN 0.0 ELSE 1.0 END, '+
                     'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                     'CASE PRIJAVA.PRIJAVLJEN WHEN '+#39+'S'+#39+' THEN '+#39+'S'+#39+' ELSE '+#39+' '+#39+' END) a '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status '+
            ') union '+
            '(select 0.0 as Gostov, 0.0 as Sobe, 0.0 as Nocitev, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                    'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                    'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                    'sum(DATEDIFF(DAY, CASE '+
                        'WHEN :OdDatum > REZERV_DOLOCILA.DATUM_ZAC '+
                        'THEN :OdDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_ZAC '+
                        'END '+
                        ', '+
                        'CASE '+
                        'WHEN :DoDatum < REZERV_DOLOCILA.DATUM_KON '+
                        'THEN :DoDatum '+
                        'ELSE REZERV_DOLOCILA.DATUM_KON '+
                        'END) * '+
                        'REZERV_DOLOCILA.KORISTI_OSEB) as K_Nocitev, '+
                    '1.0 as Rezerv, '+
                    'CASE ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) WHEN 0 THEN 0.0 ELSE 1.0 END as Skupina, '+
                    'ISNULL(REZERV_DOLOCILA.PARTNER_ID,0) as Skup_id, PARTNER.NAZIV as Naziv, '+
                    'ISNULL(REZERV_DOLOCILA.STATUS,'+#39+' '+#39+') as Status '+
            'from REZERV_DOLOCILA LEFT OUTER JOIN PARTNER ON REZERV_DOLOCILA.PARTNER_ID=PARTNER.PARTNER_ID '+
            'where REZERV_DOLOCILA.OBRAT_ID >= ' +IntToStr(OdObrat)+ ' and ' +
                  'REZERV_DOLOCILA.OBRAT_ID <= ' +IntToStr(DoObrat)+ ' and ' +
                  'REZERV_DOLOCILA.PARTNER_ID >= ' +IntToStr(OdK)+ ' and ' +
                  'REZERV_DOLOCILA.PARTNER_ID <= ' +IntToStr(DoK)+ ' and ' +
                  'REZERV_DOLOCILA.DATUM_KON >:OdDatum and '+
                  'REZERV_DOLOCILA.DATUM_ZAC <:DoDatum '+
//                  'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
//                  'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                     'REZERV_DOLOCILA.STATUS) '+
            ') a '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status');
      end;
    end

    else begin   { Oracle }
      if rgOblika.ItemIndex = 0 then begin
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
                  'REZERV_DOLOCILA.DATUM_KON > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') AND '+
                  'REZERV_DOLOCILA.DATUM_ZAC <= to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
            'group by REZERV_DOLOCILA.PARTNER_ID,PARTNER.NAZIV, '+
                     'REZERV_DOLOCILA.STATUS) '+
            ') '+
            'group by Rezerv, Skupina, Skup_id, Naziv, Status'));
      end;
    end;

    sqlPrij_Rez.Prepare;
    if MsSql then begin
      sqlPrij_Rez.ParamByName('OdDatum').AsDateTime := DatumOd;
      sqlPrij_Rez.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    end;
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

procedure TfrmPrijave_Rezerv.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPrijave_Rezerv.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmPrijave_Rezerv.edOdKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmPrijave_Rezerv.edDoKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmPrijave_Rezerv.btnTiskajClick(Sender: TObject);
begin
  try
    if QRPrijave_Rezerv = nil then begin
      QRPrijave_Rezerv:=TQRPrijave_Rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPrijave_Rezerv');
      Prevedi_formo(19, QRPrijave_Rezerv);
    end;

    TiskajPrijaveInRezervacije;
  finally
    QRPrijave_Rezerv.Free;
    QRPrijave_Rezerv:=Nil;
  end;
end;

procedure TfrmPrijave_Rezerv.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPrijave_Rezerv.sqlPrij_RezCalcFields(DataSet: TDataSet);
begin
  if sqlPrij_RezREZERV.AsInteger = 0 then begin
    if sqlPrij_RezSKUPINA.AsInteger = 0 then
      sqlPrij_Rez['Opis'] := PrevedenTekst('IND. S CESTE')
    else
      sqlPrij_Rez['Opis'] := PrevedenTekst('SKUP. S CESTE');
  end
  else begin
    if sqlPrij_RezSKUPINA.AsInteger = 0 then
      sqlPrij_Rez['Opis'] := PrevedenTekst('INDIVIDUALNI')
    else
      sqlPrij_Rez['Opis'] := PrevedenTekst('SKUPINSKI');
  end;

  if sqlPrij_RezStatus.AsString = 'S' then
    sqlPrij_Rez['OpisStatus'] := PrevedenTekst('Storno');

  if (sqlPrij_RezStatus.AsString<>'S') AND (sqlPrij_RezREZERV.AsInteger<>0) then begin
    sqlPrij_Rez['No_show_g'] := sqlPrij_RezREZ_OSEB.AsInteger - sqlPrij_RezGOSTOV.AsInteger;
    sqlPrij_Rez['No_show_s'] := sqlPrij_RezREZ_SOB.AsInteger - sqlPrij_RezSOBE.AsInteger;
    sqlPrij_Rez['No_show_n'] := sqlPrij_RezREZ_NOCI.AsInteger - sqlPrij_RezNOCITEV.AsInteger;
  end;
end;

procedure TfrmPrijave_Rezerv.grdPrij_RezCalcCellColors(Sender: TObject;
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

procedure TfrmPrijave_Rezerv.rgOblikaClick(Sender: TObject);
begin
  if rgOblika.ItemIndex = 0 then begin
    Label3.Visible := false;
    edOdKred.Visible := false;
    NazivOdKred.Visible := false;
    Label7.Visible := false;
    edDoKred.Visible := false;
    NazivDoKred.Visible := false;
    Label8.Visible := false;
  end
  else begin
    Label3.Visible := true;
    edOdKred.Visible := true;
    NazivOdKred.Visible := true;
    Label7.Visible := true;
    edDoKred.Visible := true;
    NazivDoKred.Visible := true;
    Label8.Visible := true;
  end;
end;

end.
