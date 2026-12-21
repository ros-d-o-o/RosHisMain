unit DialogKiosk;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, StdCtrls, ExtCtrls, System.Diagnostics,ShellAPI, Service1,uServiceProvider,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, vcl.wwdblook, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdlgKiosk = class(TForm)
    Timer1: TTimer;
    Label1: TLabel;
    Button1: TButton;
    Label6: TLabel;
    cbJezikovnaSkupina: TcxLookupComboBox;
    sqlJS: TFDQuery;
    sqlJSJEZIKOVNA_SKUPINA: TFloatField;
    sqlJSNAZIV: TStringField;
    sqlJSISO_OZNAKA: TStringField;
    dsJS: TDataSource;
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    ws: Service1Soap;
    CasCakanja:  TstopWatch;
    KioskDat:GetFileRsTp;
    guidK:Tguid;
    guidstring:string;
    phtmlid:string;
    JS_oznaka : string;

    st : integer;
    param:ArrayOfString;

//    potdatoteke:string;
//    GostprijavaId : string;

  	pZaslonUrl:string;
    pZaslonIme:string;

    procedure btnKioskClick;
    procedure KioskOddajVClick(Sender: TObject);
    procedure KioskRestartClick(Sender: TObject);

  public
    { Public declarations }
    GostNaziv, GostIme : string;
    GostJS : integer;
    ImeDatoteke : string;
    Parametri:Variant;
    procedure ObdelajObrazec(GostId : double; Obrat,Soba : integer);
  end;

var
  dlgKiosk: TdlgKiosk;

implementation

{$R *.dfm}

uses Appglob, Global_params, DataGosti, DataKronologija, DataSQL, Globals,
  DialogGosti;

procedure TdlgKiosk.ObdelajObrazec(GostId : double; Obrat,Soba : integer);

  procedure Element(Labela, Vrednost : string);
  begin
    Inc(st);
    SetLength(param, st);
    param[st-1]:=Labela;
    Inc(st);
    SetLength(param, st);
    param[st-1]:=Vrednost;
  end;

  function OznakaSpol(JS:integer;Spol:string) : string;
  begin
    if Spol='Z' then
      case JS of
        3 :  Result := 'F';
        4 :  Result := 'W';
        5 :  Result := 'F';
        else Result := 'Ž';
      end
    else
      Result := Spol;
  end;


  procedure ObdelajPodatke;
  var
    Iti : integer;
  begin
    st:=0;


        if GostId <> 0 then begin
          dmsql.query('SELECT GOST.NAZIV,GOST.IME,GOST.PRIIMEK,GOST.SPOL, '+
                             'GOST.NAS_ULICA,GOST.NAS_POSTA,GOST.NAS_KRAJ, '+
                             'DRZ.NAZIV DRZAVA, DRZAV.NAZIV DRZAVLJAN, '+
                             'GOST.DAT_ROJSTVA,GOST.KRAJ_ROJSTVA,GOST.TEL,GOST.TEL_GSM,GOST.EMAIL, '+
                             'GOST.TIP_OS_DOK, GOST.ID_OS_DOK as DOKUMENT, '+
                             'GOST.SPOROCILA,GOST.DATUM_OBRAZEC, '+
                             'JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA, DRZ.PRIJ_OBRAZEC '+
                      ' FROM GOST,DRZAVA DRZ, DRZAVA DRZAV, JEZIKOVNA_SKUPINA '+
                      'WHERE DRZ.PRIVZET_JEZIK_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA '+
                       ' AND GOST.DRZAVA_ID = DRZ.DRZAVA_ID '+
                       ' AND GOST.DRZAVLJAN_ID = DRZAV.DRZAVA_ID '+
                       ' AND GOST.GOST_ID='+FloatToStr(GostId),'DBRECEPC');
          if not dmsql.Prazno then begin

            GostJS := dmsql.sql.fieldbyname('JEZIKOVNA_SKUPINA').AsInteger;

//            Element('#Prihod',
//            Element('#Odhod
            Element('#Nastanitev',    TekociNazivObrata);
            Element('#Receptor',      TekociNazivOsebe);
            Element('#Soba',          IntToStr(Soba));

            Element('#Ime',           dmsql.sql.fieldbyname('IME').AsString);
            Element('#Priimek',       dmsql.sql.fieldbyname('PRIIMEK').AsString);

            Element('#Spol',          OznakaSpol(GostJS,dmsql.sql.fieldbyname('SPOL').AsString));

            Element('#DatumRojstva',  DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime));
            Element('#Drzavljanstvo', dmsql.sql.fieldbyname('DRZAVLJAN').AsString);

            Element('#Naslov',        dmsql.sql.fieldbyname('NAS_ULICA').AsString);
            Element('#KrajPostnaSt',  Trim(dmsql.sql.fieldbyname('NAS_POSTA').AsString + ' ' + dmsql.sql.fieldbyname('NAS_KRAJ').AsString));
            Element('#Drzava',        dmsql.sql.fieldbyname('DRZAVA').AsString);

            Element('#VrstaOsDok',    dlgGosti.TIP_OS_DOK.GetComboDisplay(dmsql.sql.fieldbyname('TIP_OS_DOK').AsString));
            Element('#StOsDok',       dmsql.sql.fieldbyname('DOKUMENT').AsString);

            Element('#Email',         dmsql.sql.fieldbyname('EMAIL').AsString);
            Element('#TelefonGSM',  dmsql.sql.fieldbyname('TEL_GSM').AsString);

            dmsql.query('select PRIJAVA.GOST_ID, GOST.NAZIV, GOST.IME, GOST.PRIIMEK, GOST.SPOL, '+
                               'GOST.DAT_ROJSTVA, GOST.KRAJ_ROJSTVA, DRZAVA.NAZIV DRZAVLJAN '+
                        ' from PREMESTITEV, PRIJAVA, GOST, DRZAVA '+
                        'where GOST.DRZAVLJAN_ID = DRZAVA.DRZAVA_ID '+
                         ' and PRIJAVA.GOST_ID = GOST.GOST_ID '+
                         ' and PRIJAVA.GOST_ID <> '+FloatToStr(GostId) +
                         ' and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                         ' and PREMESTITEV.VRSTA_STORITVE = 3 '+
                         ' and PREMESTITEV.PRIJAVLJEN = ''D'''+
                         ' and PREMESTITEV.STATUS = ''A'''+
                         ' and PREMESTITEV.OBRAT_ID = ' + IntToStr(Obrat) +
                         ' and PREMESTITEV.PROSTOR_ID = ' + IntToStr(Soba),'DBRECEPC');
            Iti := 1;
            while (not dmsql.sql.EOF) AND (Iti<=4) do begin

              case Iti of
                1 : begin
                      Element('#OsebaPriimek1',       dmsql.sql.fieldbyname('PRIIMEK').AsString);
                      Element('#OsebaIme1',           dmsql.sql.fieldbyname('IME').AsString);
                      Element('#OsebaSpol1',          OznakaSpol(GostJS,dmsql.sql.fieldbyname('SPOL').AsString));
                      Element('#OsebaDatumRojstva1',  DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime));
                      Element('#OsebaDrzavljanstvo1', dmsql.sql.fieldbyname('DRZAVLJAN').AsString);
                    end;
                2 : begin
                      Element('#OsebaPriimek2',       dmsql.sql.fieldbyname('PRIIMEK').AsString);
                      Element('#OsebaIme2',           dmsql.sql.fieldbyname('IME').AsString);
                      Element('#OsebaSpol2',          OznakaSpol(GostJS,dmsql.sql.fieldbyname('SPOL').AsString));
                      Element('#OsebaDatumRojstva2',  DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime));
                      Element('#OsebaDrzavljanstvo2', dmsql.sql.fieldbyname('DRZAVLJAN').AsString);
                    end;
                3 : begin
                      Element('#OsebaPriimek3',       dmsql.sql.fieldbyname('PRIIMEK').AsString);
                      Element('#OsebaIme3',           dmsql.sql.fieldbyname('IME').AsString);
                      Element('#OsebaSpol3',          OznakaSpol(GostJS,dmsql.sql.fieldbyname('SPOL').AsString));
                      Element('#OsebaDatumRojstva3',  DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime));
                      Element('#OsebaDrzavljanstvo3', dmsql.sql.fieldbyname('DRZAVLJAN').AsString);
                    end;
                4 : begin
                      Element('#OsebaPriimek4',       dmsql.sql.fieldbyname('PRIIMEK').AsString);
                      Element('#OsebaIme4',           dmsql.sql.fieldbyname('IME').AsString);
                      Element('#OsebaSpol4',          OznakaSpol(GostJS,dmsql.sql.fieldbyname('SPOL').AsString));
                      Element('#OsebaDatumRojstva4',  DateToStr(dmsql.sql.fieldbyname('DAT_ROJSTVA').AsDateTime));
                      Element('#OsebaDrzavljanstvo4', dmsql.sql.fieldbyname('DRZAVLJAN').AsString);
                    end;
              end;

              dmsql.SQL.next;
              Inc(Iti);
            end;

            while (Iti<=4) do begin

              case Iti of
                1 : begin
                      Element('#OsebaPriimek1',       '');
                      Element('#OsebaIme1',           '');
                      Element('#OsebaSpol1',          '');
                      Element('#OsebaDatumRojstva1',  '');
                      Element('#OsebaDrzavljanstvo1', '');
                    end;
                2 : begin
                      Element('#OsebaPriimek2',       '');
                      Element('#OsebaIme2',           '');
                      Element('#OsebaSpol2',          '');
                      Element('#OsebaDatumRojstva2',  '');
                      Element('#OsebaDrzavljanstvo2', '');
                    end;
                3 : begin
                      Element('#OsebaPriimek3',       '');
                      Element('#OsebaIme3',           '');
                      Element('#OsebaSpol3',          '');
                      Element('#OsebaDatumRojstva3',  '');
                      Element('#OsebaDrzavljanstvo3', '');
                    end;
                4 : begin
                      Element('#OsebaPriimek4',       '');
                      Element('#OsebaIme4',           '');
                      Element('#OsebaSpol4',          '');
                      Element('#OsebaDatumRojstva4',  '');
                      Element('#OsebaDrzavljanstvo4', '');
                    end;
              end;

              Inc(Iti);
            end;
          end;
        end;
  end;

begin
  Imedatoteke := FPotZaWord+'DOKUMENT\'+Kiosk_Obrazec_prm + FloatToStr(GostId)+'.pdf';

  if GostId <> 0 then
    dmKronologija.gdpr_gost(AppGlob.Uporabnik, GostId, 1, 'HIS', c_gdrp_gost_vpogled);

  if (GostId<>0) AND (Obrat<>0) AND (Soba<>0) then begin
    dmsql.query('select P.PRIJAVA_ID, P.GOST_ID '+
                 ' from PREMESTITEV PR, PRIJAVA P '+
                ' where P.PRIJAVA_ID = PR.PRIJAVA_ID '+
                  ' AND PR.VRSTA_STORITVE = 3 '+
                  ' AND PR.PRIJAVLJEN = ''D'''+
                  ' AND PR.STATUS = ''A'''+
                  ' AND PR.OBRAT_ID = ' + IntToStr(Obrat) +
                  ' AND PR.PROSTOR_ID = ' + IntToStr(Soba) +
                ' order by P.PRIJAVA_ID','DBRECEPC');
    if (not dmsql.Prazno) AND (dmsql.sql.fieldbyname('GOST_ID').AsFloat<>0) AND (dmsql.sql.fieldbyname('GOST_ID').AsFloat<>GostId)then
      GostId := dmsql.sql.fieldbyname('GOST_ID').AsFloat;
  end;


  ObdelajPodatke;

  dlgKiosk.ShowModal;

end;


procedure TdlgKiosk.Button1Click(Sender: TObject);
begin
  btnKioskClick;
end;

procedure TdlgKiosk.cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
begin
  JS_oznaka := sqlJSISO_OZNAKA.AsString;
end;

procedure TdlgKiosk.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  timer1.Enabled:=False;
  CasCakanja.Stop;
end;

procedure TdlgKiosk.FormCreate(Sender: TObject);
begin
  timer1.Enabled:=false;
end;

procedure TdlgKiosk.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : dlgKiosk.Close;
  end;
end;

procedure TdlgKiosk.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TdlgKiosk.FormShow(Sender: TObject);
begin
  sqlJS.Close;
  sqlJS.Active := True;

  if not sqlJS.Locate('JEZIKOVNA_SKUPINA', IntToStr(GostJS)) then
    cbJezikovnaSkupina.ItemIndex := 0
  else
    cbJezikovnaSkupina.EditValue := GostJS;
  JS_oznaka := sqlJSISO_OZNAKA.AsString;

  cbJezikovnaSkupina.SetFocus;

  Button1.Enabled := true;
//  btnKioskClick;
end;

procedure TdlgKiosk.KioskOddajVClick(Sender: TObject);
var
odg:string;
editguid:string;
begin
//if ws=nil then
//   ws:=GetService1Soap;

odg:=uServiceProvider.ClientSvc.Service.KioskAkcija(pZaslonIme,'OddajVprasalnik','' );
//odg:=ws.KioskAkcija(edZaslon.Text,'GoWellcome','' );
if odg='ok' then
  timer1.Enabled:=True;
end;


procedure TdlgKiosk.KioskRestartClick(Sender: TObject);
var
odg:string;
editguid:string;
begin
//if ws=nil then
//   ws:=GetService1Soap;

//odg:=ws.KioskAkcija(edZaslon.Text,'OddajVprasalnik','' );
odg:=uServiceProvider.ClientSvc.Service.KioskAkcija(pZaslonIme,'GoWellcome','' );
if odg='ok' then
  timer1.Enabled:=True;
end;

procedure TdlgKiosk.btnKioskClick; // to je demo klicanje iz nekega mesta
var
  odg:string;
  zaslon : string;
//  param:ArrayOfString;
//  st:integer;
  I : Integer;
begin
  try
//    if ws=nil then
//       ws:=GetService1Soap;

    guidK:=Tguid.NewGuid;
    guidstring:=guidK.ToString.Replace('-','');
    guidstring:=guidstring.Replace('{','');
    guidstring:=guidstring.Replace('}','');

//    phtmlid:='gdpr_sl';
//    phtmlid := 'gdpr_' + LowerCase(JS_oznaka);
    phtmlid := Kiosk_Vzorec_prm + LowerCase(JS_oznaka);


    CasCakanja.Create;
//    CasCakanja.startnew;
    CasCakanja.start;

//  	pZaslonUrl:='https://web.ros.si/ora/r16s/kiosk/?zaslon=igor@debug=1';
//                'http://192.168.2.186/r16s/kiosk/?zaslon=igor&debug=1';
  	pZaslonUrl :=  KioskZaslonUrl_prm;
    pZaslonIme :=  KioskZaslonIme_prm;

(*
parametri v string array :
'#guid' : obvezen na prvem mestu
nato sledi
'#??', 'vrednost za #??'
'#??', 'vrednost za #??'
'#??', 'vrednost za #??'
'#??', 'vrednost za #??'

spodaj primer
'#23', 'marjan' // polje ime
'#24', 'marjan' // polje priimek

*)

//    Imedatoteke:=Dokument+GostprijavaId+'.pdf';
//Imedatoteke:='IzjavaP'+'GostprijavaId'+'.pdf';

    if Recepcija_prm = 'BLED_GHT' then begin

      Inc(st);
      SetLength(param, st);
      param[st-1]:='#guid';
      Inc(st);
      SetLength(param, st);
      param[st-1]:=guidstring;

    end
    else begin
      st:=0;
      Inc(st);
      SetLength(param, st);
      param[st-1]:='#guid';
      Inc(st);
      SetLength(param, st);
      param[st-1]:=guidstring;


      if not VarIsNull(Parametri) then
        for I:=VarArrayLowBound(Parametri,1) to VarArrayHighBound(Parametri,1) do begin
          Inc(st);
          SetLength(param, st);
          param[st-1]:='#'+IntToZeroStr(I+1,2);

          Inc(st);
          SetLength(param, st);
          param[st-1]:=Parametri[I];
        end;
    end;


    odg:=uServiceProvider.ClientSvc.Service.KioskLoadHtml(pZaslonIme,phtmlid, param);
//    odg:=ws.KioskLoadHtml(pZaslonIme,phtmlid,['#guid',guidstring,'#23',GostNaziv,'#24',GostIme] );

    Button1.Enabled := false;
    timer1.Enabled:=True;
  finally
  end;
end;

procedure TdlgKiosk.Timer1Timer(Sender: TObject);
var
fileDS: tfilestream;
i:integer;
begin
  try
    if CasCakanja.ElapsedMilliseconds>90000 then Begin // da se ne "zaciklamo"
        timer1.Enabled:=False;
        CasCakanja.Stop;

      MessageDlg('Potekel je èas za obdelavo dokumenta - ponovi postpek! ' ,mtWarning,[mbOk],0);
      dlgKiosk.Close;
    end;

    KioskDat:=GetFileRsTp.Create;
    KioskDat:=uServiceProvider.ClientSvc.Service.KioskGetFile(guidstring);
    if kioskdat.fault='' then begin
        if kioskdat.File_<> nil then begin
           try
             fileDS := tfilestream.Create(pchar(imedatoteke), fmCreate);
             for I := Low(kioskdat.File_) to High(kioskdat.File_) do
               fileDS.Write(kioskdat.File_[i],1);
           finally
             fileDS.Free;
             timer1.Enabled:=False;
           end;
           ShellAPI.ShellExecute(handle, 'open', pchar(imedatoteke), nil, nil, sw_shownormal); // odpremo dokument z default PDF readerjem
           dlgKiosk.Close;
        end;
    end;
  except
  // javi napako in zapiši v kronologijo
  end;
end;

end.
