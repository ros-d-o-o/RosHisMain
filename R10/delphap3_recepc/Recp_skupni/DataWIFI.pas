unit DataWIFI;

interface

uses
  SysUtils, Classes, Dialogs;

type
  TdmWIFI = class(TDataModule)
  private
    { Private declarations }
    ImeGosta,user,pass,price,valid : string;
    Sedaj : TDateTime;
    procedure TiskajKupon;
  public
    { Public declarations }
    procedure Obdelaj_WIFI_HotSpot(Obrat, P_id, R_id,R_zap, StorId : integer;
                                   ImeG, SobaG, Stor : string;
                                   Kol, Cena : Double;
                                   var WL_id:integer);
    procedure ObdelajInIzpisi_WIFI_HotSpot(Obrat, P_id, R_id,R_zap, StorId : integer;
                                           ImeG, SobaG, Stor : string;
                                           Kol, Cena : Double;
                                           var WL_id:integer);
    procedure Izpisi_WIFI_HotSpot(WL_id:integer; ImeG : string);
    procedure Sprosti_WIFI_HotSpot(WL_id:integer);
  end;

var
  dmWIFI: TdmWIFI;

implementation

uses DataSQL, Appglob, UnitPrevod, Printers, Global_params, FormWIFI_kupon,
  UnitListeREC;

{$R *.dfm}


procedure TdmWIFI.TiskajKupon;
var
  IndexBarKodaTiskalnik : integer;

  procedure PostaviIndexBarKodaTiskalnik;
  var
    I : integer;
  begin
    IndexBarKodaTiskalnik := -1;

    for I := 0 to Printer.Printers.Count-1 do begin
      if Printer.Printers[I] = HotSpotTiskalnik_prm then begin
        IndexBarKodaTiskalnik := I;
        Break;
      end;
    end;
  end;

begin
  PostaviIndexBarKodaTiskalnik;

  try
    frmWIFI_kupon:=TfrmWIFI_kupon.create(nil);

    frmWIFI_kupon.Lnaziv.caption:=NaslovPotrdila_prm;
    //frmWIFI_kupon.LImeG.caption:=OpisPotrdila_prm;
    frmWIFI_kupon.Opomba1.Caption := TekstPotrdila_prm;
    frmWIFI_kupon.Opomba2.Caption := TekstPotrdila2_prm;
    frmWIFI_kupon.Opomba3.Caption := TekstPotrdila3_prm;

    frmWIFI_kupon.LImeG.caption := ImeGosta;
    frmWIFI_kupon.lUN.caption:=user;
    frmWIFI_kupon.lPW.caption:=pass;
    frmWIFI_kupon.lPrice.caption:=price;
    frmWIFI_kupon.lVeljavnost.caption:=valid;
    frmWIFI_kupon.lDate.caption:= FormatDateTime('dd.mm.yyyy hh:nn', Sedaj);


    if IndexBarKodaTiskalnik <> -1 then
      frmWIFI_kupon.qrNalepka.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik;

//    frmWIFI_kupon.qrNalepka.Preview;
    frmWIFI_kupon.qrNalepka.print;
  finally
    frmWIFI_kupon.free;
    frmWIFI_kupon:=nil;
  end;
end;

procedure TdmWIFI.Obdelaj_WIFI_HotSpot(Obrat, P_id, R_id,R_zap, StorId : integer;
                                       ImeG, SobaG, Stor : string;
                                       Kol, Cena : Double;
                                       var WL_id:integer);
var
  OK : boolean;
  Skupina : string;
begin
  WL_id := 0;

  dmsql.query('select distinct substr(USERNAME, 1, instr(USERNAME, '''+HotSpotSeparator_prm+''')-1) SKUPINA, TIME_LIMIT, PRICE from ( '+
              ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                     ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                     ' WIFI_ID '+
                ' from WIFI_KUPON '+
               ' where STATUS=0) '+
               ' where CENA = '+FloatToStr(Cena),'dbRecepc');
  OK := not dmsql.Prazno;

  if OK then
    repeat
      OK := ListaWIFI_HotSpot_Skupin(Cena, Skupina);
    until OK;

  if OK then begin
    dmsql.query('select * from ( '+
                ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                       ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                       ' WIFI_ID '+
                  ' from WIFI_KUPON '+
                 ' where STATUS=0) '+
                 ' where CENA = '+FloatToStr(Cena)+
                   ' and USERNAME like '''+Skupina+'%'''+
                 ' order by USERNAME','dbRecepc');
    OK := not dmsql.Prazno;
  end;

  if OK then begin

    WL_id := dmSQL.sql.fieldbyname('WIFI_ID').AsInteger;
    Sedaj := Now;

    dmSQL.Exec('update WIFI_KUPON set STATUS='+IntToStr(1)+
                                   ', PRIJAVA_ID='+IntToStr(P_id)+
                                   ', RACUN_ID='+IntToStr(R_id)+
                                   ', RACUNA_ZAP='+IntToStr(R_zap)+
                                   ', DATUM='+FormatSQLDateTime(Sedaj)+
               ' where WIFI_ID = '+IntToStr(WL_id), 'dbRecepc');
  end
  else
    MessageDlg(PrevedenTekst('Na razpolago ni nobenega WiFi kupona!'),mtError,[mbOk],0);

end;


procedure TdmWIFI.ObdelajInIzpisi_WIFI_HotSpot(Obrat, P_id, R_id,R_zap, StorId : integer;
                                               ImeG, SobaG, Stor : string;
                                               Kol, Cena : Double;
                                               var WL_id:integer);
var
  OK : boolean;
  Skupina : string;
begin
  WL_id := 0;

  dmsql.query('select distinct substr(USERNAME, 1, instr(USERNAME, '''+HotSpotSeparator_prm+''')-1) SKUPINA, TIME_LIMIT, PRICE from ( '+
              ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                     ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                     ' WIFI_ID '+
                ' from WIFI_KUPON '+
               ' where STATUS=0) '+
               ' where CENA = '+FloatToStr(Cena),'dbRecepc');
  OK := not dmsql.Prazno;

  if OK then
    repeat
      OK := ListaWIFI_HotSpot_Skupin(Cena, Skupina);
    until OK;

  if OK then begin
    dmsql.query('select * from ( '+
                ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                       ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                       ' WIFI_ID '+
                  ' from WIFI_KUPON '+
                 ' where STATUS=0) '+
                 ' where CENA = '+FloatToStr(Cena)+
                   ' and USERNAME like '''+Skupina+'%'''+
                 ' order by USERNAME','dbRecepc');
    OK := not dmsql.Prazno;
  end;

  if OK then begin

    WL_id := dmSQL.sql.fieldbyname('WIFI_ID').AsInteger;

    ImeGosta := ImeG;
    user  := dmSQL.sql.fieldbyname('USERNAME').AsString;
    pass  := dmSQL.sql.fieldbyname('PASSWORD').AsString;
    price := dmSQL.sql.fieldbyname('PRICE').AsString;
    valid := dmSQL.sql.fieldbyname('TIME_LIMIT').AsString;
    Sedaj := Now;

    dmSQL.Exec('update WIFI_KUPON set STATUS='+IntToStr(1)+
                                   ', PRIJAVA_ID='+IntToStr(P_id)+
                                   ', RACUN_ID='+IntToStr(R_id)+
                                   ', RACUNA_ZAP='+IntToStr(R_zap)+
                                   ', DATUM='+FormatSQLDateTime(Sedaj)+
               ' where WIFI_ID = '+IntToStr(WL_id), 'dbRecepc');

    TiskajKupon;
  end
  else
    MessageDlg(PrevedenTekst('Na razpolago ni nobenega WiFi kupona!'),mtError,[mbOk],0);

end;

procedure TdmWIFI.Izpisi_WIFI_HotSpot(WL_id:integer; ImeG : string);
begin
  dmsql.query('select * from ( '+
              ' select USERNAME, PASSWORD, TIME_LIMIT, PRICE, '+
                     ' case when Upper(Trim(PRICE))=''FREE'' then 0 else To_number(Trim(Replace(PRICE,''€'',''''))) end CENA, '+
                     ' WIFI_ID, DATUM '+
                ' from WIFI_KUPON '+
               ' where STATUS<>0) '+
               ' where WIFI_ID = '+IntToStr(WL_id),'dbRecepc');
  if not dmsql.Prazno then begin

    ImeGosta := ImeG;
    user  := dmSQL.sql.fieldbyname('USERNAME').AsString;
    pass  := dmSQL.sql.fieldbyname('PASSWORD').AsString;
    price := dmSQL.sql.fieldbyname('PRICE').AsString;
    valid := dmSQL.sql.fieldbyname('TIME_LIMIT').AsString;
    Sedaj := dmSQL.sql.fieldbyname('DATUM').AsDateTime;

    TiskajKupon;
  end;
end;

procedure TdmWIFI.Sprosti_WIFI_HotSpot(WL_id:integer);
begin
  dmSQL.Exec('update WIFI_KUPON set STATUS='+IntToStr(0)+
                                 ', PRIJAVA_ID='+IntToStr(0)+
                                 ', RACUN_ID='+IntToStr(0)+
                                 ', RACUNA_ZAP='+IntToStr(0)+
                                 ', DATUM=null'+
             ' where WIFI_ID = '+IntToStr(WL_id), 'dbRecepc');
end;

end.
