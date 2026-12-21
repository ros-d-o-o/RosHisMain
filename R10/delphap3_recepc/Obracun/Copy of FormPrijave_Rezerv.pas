unit FormPrijave_Rezerv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, MipsComp, 
  Wwquery, Wwdatsrc, Wwdbigrd, Wwdbgrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmPrijave_Rezerv = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label1: TLabel;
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
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label2: TLabel;
    SkupGostov: TEdit;
    SkupNocitev: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    grdPrij_Rez: TwwDBGrid;
    dsPrij_Rez: TwwDataSource;
    SkupRezerv: TEdit;
    SkupSob: TEdit;
    SkupKoristi: TEdit;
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
  private
    { Private declarations }
    OdKreditor,DoKreditor : LongInt;
    S_Rezerv,S_Sob,S_Gostov,S_Nocitev,S_Koristi : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajPrijaveInRezervacije;
  end;

var
  frmPrijave_Rezerv: TfrmPrijave_Rezerv;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, FormQR_Prom_kreditor;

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

begin
  with dmObracun do begin
    {EditObrat.Text := NazivObrata(TekociObrat);}

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    InitOdDoKreditor;

    rgOblika.ItemIndex := 0;


    SkupRezerv.Text := '';
    SkupSob.Text := '';
    SkupGostov.Text := '';
    SkupNocitev.Text := '';
    SkupKoristi.Text := '';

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
 {   S_Rezerv := 0;
    S_Sob := 0;
    S_Gostov := 0;
    S_Nocitev := 0;
    S_Koristi := 0;

    sqlPrij_Rez.DisableControls;
    sqlPrij_Rez.First;
    while not sqlPrij_Rez.Eof do begin

      if rgOblika.ItemIndex = 0 then
        S_Rezerv  := S_Rezerv + sqlPrij_RezRezervacija.AsInteger
      else
        S_Rezerv  := S_Rezerv + 1;
      S_Sob     := S_Sob + sqlPrij_RezKOLIKO_SOB.AsInteger;
      S_Gostov  := S_Gostov + sqlPrij_RezKOLIKO_OSEB.AsInteger;
      S_Nocitev := S_Nocitev + sqlPrij_RezNOCITEV.AsInteger;
      S_Koristi := S_Koristi + sqlPrij_RezKORISTI_OSEB.AsInteger;

      sqlPrij_Rez.Next;
    end;
    sqlPrij_Rez.First;
    sqlPrij_Rez.EnableControls;

    SkupRezerv.Text := IntToStr(S_Rezerv);
    SkupSob.Text := IntToStr(S_Sob);
    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);
    SkupKoristi.Text := IntToStr(S_Koristi);  }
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
    if rgOblika.ItemIndex = 0 then begin
      sqlPrij_Rez.SQL.Add(
          'select sum(Gostov) as Gostov, sum(Nocitev) as Nocitev, '+
                 'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                 'sum(Koristi) as K_oseb, '+
                 'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                 'Rezerv, Skupina, 0 as Skup_id, '+#39+'----------------------------------------'+#39+' as Naziv, Status from '+
          '(( '+
          'select count(PRIJAVA.PRIJAVA_ID) as Gostov, '+
                 'sum(least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),PRIJAVA.DAT_ODH)- '+
                     'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),trunc(PRIJAVA.DAT_PRI))) as Nocitev, '+
                     '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, '+
                 'decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv, '+
                     'decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina, '+
                 'nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                     'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+') as Status '+
          'from PRIJAVA,PARTNER '+
          'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND '+
                'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
                'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by decode(PRIJAVA.REZERVACIJA_ID,0,0,1), '+
                   'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                   'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+')) '+
          'union '+
          '(select 0 as Gostov, 0 as Nocitev, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                  'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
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
          'group by Rezerv, Skupina, Status');
    end
    else begin
      sqlPrij_Rez.SQL.Add(
          'select sum(Gostov) as Gostov, sum(Nocitev) as Nocitev, '+
                 'sum(Sob) as Rez_sob, sum(Oseb) as Rez_oseb, '+
                 'sum(Koristi) as K_oseb, '+
                 'sum(R_Nocitev) as Rez_noci, sum(K_Nocitev) as K_noci, '+
                 'Rezerv, Skupina, Skup_id, Naziv, Status from '+
          '(( '+
          'select count(PRIJAVA.PRIJAVA_ID) as Gostov, '+
                 'sum(least(to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+'),PRIJAVA.DAT_ODH)- '+
                     'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),trunc(PRIJAVA.DAT_PRI))) as Nocitev, '+
                     '0 as Sob, 0 as Oseb, 0 as Koristi, 0 as R_Nocitev, 0 as K_Nocitev, '+
                 'decode(PRIJAVA.REZERVACIJA_ID,0,0,1) as Rezerv, '+
                     'decode(nvl(PRIJAVA.SKUPINA_ID,0),0,0,1) as Skupina, '+
                 'nvl(PRIJAVA.SKUPINA_ID,0) as Skup_id , PARTNER.NAZIV as Naziv, '+
                     'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+') as Status '+
          'from PRIJAVA,PARTNER '+
          'where PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND '+
                'PRIJAVA.DAT_ODH > to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+') and '+
                'PRIJAVA.DAT_PRI < to_date('+#39 +DateToStr(DatumDo+1)+ #39+','+#39+'DD.MM.YYYY'+#39+') '+
          'group by decode(PRIJAVA.REZERVACIJA_ID,0,0,1), '+
                   'PRIJAVA.SKUPINA_ID,PARTNER.NAZIV, '+
                   'decode(PRIJAVA.PRIJAVLJEN,'+#39+'S'+#39+','+#39+'S'+#39+','+#39+' '+#39+')) '+
          'union '+
          '(select 0 as Gostov, 0 as Nocitev, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_SOB) as Sob, '+
                  'sum(REZERV_DOLOCILA.KOLIKO_OSEB) as Oseb, '+
                  'sum(REZERV_DOLOCILA.KORISTI_OSEB) as Koristi, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
                       'greatest(to_date('+#39 +DateToStr(DatumOd)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_ZAC)) * '+
                       'REZERV_DOLOCILA.KOLIKO_OSEB) as R_Nocitev, '+
                  'sum((least(to_date('+#39 +DateToStr(DatumDo)+ #39+','+#39+'DD.MM.YYYY'+#39+'),REZERV_DOLOCILA.DATUM_KON)- '+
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
          'group by Rezerv, Skupina, Skup_id, Naziv, Status');
    end;

    sqlPrij_Rez.Prepare;
    sqlPrij_Rez.Open;

    if rgOblika.ItemIndex = 0 then begin
      grdPrij_Rez.ColWidthsPixels[1] := 114;
      grdPrij_Rez.ColWidthsPixels[2] := 0;
      grdPrij_Rez.ColWidthsPixels[3] := 86;
      grdPrij_Rez.ColWidthsPixels[4] := 86;
      grdPrij_Rez.ColWidthsPixels[5] := 86;
      grdPrij_Rez.ColWidthsPixels[6] := 86;
      grdPrij_Rez.ColWidthsPixels[7] := 86;
      grdPrij_Rez.ColWidthsPixels[8] := 86;
      {grdPrij_Rez.ColWidthsPixels[9] := 86;}
    end
    else begin
      grdPrij_Rez.ColWidthsPixels[1] := 82;
      grdPrij_Rez.ColWidthsPixels[2] := 200;
      grdPrij_Rez.ColWidthsPixels[3] := 62;
      grdPrij_Rez.ColWidthsPixels[4] := 62;
      grdPrij_Rez.ColWidthsPixels[5] := 62;
      grdPrij_Rez.ColWidthsPixels[6] := 62;
      grdPrij_Rez.ColWidthsPixels[7] := 62;
      grdPrij_Rez.ColWidthsPixels[8] := 62;
      {grdPrij_Rez.ColWidthsPixels[9] := 62;}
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
  {TiskajPrometKreditorjev;}
end;

procedure TfrmPrijave_Rezerv.grdPrij_RezEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPrijave_Rezerv.sqlPrij_RezCalcFields(DataSet: TDataSet);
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
  end;
end;

end.
