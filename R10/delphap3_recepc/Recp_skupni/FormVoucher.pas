unit FormVoucher;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, psReportQuick, DB, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmVocher = class(TForm)
    qrListek: TQuickRep;
    QRBand1: TQRBand;
    LAI: TQRLabel;
    sqlListek: TFDQuery;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    sqlListek_All: TFDQuery;
    PageHeaderBand1: TQRBand;
    LNaslov: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel1: TQRLabel;
    sqlListek_skup: TFDQuery;
    sqlListek_AllID: TFloatField;
    sqlListek_AllIME_NOSILCA: TStringField;
    sqlListek_AllBIV_VS: TFloatField;
    sqlListek_AllBIV_ID: TFloatField;
    sqlListek_AllNAZIV_PAKETA: TStringField;
    sqlListek_AllDAT_OD: TDateTimeField;
    sqlListek_AllDAT_DO: TDateTimeField;
    sqlListek_AllVELJA: TDateTimeField;
    sqlListek_AllSTOR_VS: TFloatField;
    sqlListek_AllSTOR_ID: TFloatField;
    sqlListek_AllNAZIV_STORITVE: TStringField;
    sqlListek_AllOPIS_STORITVE: TStringField;
    sqlListek_AllBC_1: TStringField;
    sqlListek_AllBC_2: TStringField;
    QRDBText1: TQRDBText;
    sqlListek_AllKOL: TFloatField;
    QRLabel6: TQRLabel;
    OpisGlava_1: TQRLabel;
    OpisGlava_2: TQRLabel;
    OpisGlava_3: TQRLabel;
    OpisGlava_4: TQRLabel;
    lblE_mail: TQRLabel;
    ZiroRac: TQRLabel;
    DavcStev: TQRLabel;
    QRShape1: TQRShape;
    sqlListek_soba: TFDQuery;
    Slika1: TQRImage;
    Slika2: TQRImage;
    QRLabel9: TQRLabel;
    sqlListek_AllPOPUST: TStringField;
    procedure qrListekBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure LNaslovPrint(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Tiskaj_Listke(P_id : integer; Status : string);
    procedure Tiskaj_Listke_Skup(P_id,S_id : integer; Status : string);
  end;

var
  frmVocher: TfrmVocher;

implementation

uses
  Printers, Global_params, DataAIOsnovaSeqRCP, DataKronologija, Appglob, 
  Globals, DataSQL, RecpGlob;

{$R *.dfm}

procedure TfrmVocher.Tiskaj_Listke(P_id : integer; Status : string);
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
  sqlListek_All.Close;
  sqlListek_All.SQL.Text := sqlListek.SQL.Text;
  sqlListek_All.paramByName('P_ID').AsInteger:=P_id;
  sqlListek_All.paramByName('Status').AsString:=Status;
  sqlListek_All.paramByName('JS').AsInteger:=ListekJS_prm;
  sqlListek_All.Open;

  if (not (sqlListek_All.Eof AND sqlListek_All.Bof)) AND
     (MessageDlg('Potrditev tiskanja voucherja? ',mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

  {  PostaviIndexBarKodaTiskalnik;

    if IndexBarKodaTiskalnik <> -1 then
      frmVocher.qrListek.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik; }

    {if ListekGlava_prm <> '' then
      LNaslov.Caption := ListekGlava_prm;}


      frmVocher.qrListek.Preview;
    //  frmVocher.qrListek.Print;


  end;

end;

procedure TfrmVocher.Tiskaj_Listke_Skup(P_id,S_id : integer; Status : string);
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
  sqlListek_All.Close;
  if P_id=0 then begin
    sqlListek_All.SQL.Text := sqlListek_Soba.SQL.Text;
    sqlListek_All.paramByName('P_ID').AsInteger:=S_id;
  end
  else begin
    sqlListek_All.SQL.Text := sqlListek_Skup.SQL.Text;
    sqlListek_All.paramByName('P_ID').AsInteger:=P_id;
  end;
  sqlListek_All.paramByName('Status').AsString:=Status;
  sqlListek_All.paramByName('JS').AsInteger:=ListekJS_prm;
  sqlListek_All.Open;

  if (not (sqlListek_All.Eof AND sqlListek_All.Bof)) AND
     (MessageDlg('Potrditev tiskanja voucherja? ',mtConfirmation,[mbYes,mbNo],0)=mrYes) then begin

  {  PostaviIndexBarKodaTiskalnik;

    if IndexBarKodaTiskalnik <> -1 then
      frmVocher.qrListek.PrinterSettings.PrinterIndex := IndexBarKodaTiskalnik; }

    {if ListekGlava_prm <> '' then
      LNaslov.Caption := ListekGlava_prm;}


     if PreviewVoucher_prm then
       frmVocher.qrListek.Preview
     else
       frmVocher.qrListek.Print;

  end;

end;


procedure TfrmVocher.FormCreate(Sender: TObject);

  procedure DolociOpisGlave;
  begin
    try
      if (OpisGlava_1_prm <> '') OR (OpisGlava_2_prm <> '') then begin
        OpisGlava_1.Caption := OpisGlava_1_prm;
        OpisGlava_2.Caption := OpisGlava_2_prm;
        OpisGlava_3.Caption := OpisGlava_3_prm;
        OpisGlava_4.Caption := OpisGlava_4_prm;
      end
      else if Recepcija_prm = 'LARIX' then begin
        OpisGlava_1.Caption := '';
        OpisGlava_2.Caption := 'HIT Alpinea, Družba za turizem, d.d.';
        OpisGlava_3.Caption := 'Borovška 99, 4280 Kranjska Gora';
        OpisGlava_4.Caption := 'S L O V E N I J A';
      end
      else begin
        dmSQL.Query('select NAZIV1,NAZIV2,NAZIV3,NAZIV4 '+
                    'from INI_PRINTER', 'dbRecepc');

        if not dmSQL.SQL.Eof then begin
          OpisGlava_1.Caption := dmSQL.SQL.FieldByName('NAZIV1').AsString;
          OpisGlava_2.Caption := dmSQL.SQL.FieldByName('NAZIV2').AsString;
          OpisGlava_3.Caption := dmSQL.SQL.FieldByName('NAZIV3').AsString;
          OpisGlava_4.Caption := dmSQL.SQL.FieldByName('NAZIV4').AsString;
        end;
      end;
      OpisGlava_1.Enabled := true;
      OpisGlava_2.Enabled := true;
      OpisGlava_3.Enabled := true;
      OpisGlava_4.Enabled := true;
    except
    end;
  end;

begin

  OpisGlava_1.Enabled := false;
  OpisGlava_2.Enabled := false;
  OpisGlava_3.Enabled := false;
  OpisGlava_4.Enabled := false;
  ZiroRac.Enabled := false;
  DavcStev.Enabled := false;
  lblE_mail.Enabled := false;

  if OpisGlava_prm then
    DolociOpisGlave;

  if TRR_prm<>'' then begin
    ZiroRac.Caption := TRR_prm;
    ZiroRac.Enabled := true;
  end;

  if IDST_prm<>'' then begin
    DavcStev.Caption := IDST_prm;
    DavcStev.Enabled := true;
  end;

  if EMAIL_prm<>'' then begin
    lblE_mail.Caption := EMAIL_prm;
    lblE_mail.Enabled := true;
  end;


  if TopMargin_prm <> 0 then
    qrListek.Page.TopMargin := TopMargin_prm;

  if LeftMargin_prm <> 0 then
    qrListek.Page.LeftMargin := LeftMargin_prm;

  if BottomMargin_prm <> 0 then
    qrListek.Page.BottomMargin := BottomMargin_prm; {115;}


  slika1.Enabled := False;
  slika2.Enabled := False;

// slika na raèunu
  if (GSlikaZaRacun <> '') and (FileExists(GSlikaZaRacun)) then begin
    slika1.Top   := GSlikaRacTop;
    slika1.Left  := GSlikaRacLevo;
    Slika1.Width := GSlikaRacWidth;
    Slika1.Height:= GSlikaRacHeight;
    slika1.Picture.LoadFromFile(GSlikaZaRacun);
    slika1.enabled := True;
  end;

// slika na raèunu 2
  if (GSlikaZaRacun2 <> '') and (FileExists(GSlikaZaRacun2)) then begin
    slika2.Top   := GSlikaRacTop2;
    slika2.Left  := GSlikaRacLevo2;
    Slika2.Width := GSlikaRacWidth2;
    Slika2.Height:= GSlikaRacHeight2;
    slika2.Picture.LoadFromFile(GSlikaZaRacun2);
    slika2.enabled := True;
    slika2.SendToBack;
  end;

end;

procedure TfrmVocher.LNaslovPrint(sender: TObject; var Value: string);
begin
  Value := NazivObrata(TekociObrat);
end;

procedure TfrmVocher.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Stavek : string;
begin
  LAI.Caption := IntToStr(dmAIOsnovaSeqRCP.NovaSifra('VOUCHER_'+IntToStr(sqlListek_AllSTOR_VS.AsInteger)+'_'+IntToStr(sqlListek_AllSTOR_ID.AsInteger)+'_ID'));

  Stavek := 'IZPIS VOUCHER: '+ sqlListek_AllIME_NOSILCA.AsString +
                      ' No: '+ LAI.Caption + ' ' + sqlListek_AllNAZIV_STORITVE.AsString +
                    ' velja '+ FormatDateTime('dd.mm.yyyy',sqlListek_AllDAT_OD.AsDateTime)+'-'+FormatDateTime('dd.mm.yyyy',sqlListek_AllDAT_DO.AsDateTime);
  dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now, Stavek);

end;

procedure TfrmVocher.qrListekBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
{  qrNalepka.Page.Width := 84.93;
  qrNalepka.Page.Length := 169.86;
  qrNalepka.Page.Orientation :=}
end;

end.
