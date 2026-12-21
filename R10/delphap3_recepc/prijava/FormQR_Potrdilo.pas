{ QuickReport list template }

unit FormQR_Potrdilo;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Qrctrls, quickrpt, DB, ExtCtrls,XSBuiltIns;

type
  Tinit = procedure(Servisloc, geslo: ShortString);
  Tcreateuser = function(soba: String; var user, pass: ShortString;
    profil: ShortString): boolean;
  Tdeleteuser = function(username: ShortString): boolean;
  Tcreatevoucheruser = function(username, profil: ShortString): boolean;
  TresetUserAccount = function(username: ShortString): boolean;
  Tcreatevoucher = procedure(tip: ShortString; var username, pass: ShortString;
    var serial: Integer);
  Tdeletevoucher = function(serial: Integer): boolean;
  Tgetusage = function(serial: Integer): integer;
  Tgetprofiles = function: ShortString;

type
  TQR_Potrdilo = class(TQuickRep)
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    Naslov: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    ImeGosta: TQRLabel;
    SobaGosta: TQRLabel;
    DatumStart: TQRLabel;
    HDC: TQRLabel;
    QRLabel5: TQRLabel;
    ImeStoritve: TQRLabel;
    Koliko: TQRLabel;
    Cena: TQRLabel;
    Valuta: TQRLabel;
    Hotel: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    DatumIzpisa: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape1: TQRShape;
    QRLabel11: TQRLabel;
    Opomba: TQRLabel;
    Vred: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    Passw: TQRLabel;
    procedure QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QR_SporocilaNeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
    FPrvic : Boolean;
    ID_oper : byte;
  public
    { Public declarations }
  end;

var
  QR_Potrdilo: TQR_Potrdilo;

  procedure TiskajKarticoPotrdilo(ID : byte; Obrat,P_id,R_id, StorId:integer;
                                  ImeG, SobaG, Stor, Kol,Cen,Znes,Val, HC,Opom : string;
                                  Start : TDateTime; var WL_id:integer);
  procedure BrisiWlan(WL_id : integer);
  function KoriscenWlan(WL_id, cas : integer) : boolean;

implementation

uses
  UnitListeREC, Globals, Global_params, DataSQL, DataKronologija, AppGlob, Service1,uServiceProvider, UnitPrevod;

{$R *.DFM}

procedure BrisiWlan(WL_id : integer);
var
  nit: Thandle;
  init: Tinit;
  d: Tdeletevoucher;
begin
  nit := LoadLibrary('NWS.DLL');

  if nit > 0 then begin
    @init := GetProcAddress(nit, 'init');
    @d := GetProcAddress(nit, 'deletevoucher');
    init(WLAN_ServisLoc_prm, WLAN_ServisGeslo_prm);

    d(WL_id);

    freelibrary(nit);
  end;
end;

function KoriscenWlan(WL_id, cas : integer) : boolean;
var
  nit: Thandle;
  init: Tinit;
  v: Tgetusage;
  vred : integer;
begin
  nit := LoadLibrary('NWS.DLL');

  if nit > 0 then begin
    @init := GetProcAddress(nit, 'init');
    @v := GetProcAddress(nit, 'getusage');
    init(WLAN_ServisLoc_prm, WLAN_ServisGeslo_prm);

    vred := v(WL_id);
    result := {(vred<>0) and} (vred<>cas);

    freelibrary(nit);
  end;
end;

procedure TiskajKarticoPotrdilo(ID : byte; Obrat,P_id,R_id, StorId:integer;
                                ImeG, SobaG, Stor, Kol,Cen,Znes,Val, HC,Opom : string;
                                Start : TDateTime; var WL_id:integer);
var
  WL_koda, WL_user,WL_pass : string;

  procedure ZapisiWireless;
  const
//    Chars = '123456789ABCDEFGHJKLMNPQRSTUVWXYZ!?/*+-';
    Stevilke = '123456789';
    Crke = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
//    Crke = 'abcdefghjklmnopqrstuvwxyz';
  var
    S: string;
    i, N: integer;
  begin
    Randomize;
    WL_koda := '';
    for i := 1 to 5 do begin
      N := Random(Length(Crke)) + 1;
      WL_koda := WL_koda + Crke[N];
    end;
    WL_koda := WL_koda + Stevilke[Random(Length(Stevilke)) + 1];

    try
      dmsql.Exec('INSERT INTO WIRELESS '+
                  '(OBRAT_ID, STORITEV_ID, NAZIV, DATUM, GESLO) values '+
                  '('+IntToStr(Obrat)+','+
                      IntToStr(StorId)+','+
                      ''''+Stor+''','+
                      FormatSQLDateTime(Now)+','+
                      ''''+WL_koda+''')','dbRecepc');
    except
    end;
  end;


  procedure ZapisiWirelessDLL;
  var
    nit: Thandle;
    init: Tinit;
    u: Tcreateuser;
    vs: Tcreatevoucheruser;
    v: Tcreatevoucher;
    user, pass, prof: ShortString;
    ser: Integer;
    profil_1, profil_2 : ShortString;
  begin
    profil_1 := 'Default';
    profil_2 := 'Default';

    dmsql.query('select CAS_NORM, VEZNASIFRA_ID from STORITEV where VRSTA_STORITVE=5 and STORITEV_ID='+IntToStr(StorId),'dbRecepc');
    if not dmsql.Prazno then begin
      profil_1 := dmSQL.sql.fieldbyname('CAS_NORM').AsString;
      profil_2 := dmSQL.sql.fieldbyname('VEZNASIFRA_ID').AsString;
    end;

    nit := LoadLibrary('NWS.DLL');

    if nit > 0 then
    begin
      @init := GetProcAddress(nit, 'init');
      @u := GetProcAddress(nit, 'createuser');
      @vs := GetProcAddress(nit, 'createvoucheruser');
      @v := GetProcAddress(nit, 'createvoucher');
      init(WLAN_ServisLoc_prm, WLAN_ServisGeslo_prm);

      if true {SobaG = '0'} then begin
        v(profil_2, user, pass, ser);
        WL_koda := user+' / '+pass;
        WL_user := user;
        WL_pass := pass;
        WL_id := ser;
      end
      else begin
        if u(SobaG, user, pass, profil_2) then begin
          WL_koda := user+' / '+pass;
          WL_user := user;
          WL_pass := pass;

          if vs(user, profil_2) then begin
          end;
        end;
      end;

      freelibrary(nit);
    end;
  end;

  procedure ZapisiWirelessAlternet;
  var
    Fodgovor : gspot;
    OK : boolean;
    Datum : TXSDateTime;
  begin
    try


      OK := false;
      repeat
        Datum := TXSDateTime.Create;
        Datum.AsDateTime := Date+7;
        {if Start<=Date then
          Datum.AsDateTime := Date+7
        else
          Datum.AsDateTime := Start;}
//        Fodgovor:=GetService1Soap.AlternetCreate(SobaG, Datum);
        Fodgovor:=uServiceProvider.ClientSvc.Service.AlternetCreate(SobaG, Datum);
        if Fodgovor.error='0' then begin
          WL_user := Fodgovor.user.username;
          WL_pass := Fodgovor.user.password;
          WL_id := 1;
          OK := true;
        end;

        if not OK then
          OK := MessageDlg(PrevedenTekst('Pri povezavi je prišlo do napake! ')+Fodgovor.errortxt+#13#13+
                           PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
      until OK;

    finally

      Fodgovor.Free;
      Datum.Free;
    end;

  end;

begin
  with QR_Potrdilo do begin
    ID_oper := ID;
    WL_id := 0;

    if ID_oper = 1 then begin


      if WLAN_DLL_prm then
        ZapisiWirelessDLL
      else if WLAN_Alternet_prm then
        ZapisiWirelessAlternet
      else
        ZapisiWireless;

      if R_id = 0 then
        dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                            'IZPIS POTRDILA         -P:'+IntToStr(P_id)+
                            ' -'+ImeG+' -S:'+Stor+
                            ' -Koda:'+WL_koda)
      else
        dmKronologija.VpisiKronologijo(Tekociobrat,Tekocaoseba,now,
                            'IZPIS POTRDILA         -R:'+IntToStr(R_id)+
                            ' -P:'+IntToStr(P_id)+
                            ' -'+ImeG+' -S:'+Stor+
                            ' -Koda:'+WL_koda)

    end;

    if ID_oper = 1 then begin
      Naslov.Caption := NaslovPotrdila_prm;
      QRLabel8.Caption := OpisPotrdila_prm;
    end;

    Hotel.Caption := NazivSTR_MEST(Obrat);

    ImeGosta.Caption := ImeG;
    SobaGosta.Caption := SobaG;

    ImeStoritve.Caption := Stor;
    Koliko.Caption := Kol;
    Cena.Caption := Cen;
    Vred.Caption := Znes;
    Valuta.Caption := Val;

    if ID_oper = 1 then begin

      if WLAN_DLL_prm OR WLAN_Alternet_prm then begin
        QRLabel1.Caption := 'User';
        DatumStart.Caption := WL_user;

        Passw.Caption := WL_pass;
        QRLabel13.Enabled := true;

        Opomba.Caption := TekstPotrdila_prm;
        Opomba.Enabled := true;
      end
      else begin
        QRLabel1.Caption := 'Koda';
        DatumStart.Caption := WL_koda;

        QRLabel13.Enabled := false;
        Passw.Enabled := false;
        Opomba.Enabled := false
      end;

      QRLabel5.Enabled := false;
      HDC.Enabled := false;
    end
    else begin
      {DatumStart.Caption := DlgDodajStoritev.edtDatStart.Text;}
      DatumStart.Caption := FormatDateTime('dd.mm.yyyy hh:nn',Start);
      HDC.Caption := HC;

      QRLabel13.Enabled := false;
      Passw.Enabled := false;
      Opomba.Caption := Opom;
    end;

    DatumIzpisa.Caption := FormatDateTime('dd.mm.yyyy hh:nn',Now);


    try
      Preview;

    except
      QRPrinter.Free;
      QRPrinter := nil;
    end;
  end;
end;

procedure TQR_Potrdilo.QR_SporocilaBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  FPrvic := true;
end;

procedure TQR_Potrdilo.QR_SporocilaNeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := FPrvic;
  FPrvic := False;
end;

end.
