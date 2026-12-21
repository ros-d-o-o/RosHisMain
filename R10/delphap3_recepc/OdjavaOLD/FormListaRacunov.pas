unit FormListaRacunov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, FormSQL, Db, StdCtrls, Buttons, Grids, DBGrids, Mask, ExtCtrls, 
  ComCtrls;

type
  TfrmListaRacunov = class(TfrmSQL)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure grdDblClick(Sender: TObject);
    procedure grdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
    procedure VsebinaRacuna;
  public
    { Public declarations }
    Function ListaRacunovPrikaz(Obrat,Oblika:integer; Datum : TDateTime;
                                var Rac,Zap,H_P:integer):boolean;
  end;

var
  frmListaRacunov: TfrmListaRacunov;
  OmejitevIzbora : boolean;

implementation

uses
  Global_params, AppGlob, FormOdjava, FormBallyPriloga;

{$R *.DFM}
Function TfrmListaRacunov.ListaRacunovPrikaz(Obrat,Oblika:integer; Datum : TDateTime;
                                            var Rac,Zap,H_P:integer):boolean;
var Rezultat:Variant;
    Stavek,Naslov : string;
    OK : boolean;
begin
  BitBtn2.Visible := true;
  BitBtn3.Visible := Bally_prm;

  BitBtn1.Visible := true;
  btnOk.Visible := false;
  btnCancel.Visible := false;

  OmejitevIzbora := false;
  if (Oblika=2) AND (OmejitevIskanjaR_prm <> 0) then begin
    OmejiIzbor := true;
    OmejitevIzbora := OmejiIzbor;
    OmejiIzborNaX := OmejitevIskanjaR_prm;
  end;

  frmListaRacunov.KeyPreview := false;
//  frmListaRacunov.PrikaziModalno := true;


// Igor 21.08.2013 >>
  if MsSql then
  Stavek :=
    'select SUBSTRING(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+
           'SUBSTRING(CASE RACUNI.RACUN_ZAP WHEN 0 THEN '''+Koncni_str+''' ELSE CONVERT(VARCHAR(40),RACUNI.RACUN_ZAP) + '''+Vmesni_str+''' END ,1,10) AS ZAPOREDNI,'+
           'SUBSTRING(CASE RACUNI.GOST_ID WHEN 0 THEN RACUNI.NAZIV_GOST ELSE case IsNull(RACUNI.NAZIV_GOST,'''') when '''' then GOST.NAZIV else RACUNI.NAZIV_GOST+'' / ''+GOST.NAZIV end END ,1,35) as IME_GOSTA,'+
           'RACUNI.PROSTOR_ID as SOBA, '+
           'SUBSTRING(PARTNER.NAZIV,1,30) as SKUPINA, Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK, RACUNI.DATUM_RACUNA,'+
           'CASE RACUNI.HOTEL_PROST WHEN 0 THEN '''+Hotelski_str+''' WHEN 1 THEN '''+Prosti_str+''' WHEN 2  THEN '''+Zunanji_str+'''  ELSE '''' END  as VRSTA, '+
           'CASE RACUNI.STATUS WHEN 0 THEN '''+Odprt_str+''' WHEN 1 THEN '''+Izpisan_str+''' WHEN 2 THEN '''+Zakljucen_str+''' WHEN 3 THEN '''+Storno_str+''' WHEN 4 THEN '''+Mirovanje_str+''' ELSE '''' END  as STATUS, '+
           'RACUNI.PRIJAVA_ID AS PRIJAVA, RACUNI.DATUM_OD, RACUNI.DATUM_DO, RACUNI.RACUN_ZAP as ZAP, RACUNI.HOTEL_PROST as H_P '+
    'from RACUNI LEFT OUTER JOIN GOST ON RACUNI.GOST_ID=GOST.GOST_ID '+
                'LEFT OUTER JOIN PARTNER ON RACUNI.PARTNER_ID=PARTNER.PARTNER_ID  '+
    'where OBRAT_ID = '+IntToStr(Obrat)
  else
  Stavek :=
    'select /*+ cursor_sharing_exact */ substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT, RACUNI.RACUN_ID as RACUN, '+ {RACUNI.RACUN_ZAP as ZAP,'+}
           'substr(decode(RACUNI.RACUN_ZAP,0,'''+Koncni_str+''',to_char(RACUNI.RACUN_ZAP) || '''+Vmesni_str+'''),1,10) AS ZAPOREDNI,'+
           'substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(nvl(RACUNI.NAZIV_GOST,''''),'''',GOST.NAZIV,RACUNI.NAZIV_GOST||'' / ''||GOST.NAZIV)),1,35) as IME_GOSTA,'+
           'RACUNI.PROSTOR_ID as SOBA, '+
           'substr(PARTNER.NAZIV,1,30) as SKUPINA, Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK, RACUNI.DATUM_RACUNA,'+
           'decode(RACUNI.HOTEL_PROST,0,'''+Hotelski_str+''',1,'''+Prosti_str+''',2,'''+Zunanji_str+''','''') as VRSTA,'+
           'decode(RACUNI.STATUS,0,'''+Odprt_str+''',1,'''+Izpisan_str+''',2,'''+Zakljucen_str+''',3,'''+Storno_str+''',4,'''+Mirovanje_str+''','''') as STATUS,'+
           'RACUNI.PRIJAVA_ID AS PRIJAVA, RACUNI.DATUM_OD, RACUNI.DATUM_DO, RACUNI.RACUN_ZAP as ZAP, RACUNI.HOTEL_PROST as H_P '+
    'from RACUNI, GOST, PARTNER '+
    'where RACUNI.GOST_ID = GOST.GOST_ID(+) '+
     ' and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+) ';
// Igor 21.08.2013 <<


  case Oblika of
    1 : begin
          Naslov := 'Pregled današnjih raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                  '((STATUS = 4) and '+
                             '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ')))';
        end;
    2 : begin
          Naslov := 'Pregled raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat);
        end;
    3 : begin
          Naslov := 'STORNIRANJE RAÈUNA';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                   '( (STATUS = 2) and (DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ) or '+
                                   '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                      '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ))';
        end;
    4 : begin
          Naslov := 'Pregled raèunov v mirovanju';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and STATUS = 4';
        end;
    5 : begin
          Naslov := 'Pregled današnjih raèunov';
          Stavek := Stavek + ' and OBRAT_ID = '+IntToStr(Obrat) +
                             ' and ((STATUS = 1) or '+
                                   '( (STATUS = 2) and (DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ) or '+
                                   '( (STATUS = 4) and (DOKUMENT_ID is NULL) and '+
                                                      '(DATUM_RACUNA>='+FormatSQLDateTime(Datum) + ') ))';
        end;
  end;

  Stavek := 'select * from ('+Stavek+') R ';

// Igor 21.08.2013 >>
  if MsSql then
    OK := Prikaz(Naslov,'RACUN;ZAP;H_P','DBRECEPC',
           ['Dokument='+Stavek+';ORDER BY RIGHT(REPLICATE('' '', 9) + DOKUMENT, 9);WHERE DOKUMENT LIKE ''$%'' ORDER BY RIGHT(REPLICATE('' '', 9) + DOKUMENT, 9)',
            'Raèun='+Stavek+';ORDER BY RACUN;WHERE RACUN LIKE ''$%'' ORDER BY RACUN',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUN;WHERE IME_GOSTA LIKE ''$%'' ORDER BY IME_GOSTA,RACUN',
            'Soba='+Stavek+';ORDER BY SOBA,RACUN;WHERE SOBA LIKE ''$%'' ORDER BY SOBA,RACUN',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUN;WHERE SKUPINA LIKE ''$%'' ORDER BY SKUPINA,RACUN',
            'Datum='+Stavek+';ORDER BY DATUM_RACUNA,RACUN;WHERE to_char(DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''%$%'' ORDER BY DATUM_RACUNA,RACUN'],
            Rezultat)
  else
    OK := Prikaz(Naslov,'RACUN;ZAP;H_P','DBRECEPC',
           ['Dokument='+Stavek+';ORDER BY LPAD(DOKUMENT,9);WHERE DOKUMENT LIKE ''$%'' ORDER BY LPAD(DOKUMENT,9)',
            'Raèun='+Stavek+';ORDER BY RACUN;WHERE RACUN LIKE ''$%'' ORDER BY RACUN',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUN;WHERE IME_GOSTA LIKE ''$%'' ORDER BY IME_GOSTA,RACUN',
            'Soba='+Stavek+';ORDER BY SOBA,RACUN;WHERE SOBA LIKE ''$%'' ORDER BY SOBA,RACUN',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUN;WHERE SKUPINA LIKE ''$%'' ORDER BY SKUPINA,RACUN',
            'Datum='+Stavek+';ORDER BY DATUM_RACUNA,RACUN;WHERE to_char(DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''%$%'' ORDER BY DATUM_RACUNA,RACUN'],
            Rezultat);


(*  if Prikaz(Naslov,'RACUN;ZAP;H_P','DBRECEPC',
           ['Dokument='+Stavek+';ORDER BY LPAD(DOKUMENT,9);WHERE DOKUMENT LIKE ''$%'' ORDER BY LPAD(DOKUMENT,9)',
            'Raèun='+Stavek+';ORDER BY RACUN;WHERE RACUN LIKE ''$%'' ORDER BY RACUN',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUN;WHERE IME_GOSTA LIKE ''$%'' ORDER BY IME_GOSTA,RACUN',
            'Soba='+Stavek+';ORDER BY SOBA,RACUN;WHERE SOBA LIKE ''$%'' ORDER BY SOBA,RACUN',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUN;WHERE SKUPINA LIKE ''$%'' ORDER BY SKUPINA,RACUN',
            'Datum='+Stavek+';ORDER BY DATUM_RACUNA,RACUN;WHERE to_char(DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''$%'' ORDER BY DATUM_RACUNA,RACUN'],
          { ['Dokument='+Stavek+';ORDER BY LPAD(RACUNI.DOKUMENT_ID,9);AND RACUNI.DOKUMENT_ID LIKE ''$%'' ORDER BY LPAD(RACUNI.DOKUMENT_ID,9)',
            'Raèun='+Stavek+';ORDER BY RACUNI.RACUN_ID;AND RACUNI.RACUN_ID LIKE ''$%'' ORDER BY RACUNI.RACUN_ID',
            'Gost='+Stavek+';ORDER BY IME_GOSTA,RACUNI.RACUN_ID;AND decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) LIKE ''$%'' ORDER BY IME_GOSTA,RACUNI.RACUN_ID',
            'Soba='+Stavek+';ORDER BY SOBA,RACUNI.RACUN_ID;AND RACUNI.PROSTOR_ID LIKE ''$%'' ORDER BY SOBA,RACUNI.RACUN_ID',
            'Skupina='+Stavek+';ORDER BY SKUPINA,RACUNI.RACUN_ID;AND PARTNER.NAZIV LIKE ''$%'' ORDER BY SKUPINA,RACUNI.RACUN_ID',
            'Datum='+Stavek+';ORDER BY RACUNI.DATUM_RACUNA,RACUNI.RACUN_ID;AND to_char(RACUNI.DATUM_RACUNA,''dd.mm.yyyy'') LIKE ''$%'' ORDER BY RACUNI.DATUM_RACUNA,RACUNI.RACUN_ID'],}
            Rezultat) then begin*)
  if OK then begin
// Igor 21.08.2013 <<
    Rac:=Rezultat[0];
    Zap:=Rezultat[1];
    H_P:=Rezultat[2];
    Result:=True;
  end else begin
    Rac:=0;
    Zap:=1;
    H_P:=2;
    Result:=False;
    frmOdjava.ListaRacAktiv := false;
  end;

end;

procedure TfrmListaRacunov.grdDblClick(Sender: TObject);
begin
  inherited;
  VsebinaRacuna;
end;

procedure TfrmListaRacunov.VsebinaRacuna;
begin
  OmejiIzbor := false;
  frmOdjava.ListaRacAktiv := true;
  frmListaRacunov.Hide;
  frmOdjava.OdpriVsebinoRacuna(SQL.FieldByName('RACUN').AsInteger,SQL.FieldByName('ZAP').AsInteger);
end;

procedure TfrmListaRacunov.grdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    VK_F2 : begin
              btnSpremembaPrikazaClick(Self);
              Key := 0;
            end;
    VK_RETURN : if BitBtn2.Visible then begin
                  Key := 0;
                  VsebinaRacuna;
                end;
    VK_ESCAPE : begin
//                  BitBtn1Click(Self);
                  Close;
                  Key := 0;
                end;
  end;
end;

procedure TfrmListaRacunov.BitBtn1Click(Sender: TObject);
begin
  SQL.Close;
  OmejiIzbor := false;
  frmOdjava.ListaRacAktiv := false;
end;

procedure TfrmListaRacunov.BitBtn3Click(Sender: TObject);
begin
    try
      if frmQR_BallyPriloga = nil then begin
        frmQR_BallyPriloga:=TfrmQR_BallyPriloga.create(nil);
        Prevedi_formo(12, frmQR_BallyPriloga);
      end;

      frmQR_BallyPriloga.TiskajBallyPrilogo(SQL.FieldByName('RACUN').AsInteger,SQL.FieldByName('ZAP').AsInteger);

    finally
      frmQR_BallyPriloga.Free;
      frmQR_BallyPriloga:=Nil;
    end;

end;

procedure TfrmListaRacunov.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  BitBtn1Click(Self);
end;

procedure TfrmListaRacunov.FormShow(Sender: TObject);
var
  Rac,Zap : LongInt;
begin
  inherited;
  if frmOdjava.ListaRacAktiv AND (SQL.FieldByName('STATUS').AsString = Mirovanje_str) then begin
//    Id := SQL.FieldByName('DOKUMENT').AsString;
    Rac := SQL.FieldByName('RACUN').AsInteger;
    Zap := SQL.FieldByName('ZAP').AsInteger;
    Osvezi;
//    SQL.Locate('DOKUMENT',Id,[]);
    SQL.Locate('RACUN;ZAP',VarArrayOf([Rac,Zap]),[])
  end;

  OmejiIzbor := OmejitevIzbora;

end;

end.

