unit DialogRezerv_dok;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,  cxContainer, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBExtLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Generics.Collections, cxCustomListBox,
  cxListBox, FireDAC.Stan.Async, FireDAC.DApt, FormHtmlEditor, cxCheckBox, cxDBLookupComboBox, Vcl.ComCtrls, StrUtils, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, cxImage, System.UITypes, dxScrollbarAnnotations;

type

  // Razred za shranjevanje podatkov o datotekah
  TDatoteke = class
    Naziv: string;
    CeliNaziv: string;
  end;

  // Razred za shranjevanje podatkov o pošiljateljih
  TPosiljatelj = class
    Naziv: string;
    Email: string;
  end;

  TdlgRezerv_dok = class(TForm)
    Pošiljatelj: TLabel;
    edPosiljatelj: TEdit;
    Label1: TLabel;
    edPrejmnik: TEdit;
    Label2: TLabel;
    edZadeva: TEdit;
    pnlInfo: TPanel;
    pnlBody: TPanel;
    pnlButtons: TPanel;
    btOK: TButton;
    btCancel: TButton;
    pnlPriloge: TPanel;
    grdPriloge_tv: TcxGridDBTableView;
    grdPriloge_lv: TcxGridLevel;
    grdPriloge: TcxGrid;
    grdExtDok: TcxGrid;
    grdExtDok_tv: TcxGridDBTableView;
    grdExtDok_lv: TcxGridLevel;
    cbVzorecSporocila: TcxExtLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    cbVerzija: TcxComboBox;
    ViewRepos: TcxGridViewRepository;
    TvVzorci: TcxGridDBTableView;
    grdVzorci: TcxGrid;
    grdVzorciDok_tv: TcxGridDBTableView;
    grdVzorciDok_lv: TcxGridLevel;
    pnlInfoPredloge: TPanel;
    pnlInfoPodatki: TPanel;
    Label5: TLabel;
    edReplayTo: TEdit;
    pnlPrilogeNaslov: TPanel;
    pnlInfoPriloge: TPanel;
    pnlVerzija: TPanel;
    grdVzorciSpo_tv: TcxGridDBTableView;
    sqlWork: TFDQuery;
    pnlInfoDokumenti: TPanel;
    grdDokumenti: TcxGrid;
    grdDokumenti_tv: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    grdDokumenti_lv: TcxGridLevel;
    grdDokumenti_tvDOKUMENT_AI: TcxGridDBColumn;
    grdDokumenti_tvTIP_DOKUMENT: TcxGridDBColumn;
    grdDokumenti_tvPOT_DOKUMENT: TcxGridDBColumn;
    Panel1: TPanel;
    TvVzorciNAZIV: TcxGridDBColumn;
    cbDokAktualni: TcxCheckBox;
    grdPriloge_tvREZERV_POSILJ_DOK_ID: TcxGridDBColumn;
    grdPriloge_tvDOKUMENT_ID: TcxGridDBColumn;
    grdPriloge_tvPOT_DOKUMENT: TcxGridDBColumn;
    pnlInfoPodatkiVzorec: TPanel;
    pnlInfoPodatkiOstalo: TPanel;
    Label6: TLabel;
    cbJezikovnaSkupina: TcxLookupComboBox;
    pnlJezik: TPanel;
    TvVzorciREZERV_DOK_VZOREC_AI: TcxGridDBColumn;
    grdPriloge_tvVRSTA_DOKUMENTA_NAZIV: TcxGridDBColumn;
    grdExtDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn;
    grdExtDok_tvNAZIV: TcxGridDBColumn;
    grdExtDok_tvPOT_DOKUMENT: TcxGridDBColumn;
    grdVzorciDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn;
    grdVzorciDok_tvNAZIV: TcxGridDBColumn;
    grdVzorciDok_tvPOT_DOKUMENT: TcxGridDBColumn;
    pnlMiddle: TPanel;
    grdVzorciDok_tvISO_OZNAKA: TcxGridDBColumn;
    cbPosiljatelj: TcxComboBox;
    edPosiljateljNaziv: TEdit;
    Button1: TButton;
    grdDokumenti_tvTIP_DOKUMENT_NAZIV: TcxGridDBColumn;
    grdPriloge_tvICON: TcxGridDBColumn;
    cbVerzijaEmail: TcxComboBox;
    Label7: TLabel;
    pnlVerzijaEmail: TPanel;
    edSkp: TEdit;
    Label8: TLabel;
    pnlKongres: TPanel;
    Label9: TLabel;
    cbKongres: TComboBox;
    Label10: TLabel;
    cbPlacnik: TcxLookupComboBox;
    pnlPlacnik: TPanel;
    pnlPlacnikMovable: TPanel;
    procedure FormShow(Sender: TObject);
    procedure cbVzorecSporocilaPropertiesChange(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure grdVzorciDok_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cbVerzijaPropertiesChange(Sender: TObject);
    procedure cbDokAktualniPropertiesChange(Sender: TObject);
    procedure cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
    procedure grdPriloge_tvDblClick(Sender: TObject);
    procedure btKonverzijaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
//    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumenti: TStringList);
//    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumenti: TStringList; pTipPosiljanja: Byte);
//    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer; pShowMessages: Boolean);

//    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer); overload;
    procedure grdPriloge_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cbVerzijaEmailPropertiesChange(Sender: TObject);
    procedure cbKongresChange(Sender: TObject);
    procedure cbPlanikPropertiesChange(Sender: TObject);
    procedure btCancelClick(Sender: TObject);
  private
    { Private declarations }
//    function VrniDir(const Predpona,Pripona,Pot:string):TObjectList<TDatoteke>;
    procedure PodajNaborVerzij;
//    procedure KonvertirajInPrikaziVzorec(pVzorec: string; var pHtml: WideString; var pDokumentNaziv: string; var pCurrVerzija);
    procedure KonvertirajPredlogoDokumentaInPrikaziDokument();
    procedure KonvertirajPredlogoSporocilaInPrikaziSporocilo();
    procedure KonvertirajHtmlDokumentaInPrikaziDokument();
    procedure PripraviVzorce;
    procedure ResetirajHtmlEditor;
//    procedure PripraviEmailNaslove;
    var htmlEditorLocal: TfrmHtmlEditor;
//        listPosiljatelji: TObjectList<TPosiljatelj>;
        zavihekEdit, zavihekPreview: Boolean;
//    procedure VrniPosiljateljEmail (var pEmail, pNaziv: string);
//    procedure VrniReplyToEmail (var pEmail, pNaziv: string);
    function CleanDelphiLineBreaks (pString: WideString): WideString;
    function ConvertDelphiLineBreaksToHTML (pString: WideString): WideString;
//        posiljateljEmail: string;
//        posiljateljNaziv: string;
    function VstaviIzbraniDokumentVTeloMaila(pHtml: WideString): WideString;

  public
    { Public declarations }
    procedure PripraviHTMLPreview(pHtml: WideString; pAlowEdit: Boolean);
    procedure PripraviPDFPreview(pPDFstream: TStream);
//    function PosljiEmailDokumentacije(pRezervPopsiljDokAI: Integer; pAsk: Boolean): Boolean;
    function PosljiEmailDokumentacije(pRezervPopsiljDokAI: Integer; pAsk: Boolean; pPosiljateljNaziv: string): Boolean;
    function PreveriPotDatoteke(pFilePath: string): string;
//    procedure DodajPredIzbraniDokument (pNazivDokumenta);
    procedure CMD_KreirajInPosljiDokument(pPredlogaDokAi, pPredlogaEmailAi: Integer; pSenderEml, pReplyToEml: string; pUserId, pStatusId: Integer);
    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer; pShowMessages: Boolean; pSenderEml, pReplyToEml: string; pPogId: Integer; pVirDokLoc: Integer); overload;
    procedure HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer; pShowMessages: Boolean; pSenderEml, pReplyToEml: string; pPogId: Integer; pVirDokLoc: Integer; pKongresId: Integer); overload;

    var
      // TipOkna:
      //0 = Priprava dokumenta,
      //1 = Pošiljanje maila z dokumentacijo,
      //2 = Vpogled poslanega,
      //3 = HTML Predogled,
      //4 = Urejanje dokumenta
      TipOkna: Byte;

      RezId: Integer;
      PogId: Integer;
      NapotId : Integer;
      PogMiceGlId: Integer;
      PogMicePlacnikId: Integer;

      Predpona: string;
      DokumentNaziv: string;
      VrstaPredloge, TipPredloge, TrenutniObrat: Integer;
      TipPosiljanja: Byte;
      PrivzetaJS: Integer;
      PredIzbraniDokumenti: TStringList;
      // pVirDok:
      //1 = Rezervacija dokument
      //3 = Pogodba MICE dokument
      pVirDok: Integer;
//      GostID: Integer;
//      PrivzetiJezikCeJSNeObstaja: Byte;
  end;

  type
    TcxViewInfoAcess = class(TcxGridTableDataCellViewInfo);
    TcxPainterAccess = class(TcxGridTableDataCellPainter);

var
  dlgRezerv_dok: TdlgRezerv_dok;
  isLoadState: Boolean;

implementation

{$R *.dfm}

uses Appglob, DataSQL, Global_params, DataRezervacije, FormStylesRcp, DataDolocila, ShellApi, DataKronologija,
     SMTP, DataRezervDokumenti, StrFunc, UnitPosiljDok; //, DataMICE;

//function TdlgRezerv_dok.VrniDir(const Predpona,Pripona,Pot:string):TObjectList<TDatoteke>;
//var
//  SearchRec : TSearchRec;
//  Found     : Integer;
//  Ime       : string;
//  ImeSPripono: string;
//  IL,L      : Integer;
//  Ustreza   : Boolean;
//  dat: TDatoteke;
//begin
////  Result := TStringList.Create;
//  Result := TObjectList<TDatoteke>.Create();
//  Found := FindFirst(Pot, faAnyFile, SearchRec);
//  while Found = 0 do
//  begin
//    Ustreza := True;
//    Ime := UpperCase(SearchRec.FindData.cFileName);
//    IL  := Length(Ime);
//    L := Length(Predpona);
//    if (L>0) and (L<IL) then
//      begin
//        Ustreza := System.Copy(Ime,1,L)=Predpona;
//        if Ustreza then
//          Ime := System.Copy(Ime,L+1,999);
//      end;
//    IL  := Length(Ime);
//    L := Length(Pripona);
//    if Ustreza and (L>0) and (L<IL) then
//      begin
//        Ustreza := System.Copy(Ime,IL-L+1,L)=Pripona;
//        if Ustreza then
//        begin
//          ImeSPripono := Ime;
//          Ime := System.Copy(Ime,1,IL-L);
//        end;
//      end;
//    if (Ime = '.') or (Ime = '..') then Ustreza := False;
//    if Ustreza then
//    begin
////      Result.Add(ExtractFileName(Ime));
//      dat := TDatoteke.Create;
//      dat.Naziv := ExtractFileName(Ime);
//      dat.CeliNaziv := ExtractFileName(ImeSPripono);
//      Result.Add(dat);
//    end;
//    Found := FindNext(SearchRec);
//  end;
//  FindClose(SearchRec);
//end;

// Procedura je namenjena pošiljanju kreiranju in pošiljanju dokumentacije vsem rzervacijam,
// ki imajo nastavljeno AUTO_PONUDBA=1 in še niso poslane AUTO_PONUDBA_POSLANO = NULL
procedure TdlgRezerv_dok.CMD_KreirajInPosljiDokument(pPredlogaDokAi, pPredlogaEmailAi: Integer; pSenderEml, pReplyToEml: string; pUserId, pStatusId: Integer);
var
  html, email_content: WideString;
  rezId, docID, i, Iti, jezikSkDok, jezijSkEml, tipPred: Integer;
  imeDokPos, imeDok, Verzija, currVer, jezik_iso, v, predp, senderEml, replyToEml: string;
  flgOK: Boolean;
  dokHTML, emlHTML: WideString;
  dokumentiIdList: TStringList;
  rezSQL: TFDQuery;
begin

  senderEml := pSenderEml;
  replyToEml := pReplyToEml;

  //Kontrola èe obstajata ob predlogi in sta pravega tipa
  sqlWork.Close;
  sqlWork.SQL.Text := 'SELECT REZERV_DOK_PREDLOGA_AI, NASLOV_SENDER, NASLOV_REPLYTO FROM REZERV_DOK_PREDLOGA WHERE (REZERV_DOK_PREDLOGA_AI = :pPredlogaEmailAi AND VRSTA_PREDLOGE = 2)';
  sqlWork.ParamByName('pPredlogaEmailAi').AsInteger := pPredlogaEmailAi;
  sqlWork.Active := True;
  if sqlWork.RecordCount <> 1 then
  begin
    dmKronologija.VpisiKronologijo(TrenutniObrat,
                                     AppGlob.Uporabnik, Now,
                                     'CMD APP NAPAÈEN PARAMETER: pPredlogaEmailAi=' + IntToStr(pPredlogaEmailAi));
    Exit;
  end else
  begin
//    // Èe pošiljatel in replyto email ni podan ga poberi iz predloge èe je uporbnik ROS
//    if pUserId = 9999 then
//    begin
//      if senderEml = '' then senderEml := sqlWork.FieldByName('NASLOV_SENDER').AsString;
//      if replyToEml = '' then replyToEml := sqlWork.FieldByName('NASLOV_REPLYTO').AsString;
//    end;
  end;

  sqlWork.Close;
  sqlWork.SQL.Text := 'SELECT REZERV_DOK_PREDLOGA_AI FROM REZERV_DOK_PREDLOGA WHERE (REZERV_DOK_PREDLOGA_AI = :pPredlogaDokAi AND VRSTA_PREDLOGE = 1)';
  sqlWork.ParamByName('pPredlogaDokAi').AsInteger := pPredlogaDokAi;
  sqlWork.Active := True;
  if sqlWork.RecordCount <> 1 then
  begin
    dmKronologija.VpisiKronologijo(TrenutniObrat,
                                     AppGlob.Uporabnik, Now,
                                     'CMD APP NAPAÈEN PARAMETER: predloga_dok_id=' + IntToStr(pPredlogaDokAi));
    Exit;
  end;

//  if senderEml = '' then
//  begin
//    dmKronologija.VpisiKronologijo(TrenutniObrat,
//                                     AppGlob.Uporabnik, Now,
//                                     'CMD APP POŠILJATELJ NI PODAN');
//    Exit;
//  end;

  rezSQL := TFDQuery.Create(nil);
  rezSQL.ConnectionName := 'DBRECEPC';
  //rezSQL.SQL.Text := 'SELECT REZERVACIJA_ID FROM REZERVACIJA WHERE AUTO_PONUDBA = ' + IntToStr(pStatusId);
  // Spremmeba da izloèi rezervacije, ki imajo vsa doloèila stornirana
  rezSQL.SQL.Text := 'SELECT DISTINCT REZERVACIJA.REZERVACIJA_ID ' +
                      'FROM REZERVACIJA ' +
                      'INNER JOIN REZERV_DOLOCILA ON REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID AND COALESCE(REZERV_DOLOCILA.STATUS, '' '') <> ''S'' ' +
                      'WHERE REZERVACIJA.AUTO_PONUDBA = ' + IntToStr(pStatusId);
  rezSQL.Active := True;

  dmKronologija.VpisiKronologijo(TrenutniObrat,
                                     AppGlob.Uporabnik, Now,
                                     'CMD APP NAJDENO ŠTEVILO REZERVACIJ: ' + IntToStr(rezSQL.RecordCount));

  if rezSQL.RecordCount > 0 then
  begin
    dokumentiIdList := TStringList.Create;
    try
      while not rezSQL.EOF do
      begin

        rezId := rezSQL.FieldByName('REZERVACIJA_ID').AsInteger;
        //Nastavimo tabele z aktivno rezervacijo
        dmGlaveRezervacij.SinhronizirajTabelo(rezId);
        if dmDolocila.tblDolocila.RecordCount > 0
          then dmDolocila.tblDolocila.First;
  //      dmDolocila.RefreshDolocilo;

        // ID dokumenta
        sqlWork.Close;
        if MsSql
        then sqlWork.SQL.Text := 'SELECT NEXT VALUE FOR REZERV_DOKUMENTI_SEQ'
        else sqlWork.SQL.Text := 'SELECT REZERV_DOKUMENTI_SEQ.NEXTVAL FROM DUAL';
        sqlWork.Active := True;
        docID := sqlWork.Fields[0].AsInteger;

        // Naziv dokumenta
        sqlWork.Close;
        sqlWork.SQL.Text := 'SELECT POT_DOKUMENT FROM REZERV_DOKUMENTI WHERE REZERVACIJA_ID = :REZERVACIJA_ID ORDER BY DOKUMENT_AI';
        sqlWork.ParamByName('REZERVACIJA_ID').AsInteger := rezId;
        sqlWork.Active := True;
        Iti := 0;
        while not sqlWork.Eof do
        begin
          imeDokPos := sqlWork.Fields[0].AsString + '.HTML';
          Verzija := copy(imeDokPos, Pos('-',imeDokPos)+1, Pos('.',imeDokPos) - Pos('-',imeDokPos) - 1);

          if IsNumeric(Verzija) then Iti := StrToInt(Verzija);
          sqlWork.Next;
        end;
        Iti := Iti + 1;

        // Doloèitev naziva, jezika (iz predloge) in verzije
        jezik_iso := '';
        sqlWork.Close;
        sqlWork.SQL.Text := 'SELECT JEZIKOVNA_SKUPINA, VSEBINA, TIP FROM REZERV_DOK_PREDLOGA WHERE REZERV_DOK_PREDLOGA_AI = :REZERV_DOK_PREDLOGA_AI AND VRSTA_PREDLOGE = 1';
        sqlWork.ParamByName('REZERV_DOK_PREDLOGA_AI').AsInteger := pPredlogaDokAi;
        sqlWork.Active := True;
        if sqlWork.RecordCount > 0 then
        begin
          jezikSkDok := sqlWork.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;
          dokHTML := sqlWork.FieldByName('VSEBINA').AsWideString;
          tipPred := sqlWork.FieldByName('TIP').AsInteger;
        end;
        if jezikSkDok = 0 then jezikSkDok := 2; // Privzeto Slovenšèina

        currVer := '*';   // Za konverzijo ne sme biti prazno ampak *, ker drugaèe ne dobiš storitev
        v := '';
        dmDolocila.IzpisVWord(tipPred, 0, False, False, 2, v, dokHTML , DokumentNaziv, currVer, jezikSkDok, -1);

        predp := '';
        if tipPred = 1  then predp := 'POT'
          else if tipPred = 2 then predp := 'OST'
          else if tipPred = 3 then predp := 'BLG'
          else if tipPred = 4 then predp := 'PON'
          else if tipPred = 5 then predp := 'STO';

        sqlWork.Close;
        sqlWork.SQL.Text := 'SELECT ISO_639_1 FROM JEZIKOVNA_SKUPINA WHERE JEZIKOVNA_SKUPINA = :JEZIKOVNA_SKUPINA';
        sqlWork.ParamByName('JEZIKOVNA_SKUPINA').AsInteger := jezikSkDok;
        sqlWork.Active := True;
        if sqlWork.RecordCount > 0 then
        begin
          jezik_iso := sqlWork.FieldByName('ISO_639_1').AsString;
        end;
        //if jezik_iso <> '' then jezik_iso := UpperCase(jezik_iso);
        if jezik_iso <> '' then jezik_iso := '_' + Trim(UpperCase(jezik_iso));

        imeDok := DokumentNaziv + jezik_iso + '-' + IntToStr(Iti);

        // Shranimo HTML dokumenta v bazo
        if not dmRezervDokumenti.sqlRezDok.Active then dmRezervDokumenti.sqlRezDok.Active := True;
        dmRezervDokumenti.sqlRezDok.Insert;
        dmRezervDokumenti.sqlRezDokDOKUMENT_AI.AsInteger := docID;
        dmRezervDokumenti.sqlRezDokREZERVACIJA_ID.AsInteger := rezId;
        dmRezervDokumenti.sqlRezDokTIP_DOKUMENT.AsString := predp;
        dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString := imeDok;
        dmRezervDokumenti.sqlRezDokVERZIJA.AsString := ''; // currVer; <- v bazo zapisujemo prazni string
        dmRezervDokumenti.sqlRezDokOSEBA_ID.AsInteger := AppGlob.Uporabnik;
        dmRezervDokumenti.sqlRezDokJEZIKOVNA_SKUPINA.AsInteger := jezikSkDok;
        dmRezervDokumenti.sqlRezDokDATUM_DOKUMENTA.AsDateTime := Now;
        dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString := dokHTML;
        dmRezervDokumenti.sqlRezDokSTATUS.AsInteger := 1;
        dmRezervDokumenti.sqlRezDok.Post;

        dokumentiIdList.Clear;
        dokumentiIdList.Add(IntToStr(docID));

        dmKronologija.VpisiKronologijo(TrenutniObrat,
                                       AppGlob.Uporabnik, Now,
                                       'CMD APP KREIRANJE DOKUMENTA REZERVACIJE - REZ:'+
                                       IntToStr(rezId) + ' - DOK:' + imeDok);

        HitroPosiljanjeDokumentacije(pPredlogaEmailAi, dokumentiIdList, tipPred, rezId, False, senderEml, replyToEml, pogId, pVirDok);

        // Preverimo kaki status je dobil dokument rezervacije po pošiljanju
        sqlWork.Close;
        sqlWork.SQL.Text := 'SELECT STATUS FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = :DOKUMENT_AI';
        sqlWork.ParamByName('DOKUMENT_AI').AsInteger := docID;
        sqlWork.Active := True;
        if (sqlWork.RecordCount > 0) and (sqlWork.Fields[0].AsInteger in [2,3]) then  //Poslano
        begin
          // Vnesemo timestamp pošiljanja
          // Spremenimo status v pripravljeno za pošiljanje
          if MsSql
            then dmSQL.Exec('UPDATE REZERVACIJA SET AUTO_PONUDBA = 100, AUTO_PONUDBA_POSLANO = CURRENT_TIMESTAMP WHERE REZERVACIJA_ID = ' + IntToStr(rezId), 'dbRecepc')
            else dmSQL.Exec('UPDATE REZERVACIJA SET AUTO_PONUDBA = 100, AUTO_PONUDBA_POSLANO = CURRENT_TIMESTAMP WHERE REZERVACIJA_ID = ' + IntToStr(rezId), 'dbRecepc');
        end else
        if (sqlWork.RecordCount > 0) and (sqlWork.Fields[0].AsInteger = 10) then  //Napaka pri pošiljanju
        begin
          dmSQL.Exec('UPDATE REZERVACIJA SET AUTO_PONUDBA = 101 WHERE REZERVACIJA_ID = ' + IntToStr(rezId), 'dbRecepc');
        end else
        begin
          // Pobrišemo dokument, da se ne nabirajo èe pride do napake pred pošiljanjem
          dmSQL.Exec('DELETE FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = ' + IntToStr(docID), 'dbRecepc');
          dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'CMD APP DOKUMENT JE POBRISAN - REZ:'+
                                         IntToStr(rezId) + ' - DOK:' + imeDok);
        end;


        rezSQL.Next;
      end;
    finally
      FreeAndNil(dokumentiIdList);
    end;
  end;
  FreeAndNil(rezSQL);
  dmKronologija.VpisiKronologijo(0, AppGlob.Uporabnik, now(), 'CMD APP  KONEC');
end;

procedure TdlgRezerv_dok.btOKClick(Sender: TObject);
var
  html, email_content: WideString;
  recID, i, Iti: Integer;
  imeDokPos, imeDok, Verzija, currVer, jezik_iso: string;
  flgOK: Boolean;
begin
  if TipOkna = 0 then // Priprava Dokumenta
  begin
    // ID dokumenta
    sqlWork.Close;
    if MsSql
    then sqlWork.SQL.Text := 'SELECT NEXT VALUE FOR REZERV_DOKUMENTI_SEQ'
    else sqlWork.SQL.Text := 'SELECT REZERV_DOKUMENTI_SEQ.NEXTVAL FROM DUAL';
    sqlWork.Active := True;
    recID := sqlWork.Fields[0].AsInteger;

    // Naziv dokumenta
    sqlWork.Close;
    if pVirDok = 1 then
    begin
      sqlWork.SQL.Text := 'SELECT POT_DOKUMENT FROM REZERV_DOKUMENTI WHERE REZERVACIJA_ID = :REZERVACIJA_ID ORDER BY DOKUMENT_AI';
      sqlWork.ParamByName('REZERVACIJA_ID').AsInteger := RezId;
    end else
    if pVirDok = 3 then
    begin
      sqlWork.SQL.Text := 'SELECT POT_DOKUMENT FROM REZERV_DOKUMENTI WHERE POGODBA_ID = :POGODBA_ID AND MICEGL_AI = :MICEGL_AI ORDER BY DOKUMENT_AI';
      sqlWork.ParamByName('POGODBA_ID').AsInteger := PogId;
      sqlWork.ParamByName('MICEGL_AI').AsInteger := PogMiceGlId;
    end;
    sqlWork.Active := True;
    Iti := 0;
    while not sqlWork.Eof do
    begin
      imeDokPos := sqlWork.Fields[0].AsString + '.HTML';
      Verzija := copy(imeDokPos, Pos('-',imeDokPos)+1, Pos('.',imeDokPos) - Pos('-',imeDokPos) - 1);

      if IsNumeric(Verzija) then Iti := StrToInt(Verzija);
      sqlWork.Next;
    end;
    Iti := Iti + 1;

    // Doloèitev naziva, jezika (iz predloge) in verzije
    jezik_iso := '';
    if grdVzorciDok_tv.DataController.Values[grdVzorciDok_tv.Controller.FocusedRowIndex, grdVzorciDok_tvISO_OZNAKA.Index] <> Null
      then jezik_iso := Trim(UpperCase(String(grdVzorciDok_tv.DataController.Values[grdVzorciDok_tv.Controller.FocusedRowIndex, grdVzorciDok_tvISO_OZNAKA.Index])));
    if jezik_iso <> '' then jezik_iso := '_' + jezik_iso;

    imeDok := DokumentNaziv + jezik_iso + '-' + IntToStr(Iti);
    currVer := cbVerzija.EditText;
    if currVer = '*' then currVer := '';

    // Shranimo HTML dokumenta v bazo
    dmRezervDokumenti.sqlRezDok.Insert;
    dmRezervDokumenti.sqlRezDokDOKUMENT_AI.AsInteger := recID;
    case pVirDok of
      1: // Rezervacija
      begin
        dmRezervDokumenti.sqlRezDokREZERVACIJA_ID.AsInteger := RezId;
        dmRezervDokumenti.sqlRezDokPOGODBA_ID.AsInteger := 0;
        dmRezervDokumenti.sqlRezDokMICEGL_AI.AsInteger := 0;
      end;
      3: // Pogodba
      begin
        dmRezervDokumenti.sqlRezDokREZERVACIJA_ID.AsInteger := 0;
        dmRezervDokumenti.sqlRezDokPOGODBA_ID.AsInteger := PogId;
        dmRezervDokumenti.sqlRezDokMICEGL_AI.AsInteger := PogMiceGlId;
      end;
    end;
    dmRezervDokumenti.sqlRezDokTIP_DOKUMENT.AsString := Predpona;
    dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString := imeDok;
    dmRezervDokumenti.sqlRezDokVERZIJA.AsString := currVer;
    dmRezervDokumenti.sqlRezDokOSEBA_ID.AsInteger := AppGlob.Uporabnik;
    dmRezervDokumenti.sqlRezDokJEZIKOVNA_SKUPINA.AsInteger := dmRezervDokumenti.sqlJSJEZIKOVNA_SKUPINA.AsInteger;
    dmRezervDokumenti.sqlRezDokDATUM_DOKUMENTA.AsDateTime := Now;
    dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString := htmlEditorLocal.editorHTML.Doc.InnerHTML;
    dmRezervDokumenti.sqlRezDokSTATUS.AsInteger := 1;
    dmRezervDokumenti.sqlRezDok.Post;

    case pVirDok of
      1: // Rezervacija
      begin
        dmKronologija.VpisiKronologijo(TrenutniObrat,
                                       AppGlob.Uporabnik, Now,
                                       'KREIRANJE DOKUMENTA REZERVACIJE - REZ:'+
                                       IntToStr(RezId) + ' - DOK:' + imeDok);
      end;
      3: // Pogodba
      begin
        dmKronologija.VpisiKronologijo(TrenutniObrat,
                                       AppGlob.Uporabnik, Now,
                                       'KREIRANJE DOKUMENTA POGODBE - POG:'+
                                       IntToStr(PogId) + ' KONGRES:' + IntToStr(PogMiceGlId) + ' - DOK:' + imeDok);
      end;
    end;


    // Zapišemo dokument med predizbrane, da ga lahko oznaèim na formi DialogRezervacije
    PredIzbraniDokumenti.Clear;
    PredIzbraniDokumenti.Add(imeDok);

    // Zapre okno
    btOK.ModalResult := mrOk;
    Self.Close;
  end else

  // Pošiljanje maila z dokumentacijo
  if TipOkna = 1 then
  begin
    // Kontrole pred pošiljanjem
    flgOK := True;
    if flgOK and (htmlEditorLocal.editorHTML.Doc.InnerHTML = '') then
    begin
      ShowMessage('Vsebina sporoèila ne sme biti prazna!');
      if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
      flgOK := False;
    end;
    if flgOK and (edPrejmnik.Text = '') then
    begin
      ShowMessage('Prejemnik je obvezen!');
      if edPrejmnik.CanFocus then edPrejmnik.SetFocus;
      flgOK := False;
    end;
    if flgOK and edPosiljatelj.Visible and (edPosiljatelj.Text = '') then
    begin
      ShowMessage('Pošiljatelj je obvezen!');
      if edPosiljatelj.CanFocus then edPosiljatelj.SetFocus;
      flgOK := False;
    end;
    if flgOK and cbPosiljatelj.Visible and (cbPosiljatelj.Text = '') then
    begin
      ShowMessage('Pošiljatelj je obvezen!');
      if cbPosiljatelj.CanFocus then cbPosiljatelj.SetFocus;
      flgOK := False;
    end;
    if flgOK and (edZadeva.Text = '') then
    begin
      ShowMessage('Zadeva sporoèila je obvezen podatek!');
      if edZadeva.CanFocus then edZadeva.SetFocus;
      flgOK := False;
    end;
    if flgOK and (grdDokumenti_tv.Controller.SelectedRecordCount = 0) then
    begin
      if (MessageDlg('Noben dokument ni izbran! Nadaljujem?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
        then flgOK := True
        else flgOK := False;
    end;

    if flgOK and (MessageDlg('Ali ste preprièani, da želite poslati sporoèilo?' + sLineBreak + sLineBreak + 'Prejemnik: ' + edPrejmnik.Text, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      // Dobim ID sporoèila
      sqlWork.Close;
      sqlWork.SQL.Clear;
      if MsSql
      then sqlWork.SQL.Text := 'SELECT NEXT VALUE FOR REZERV_POSILJ_DOK_SEQ'
      else sqlWork.SQL.Text := 'SELECT REZERV_POSILJ_DOK_SEQ.NEXTVAL FROM DUAL';
      sqlWork.Open();
      recID  := sqlWork.Fields[0].AsInteger;

      // Kreiramo osnovni zapis z vsebino maila
      dmRezervDokumenti.sqlRezPoslano.Insert;
      dmRezervDokumenti.sqlRezPoslanoREZERV_POSILJ_DOK_AI.AsInteger := recID;
      case pVirDok of
        1: // Rezervacija
        begin
          dmRezervDokumenti.sqlRezPoslanoREZERVACIJA_ID.AsInteger := RezId;
          dmRezervDokumenti.sqlRezPoslanoPOGODBA_ID.AsInteger := 0;
          dmRezervDokumenti.sqlRezPoslanoMICEGL_AI.AsInteger := 0;
        end;
        3: // Pogodba
        begin
          dmRezervDokumenti.sqlRezPoslanoREZERVACIJA_ID.AsInteger := 0;
          dmRezervDokumenti.sqlRezPoslanoPOGODBA_ID.AsInteger := PogId;
          dmRezervDokumenti.sqlRezPoslanoMICEGL_AI.AsInteger := PogMiceGlId;
        end;
      end;
      dmRezervDokumenti.sqlRezPoslanoTIP_POSILJANJA.AsInteger := TipPosiljanja;
      dmRezervDokumenti.sqlRezPoslanoDATUM_KREIRANJA.AsDateTime := Now;
      dmRezervDokumenti.sqlRezPoslanoOSEBA_ID.AsInteger := AppGlob.Uporabnik;
      dmRezervDokumenti.sqlRezPoslanoJEZIKOVNA_SKUPINA.AsInteger := cbJezikovnaSkupina.EditValue;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_PREJEMNIK.AsString := edPrejmnik.Text;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_SKP.AsString := edSkp.Text;
      if cbPosiljatelj.Visible then dmRezervDokumenti.sqlRezPoslanoNASLOV_POSILJATELJ.AsString := cbPosiljatelj.Text
      else if edPosiljatelj.Visible  then dmRezervDokumenti.sqlRezPoslanoNASLOV_POSILJATELJ.AsString := edPosiljatelj.Text;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_REPLYTO.AsString := edReplayTo.Text;
      dmRezervDokumenti.sqlRezPoslanoSUBJECT.AsString := edZadeva.Text;
//      dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString := ConvertDelphiLineBreaksToHTML(htmlEditorLocal.editorHTML.Doc.InnerHTML);
      email_content := htmlEditorLocal.editorHTML.Doc.InnerHTML;
      dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString := email_content;
      dmRezervDokumenti.sqlRezPoslanoSTATUS.AsInteger := 0;
      dmRezervDokumenti.sqlRezPoslano.Post;

      // Vsako izbrano prilogo zapiše v bazo
      sqlWork.Close;
      sqlWork.SQL.Clear;
      sqlWork.SQL.Text := 'INSERT INTO REZERV_POSILJ_DOK_VR (REZERV_POSILJ_DOK_AI, VRSTA_DOKUMENTA, DOKUMENT_ID, POT_DOKUMENT) ' +
                          'VALUES (:REZERV_POSILJ_DOK_AI, :VRSTA_DOKUMENTA, :DOKUMENT_ID, :POT_DOKUMENT)';
      for i := 0 to grdExtDok_tv.Controller.SelectedRecordCount - 1 do
      begin
        imeDok := grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvPOT_DOKUMENT.Index];
        sqlWork.Close;
        sqlWork.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := recID;
        sqlWork.ParamByName('VRSTA_DOKUMENTA').AsInteger := 3; // Reklame oz priloge
        sqlWork.ParamByName('DOKUMENT_ID').AsInteger := Integer(grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvREZERV_DOK_PREDLOGA_AI.Index]) ;
//        sqlWork.ParamByName('POT_DOKUMENT').AsString := FPotZaWord + 'Priloge\' + grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvFileName.Index];
        sqlWork.ParamByName('POT_DOKUMENT').AsString := imeDok;
        sqlWork.ExecSQL;

      end;

      // Vsaki izbrani dokument:
      // - èe gre za zunanji dokument
      // - èe za naš dokument (pon,pot,..) ga konvertiramo v pdf in ga shranimo v file system
      // - shranimo v bazo explicitno pot
      for i := 0 to grdDokumenti_tv.Controller.SelectedRecordCount - 1 do
      begin
        if grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvTIP_DOKUMENT.Index] = 'DOK' then
        begin
          imeDok := IncludeTrailingPathDelimiter(PotDokumentiWord_prm) + grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvPOT_DOKUMENT.Index];
          // Zapis v bazo
          sqlWork.Close;
          sqlWork.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := recID;
          sqlWork.ParamByName('VRSTA_DOKUMENTA').AsInteger := 4; // Lasten dokument
          sqlWork.ParamByName('DOKUMENT_ID').AsInteger := Integer(grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvDOKUMENT_AI.Index]);
          sqlWork.ParamByName('POT_DOKUMENT').AsString := imeDok;
          sqlWork.ExecSQL;
        end else
        begin
          imeDok := FPotZaWord + 'Dokument\' + grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvPOT_DOKUMENT.Index] + '.pdf';
          dmSQL.Query('SELECT VSEBINA FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = ' + String(grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvDOKUMENT_AI.Index]), 'dbRecepc');
          if not dmSQL.Prazno then
          begin

            html := dmSQL.SQL.Fields[0].AsWideString;

            // Konverzija in shranjevanje PDF èe še ne obstaja
            if not FileExists(imeDok) then htmlEditorLocal.SavePDFToFile(imeDok, html);

            // Zapis v bazo
            sqlWork.Close;
            sqlWork.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := recID;
            sqlWork.ParamByName('VRSTA_DOKUMENTA').AsInteger := 1; // Dokument
            sqlWork.ParamByName('DOKUMENT_ID').AsInteger := Integer(grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvDOKUMENT_AI.Index]);
            sqlWork.ParamByName('POT_DOKUMENT').AsString := imeDok;
            sqlWork.ExecSQL;

          end;
        end;
      end;

      sqlWork.Close;

      // Spremenimo status v pripravljeno za pošiljanje
      dmSQL.Exec('UPDATE REZERV_POSILJ_DOK SET STATUS = 1 WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(recID), 'dbRecepc');

      PosljiEmailDokumentacije(recID, False, edPosiljateljNaziv.Text);

      case pVirDok of
        1: // Rezervacija
        begin
          dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'POŠILJANJE DOKUMENTACIJE REZERVACIJE - REZ:'+
                                         IntToStr(RezId) + ' - EMAIL:' + edZadeva.Text + ' - ' + edPrejmnik.Text);
        end;
        3: // Pogodba
        begin
          dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'POŠILJANJE DOKUMENTACIJE POGODBE - POG:'+
                                         IntToStr(PogId) + 'KONGRES:' + IntToStr(PogMiceGlId) + ' - EMAIL:' + edZadeva.Text + ' - ' + edPrejmnik.Text);
        end;
      end;


      case pVirDok of
        1: // Rezervacija
        begin
          // Èe na rezeravciji ni emaila in ga je vnesel pri pošiljanju dokumentacije potem ga kopiraj v rezervacijo
          if (dmGlaveRezervacij.tblGlaveRezervacij.Active) and (dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString = '') then
          begin
            dmGlaveRezervacij.tblGlaveRezervacij.Edit;
            dmGlaveRezervacij.tblGlaveRezervacijEMAIL.AsString := edPrejmnik.Text;
            dmGlaveRezervacij.tblGlaveRezervacij.Post;
          end;
        end;
        3: // Pogodba
        begin
          //TODO: update maila partnerja èe ga nima
        end;
      end;

      // Zapre okno
      btOK.ModalResult := mrOk;
      Self.Close;
    end else
    begin
//      btOK.ModalResult := mrNone;
//      Abort;
    end;
  end else
  if TipOkna = 2 then  // Pregled poslanega
  begin
    if (MessageDlg('Ali ste preprièani, da želite ponovno poslati sporoèilo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      case pVirDok of
        1: // Rezervacija
        begin
          dlgRezerv_dok.RezId := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
          dlgRezerv_dok.PogId := 0;
          dlgRezerv_dok.PogMiceGlId := 0;
          dlgRezerv_dok.cbDokAktualni.Checked := cbDokAktualni.Checked;
          dlgRezerv_dok.PosljiEmailDokumentacije(dmRezervDokumenti.sqlRezPoslanoREZERV_POSILJ_DOK_AI.AsInteger, False, edPosiljateljNaziv.Text);
        end;
        3: // Pogodba
        begin
          dlgRezerv_dok.RezId := 0;
          dlgRezerv_dok.PogId := PogId;
          dlgRezerv_dok.PogMiceGlId := PogMiceGlId;
          dlgRezerv_dok.cbDokAktualni.Checked := cbDokAktualni.Checked;
          dlgRezerv_dok.PosljiEmailDokumentacije(dmRezervDokumenti.sqlRezPoslanoREZERV_POSILJ_DOK_AI.AsInteger, False, edPosiljateljNaziv.Text);
        end;
      end;
    end;
    // Zapre okno
    btOK.ModalResult := mrOk;
    Self.Close;
  end else
  if TipOkna = 4 then  // Urejanje dokumenta
  begin
    // Pobrišemo PDF èe obstaja, ker moramo kreirat novega zaradi spremembe
    imeDok := FPotZaWord + 'Dokument\' + dmRezervDokumenti.sqlRezDokPOT_DOKUMENT.AsString + '.pdf';
    if (dmRezervDokumenti.sqlRezDokSTATUS.AsInteger > 1) and FileExists(imeDok) then
    begin
      try
        DeleteFile(imeDok);
      except
      end;
    end;

    dmRezervDokumenti.sqlRezDok.Edit;
    dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString := htmlEditorLocal.editorHTML.Doc.InnerHTML;
    dmRezervDokumenti.sqlRezDok.Post;
    // Zapre okno
    btOK.ModalResult := mrOk;
    Self.Close;
  end;
end;

procedure TdlgRezerv_dok.Button1Click(Sender: TObject);
var email_content: string;
myFile : TextFile;
begin
  htmlEditorLocal.editorHTML.Doc.SaveToFileUTF8('C:\Temp\AA.html');
//  htmlEditorLocal.HtmlViewer1.
  email_content := htmlEditorLocal.editorHTML.Doc.InnerHTML;
  AssignFile(myFile, GetCurrentDir +'\BB.txt');
  ReWrite(myFile);
  WriteLn(myFile, email_content);
  CloseFile(myFile);
end;

function TdlgRezerv_dok.PosljiEmailDokumentacije(pRezervPopsiljDokAI: Integer; pAsk: Boolean; pPosiljateljNaziv: string): Boolean;
var
  eml_oldStatus, eml_status, priponkeCnt, i: Integer;
  go_send: Boolean;
  rez, docsIds, opis_napake: string;
  html: WideString;
begin
  // Preberemo status sporoèila
  sqlWork.Close;
  sqlWork.SQL.Clear;
  sqlWork.SQL.Text := 'SELECT STATUS FROM REZERV_POSILJ_DOK WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(pRezervPopsiljDokAI);
  sqlWork.Active := True;
  if sqlWork.RecordCount > 0 then
  begin
    eml_oldStatus := sqlWork.Fields[0].AsInteger;
    go_send := True;
    if pAsk then
    begin
      if eml_oldStatus > 1 then
        if (MessageDlg('Email je že poslan!' + sLineBreak + sLineBreak + 'Ali ga želite poslati še enkrat?', mtConfirmation, [mbYes, mbNo], 0) = mrNo)
          then go_send := False;
    end;

    if go_send then
    begin

      // Dodamo priponke
      SMTP.PocistiPriponke;
      priponkeCnt := 0;
      docsIds := '';
      sqlWork.Close;
      sqlWork.SQL.Clear;
      sqlWork.SQL.Text := 'SELECT VRSTA_DOKUMENTA, DOKUMENT_ID, POT_DOKUMENT FROM REZERV_POSILJ_DOK_VR WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(pRezervPopsiljDokAI) + ' ORDER BY VRSTA_DOKUMENTA';
      sqlWork.Active := True;
      while not sqlWork.Eof do
      begin
        // Zapišemo vse id-je dokumentov (tip 1 in 4)
        if (sqlWork.FieldByName('VRSTA_DOKUMENTA').AsInteger = 1) or (sqlWork.FieldByName('VRSTA_DOKUMENTA').AsInteger = 4) or
           (sqlWork.FieldByName('VRSTA_DOKUMENTA').AsInteger = 11) or (sqlWork.FieldByName('VRSTA_DOKUMENTA').AsInteger = 14) then
        begin
          if docsIds <> '' then docsIds := docsIds + ',';
          docsIds := docsIds + sqlWork.FieldByName('DOKUMENT_ID').AsString;
        end;
        // Kontrola èe imamo kreirane vse PDF-je. Èe nimamo jih kreiramo. Velja samo za nove ros dokumente.
        // Urejanje dokumenta pobriše PDF, da ne pošlje zastarelega
        if (sqlWork.FieldByName('VRSTA_DOKUMENTA').AsInteger = 1) and (not FileExists(sqlWork.FieldByName('POT_DOKUMENT').AsString)) then
        begin
          dmSQL.Query('SELECT VSEBINA FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = ' + sqlWork.FieldByName('DOKUMENT_ID').AsString, 'dbRecepc');
          if not dmSQL.Prazno then
          begin
            html := dmSQL.SQL.Fields[0].AsWideString;
            // Konverzija in shranjevanje PDF
            htmlEditorLocal.SavePDFToFile(sqlWork.FieldByName('POT_DOKUMENT').AsString, html);
          end;
        end;
        SMTP.DodajPriponko(sqlWork.FieldByName('POT_DOKUMENT').AsString);
        Inc(priponkeCnt);
        sqlWork.Next;
      end;

      // Èe imamo priponke naredim še enkrat kontrolo, èe vse datoteke obstajajo
      if priponkeCnt > 0 then
      begin
        if SMTP.PriponkeList <> nil then
        begin
          for i := 0 to SMTP.PriponkeList.Count - 1 do
          begin
            if not FileExists(SMTP.PriponkeList[i]) then
            begin
              go_send := False;
              opis_napake := 'Priložene datoteke ' + QuotedStr(SMTP.PriponkeList[i]) + ' ne najdem v datoteènem sistemu.';
              Break;
            end;
          end;
        end else
        begin
          go_send := False;
          opis_napake := 'Seznam prilog je prazen.';
        end;
      end;
      if go_send = False then
      begin
        ShowMessage('Napaka pri pošiljanju priponk!' + sLineBreak + opis_napake + sLineBreak + sLineBreak +
                    'Preverite, èe imate dovoljenje za zapisovanje dokumentov v datoteèni sistem. Pošiljanje je prekinjeno!');

        case pVirDok of
          1: // Rezervacija
          begin
            dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'NAPAKA PRI POŠILJANJU DOKUMENTACIJE REZERVACIJE - REZ:'+
                                         IntToStr(RezId) + ' - ' + opis_napake);
          end;
          3: // Pogodba
          begin
            dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'NAPAKA PRI POŠILJANJU DOKUMENTACIJE POGODBE - POG:'+
                                         IntToStr(PogId) + ' DOGODEK:' + IntToStr(PogMiceGlId)  + ' - ' + opis_napake);
          end;
        end;

      end;

      if go_send then
      begin
        // Dobimo podatke o mailu
        sqlWork.Close;
        sqlWork.SQL.Clear;
        sqlWork.SQL.Text := 'SELECT * FROM REZERV_POSILJ_DOK WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(pRezervPopsiljDokAI);
        sqlWork.Active := True;
        if sqlWork.RecordCount > 0 then
        begin
          SMTP.PocistiPrejemnike;
          SMTP.DodajPrejemnika(sqlWork.FieldByName('NASLOV_PREJEMNIK').AsString, True);
          SMTP.DodajReplyToPrejemnika(sqlWork.FieldByName('NASLOV_REPLYTO').AsString, True);

          SMTP.posljimail(SMTP_host_prm,
                          SMTP_port_prm,
                          SMTP_user_prm,
                          SMTP_pass_prm,
                          SMTP_UseSSL_prm,
                          SMTP_SSL_VER_prm,
                          AUTHm_prm,
                          sqlWork.FieldByName('NASLOV_POSILJATELJ').AsString,
                          '',  //TODO: trenutno prazno - zapis v bazo
                          sqlWork.FieldByName('SUBJECT').AsString,
                          sqlWork.FieldByName('SPOROCILO').AsWideString,
                          EmailEncoding_prm,
                          EmailPosiljatelj,
                          //Email_poslji_bcc_na_mail_prm,
                          sqlWork.FieldByName('NASLOV_SKP').AsString,
                          rez);


          // Emaili
          if rez = '' then
          begin
            if eml_oldStatus = 2  // Poslano
              then eml_Status := 3 // Ponovno poslano
            else if eml_oldStatus = 3
              then eml_Status := 3 // Ohranimo ponovno poslano
            else eml_Status := 2;
          end else
          begin
            eml_Status := 10; // Napaka
          end;
          
          sqlWork.Close;
          sqlWork.SQL.Clear;
          sqlWork.SQL.Text := 'UPDATE REZERV_POSILJ_DOK SET STATUS = :STATUS ';
          if rez = '' then sqlWork.SQL.Text := sqlWork.SQL.Text + ', DATUM_POSLAN = :DATUM_POSLAN ';
          sqlWork.SQL.Text := sqlWork.SQL.Text + ' WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(pRezervPopsiljDokAI);
          sqlWork.ParamByName('STATUS').AsInteger := eml_Status;
          if rez = '' then sqlWork.ParamByName('DATUM_POSLAN').AsDateTime :=  Now;
          sqlWork.ExecSQL;
          
          // Dokumenti
          if docsIds <> '' then
          begin
  //           ' WHEN 0 THEN ''Novo'' ' +
  //           ' WHEN 1 THEN ''Neposlan''  ' +
  //           ' WHEN 2 THEN ''Poslano'' ' +
  //           ' WHEN 3 THEN ''Ponovno poslano'' ' +
  //           ' WHEN 10 THEN ''Napaka pri pošiljanju'' ' +
            sqlWork.Close;
            sqlWork.SQL.Clear;
            sqlWork.SQL.Text := 'UPDATE REZERV_DOKUMENTI SET STATUS =  ' +
                                'CASE ' +
                                ' WHEN STATUS = 0 AND :POSLANO = 1 THEN 2 ' +
                                ' WHEN STATUS = 1 AND :POSLANO = 1 THEN 2 ' +
                                ' WHEN STATUS = 2 AND :POSLANO = 1 THEN 3 ' +
                                ' WHEN STATUS = 3 AND :POSLANO = 1 THEN 3 ' +
                                ' WHEN STATUS = 10 AND :POSLANO = 1 THEN 2 ' +
                                ' ELSE 10 ' +
                                'END ';
            if rez = '' then sqlWork.SQL.Text := sqlWork.SQL.Text + ', DATUM_POSLAN = :DATUM_POSLAN ';
            sqlWork.SQL.Text := sqlWork.SQL.Text + 'WHERE DOKUMENT_AI in (' + docsIds + ')';
            if rez = ''  then
            begin
              sqlWork.ParamByName('DATUM_POSLAN').AsDateTime :=  Now;
              sqlWork.ParamByName('POSLANO').AsInteger := 1
            end else
            begin
              sqlWork.ParamByName('POSLANO').AsInteger := 0;
            end;
            sqlWork.ExecSQL;
            sqlWork.Close;

          end;

          // Refresh poslanega

//          dmRezervDokumenti.PripraviPregledDokumentov(RezId, cbDokAktualni.Checked);
//          dmRezervDokumenti.PripraviPregledPoslanihMailov(RezId);

          case pVirDok of
            1: // Rezervacija
            begin
              dmRezervDokumenti.PripraviPregledDokumentov(RezId, cbDokAktualni.Checked);
              dmRezervDokumenti.PripraviPregledPoslanihMailov(RezId);
            end;
            3: // Pogodba
            begin
              dmRezervDokumenti.PripraviPregledDokumentov(0, cbDokAktualni.Checked, PogId, PogMiceGlId);
              dmRezervDokumenti.PripraviPregledPoslanihMailov(0, PogId, PogMiceGlId);
            end;
          end;

          if rez <> '' then
          begin
            ShowMessage('Napaka pri pošiljanju sporoèila!' + sLineBreak + sLineBreak + rez);
            case pVirDok of
              1: // Rezervacija
              begin
                dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'NAPAKA PRI POŠILJANJU DOKUMENTACIJE REZERVACIJE - REZ:'+
                                         IntToStr(RezId) + ' - ' + rez);
              end;
              3: // Pogodba
              begin
                dmKronologija.VpisiKronologijo(TrenutniObrat,
                                         AppGlob.Uporabnik, Now,
                                         'NAPAKA PRI POŠILJANJU DOKUMENTACIJE POGODBE - POG:'+
                                         IntToStr(PogId) + ' DOGODEK:' + IntToStr(PogMiceGlId)  + ' - ' + rez);
              end;
            end;

          end;

        end;
      end;
      sqlWork.Close;
    end;
  end;
end;


procedure TdlgRezerv_dok.cbDokAktualniPropertiesChange(Sender: TObject);
begin
  case pVirDok of
    1: // Rezervacija
    begin
      dmRezervDokumenti.PripraviPregledDokumentov(rezid, cbDokAktualni.Checked);
    end;
    3: // Pogodba
    begin
      dmRezervDokumenti.PripraviPregledDokumentov(0, cbDokAktualni.Checked, PogId, PogMiceGlId);
    end;
  end;

end;

procedure TdlgRezerv_dok.cbJezikovnaSkupinaPropertiesChange(Sender: TObject);
begin
  PrivzetaJS := Integer(cbJezikovnaSkupina.EditValue);  // TODO: æe izbere vse jezike bo 0!!!
  PripraviVzorce;
  if VrstaPredloge = 1 then // Predloga dokumenta
  begin
    if grdVzorciDok_tv.DataController.RecordCount > 0 then grdVzorciDok_tv.DataController.FocusedRowIndex := 0;
  end
  else if VrstaPredloge = 2 then // Predloga sporoèila
  begin
    // Èe je samo en vzorec izberemo prvega
    cbVzorecSporocila.ItemIndex := -1;
    if TvVzorci.DataController.RecordCount = 1 then cbVzorecSporocila.ItemIndex := 0;
    if cbVzorecSporocila.EditText = '' then
    begin
      cbPosiljatelj.Text := '';
      edReplayTo.Text := '';
      edPrejmnik.Text := '';
      edZadeva.Text := '';
      if Assigned(htmlEditorLocal) then htmlEditorLocal.ResetHtmlEditor;
    end;
  end;
end;

procedure TdlgRezerv_dok.cbKongresChange(Sender: TObject);
begin
  isLoadState := True;
  // Èe je spremenil kongres ga nastavi v variablo, ki jo potem vedno uporabljaš
  PogMiceGlId := NativeInt(cbKongres.Items.Objects[cbKongres.ItemIndex]);
  dmRezervDokumenti.sqlMicePlacniki.Close;
  dmRezervDokumenti.sqlMicePlacniki.ParamByName('MICEGL_AI').AsInteger := PogMiceGlId;
  dmRezervDokumenti.sqlMicePlacniki.Active := True;
  cbPlacnik.EditValue := 0;

  isLoadState := False;
  KonvertirajPredlogoDokumentaInPrikaziDokument();
end;

procedure TdlgRezerv_dok.cbPlanikPropertiesChange(Sender: TObject);
var
  eml: string;
begin
  if pVirDok = 1 then   // Rezervacija
  begin
    KonvertirajPredlogoDokumentaInPrikaziDokument();
  end
  else if pVirDok = 3 then // 3: MICE
  begin
    PogMicePlacnikId := cbPlacnik.EditValue;
    KonvertirajPredlogoDokumentaInPrikaziDokument();
    // Èe spremenimo plaènika poglejmo èe je treba spremniti prjemnika maila
    eml := '';
    dmSQL.Query('SELECT KON_EMAIL FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(PogMiceGlId), 'dbRecepc');
    if not dmSQL.Prazno then eml := dmSQL.SQL.Fields[0].AsString;
    dmSQL.SQL.Close;
    // Izbran je plaènik! Preverim v tabelo MICE_GL_PLACNIKI èe ima svojega prejemnika
    if PogMicePlacnikId > 0 then
    begin
      dmSQL.Query('SELECT KON_EMAIL FROM MICE_GL_PLACNIKI WHERE MICEGL_AI = ' + IntToStr(PogMiceGlId) + ' AND PLACNIK_ID = ' + IntToStr(PogMicePlacnikId), 'dbRecepc');
      if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then eml := dmSQL.SQL.Fields[0].AsString;
      dmSQL.SQL.Close;
    end;
    edPrejmnik.Text := eml;
  end;
end;

procedure TdlgRezerv_dok.cbVerzijaEmailPropertiesChange(Sender: TObject);
begin
  KonvertirajPredlogoSporocilaInPrikaziSporocilo();
//  cbVerzija.Properties.OnChange := nil;
//  cbVerzija.ItemIndex := cbVerzijaEmail.ItemIndex;
//  cbVerzija.Properties.OnChange := cbVerzijaPropertiesChange;
end;

procedure TdlgRezerv_dok.cbVerzijaPropertiesChange(Sender: TObject);
begin
  isLoadstate := True;

  // Osvežimo plaènike
  dmRezervDokumenti.sqlRezPlacniki.Close;
  dmRezervDokumenti.sqlRezPlacniki.ParamByName('REZERVACIJA_ID').AsInteger :=  RezId;
  dmRezervDokumenti.sqlRezPlacniki.ParamByName('VERZIJA').AsString := cbVerzija.EditText;
  dmRezervDokumenti.sqlRezPlacniki.Active := True;

  // Èe je veè kot en zapis plaènikov (prvi je brez plaènika) nastavimo prvega plaènika
  if dmRezervDokumenti.sqlRezPlacniki.RecordCount > 1 then
  begin
    cbPlacnik.Enabled := True;
    cbPlacnik.Properties.ListSource.DataSet.First;
    cbPlacnik.Properties.ListSource.DataSet.Next;
    cbPlacnik.EditValue := cbPlacnik.Properties.ListSource.DataSet.FieldByName('PLACNIK_ID').Value;
  end else
  begin
    cbPlacnik.EditValue := 0;
    cbPlacnik.Enabled := False;
  end;
  isLoadstate := False;
  KonvertirajPredlogoDokumentaInPrikaziDokument();
//  cbVerzijaEmail.Properties.OnChange := nil;
//  cbVerzijaEmail.ItemIndex := cbVerzija.ItemIndex;
//  cbVerzijaEmail.Properties.OnChange := cbVerzijaEmailPropertiesChange;
end;

procedure TdlgRezerv_dok.cbVzorecSporocilaPropertiesChange(Sender: TObject);
var
  eml, emlNaziv: string;
begin
  if cbVzorecSporocila.ItemIndex <> -1 then
  begin
    // Pripravi email naslove
    dmRezervDokumenti.PripraviEmailNaslove(dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger);

    // Priprava pošiljatelja
    eml := '';
    emlNaziv := '';
    dmRezervDokumenti.VrniPosiljateljEmail(eml, emlNaziv);
    edPosiljatelj.Text := eml;
    edPosiljateljNaziv.Text := emlNaziv;

    // Priprava ReplyTo
    eml := '';
    emlNaziv := '';
    dmRezervDokumenti.VrniReplyToEmail(eml, emlNaziv);
    edReplayTo.Text := eml;

    eml := '';
    emlNaziv := '';
    // Poberemo prejemnike iz nastavitev
    dmRezervDokumenti.VrniPrejemnikEmail(eml, emlNaziv);
    // Èe tam ne obstaja ga vzami iz glave rezervacije / oz iz mice_gl
    if (eml = '') and (eml <> 'EMPTY') then
    begin
      case pVirDok of
        1: // Rezervacija
        begin
          eml := dmGlaveRezervacij.tblGlaveRezervacijEMAIL.Text;
        end;
        3: // Pogodba
        begin
          dmSQL.Query('SELECT KON_EMAIL FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(PogMiceGlId), 'dbRecepc');
          if not dmSQL.Prazno then eml := dmSQL.SQL.Fields[0].AsString;
          dmSQL.SQL.Close;
          // Izbran je plaènik! Preverim v tabelo MICE_GL_PLACNIKI èe ima svojega prejemnika
          if PogMicePlacnikId > 0 then
          begin
            dmSQL.Query('SELECT KON_EMAIL FROM MICE_GL_PLACNIKI WHERE MICEGL_AI = ' + IntToStr(PogMiceGlId) + ' AND PLACNIK_ID = ' + IntToStr(PogMicePlacnikId), 'dbRecepc');
            if not dmSQL.Prazno and (dmSQL.SQL.Fields[0].AsString <> '') then eml := dmSQL.SQL.Fields[0].AsString;
            dmSQL.SQL.Close;
          end;
        end;
      end;

    end;

    if eml = 'EMPTY'  // Namensko prazen mail prejemnika
      then eml := '';
    edPrejmnik.Text := eml;

    // Skrita kopija
    eml := '';
    dmRezervDokumenti.VrniBccEmail(eml, emlNaziv);

    // Èe je izbrano, da pošljemo kopijo pošiljatelju ga dodamo med skp prejemnike
    if dmRezervDokumenti.jePosiljateljMedPrejemniki and (edPosiljatelj.Text <> '') then
    begin
      if eml <> ''
        then eml := eml + ';' + edPosiljatelj.Text
        else eml := edPosiljatelj.Text;
    end; // else edSkp.Text := '';

    edSkp.Text := eml;

    // To je zdaj dodano v nastavitve
//    // Dodamo še mail (èe ne obstaja) za bcc iz parametra E_MAIL POSLJI BCC NA NASLOV
//    if Email_poslji_bcc_na_mail_prm <> '' then
//    begin
//      if (edSkp.Text = '')
//        then edSkp.Text := Email_poslji_bcc_na_mail_prm
//      else
//      begin
//        if not ContainsText(edSkp.Text, Email_poslji_bcc_na_mail_prm)
//          then edSkp.Text := edSkp.Text + ';' + Email_poslji_bcc_na_mail_prm;
//      end;
//    end;

    edZadeva.Text := dmRezervDokumenti.sqlRezDokPredlogaSUBJECT.Text;

//    frmHtmlEditor.editorHTML.Doc.InnerHTML := dmRezervDokumenti.sqlRezDokVzorecSPOROCILO.Value;
    if Self.Visible then
    begin
      if pnlInfoPodatki.Visible then
      begin
        if  Integer(cbJezikovnaSkupina.EditValue) = 0
          then PrivzetaJS := dmRezervDokumenti.sqlRezDokPredlogaJEZIKOVNA_SKUPINA.AsInteger
          else PrivzetaJS := Integer(cbJezikovnaSkupina.EditValue);
//        PrivzetaJS := dmRezervDokumenti.sqlRezDokPredlogaJEZIKOVNA_SKUPINA.AsInteger;
        KonvertirajPredlogoSporocilaInPrikaziSporocilo();
      end;
    end;
//    htmlEditorLocal.tabHTMLEdit.TabVisible := True;
  end else
  begin
//    edPosiljatelj.Text := '';
    edReplayTo.Text := '';
//    edPrejmnik.Text := '';
    edZadeva.Text := '';
  end;
end;

procedure TdlgRezerv_dok.ResetirajHtmlEditor;
begin
  if Assigned(htmlEditorLocal) then
  begin
    htmlEditorLocal.ClearHtmlPreview;
    htmlEditorLocal.editorHTML.Doc.InnerHTML.Empty;
  end;
end;

procedure TdlgRezerv_dok.btCancelClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TdlgRezerv_dok.btKonverzijaClick(Sender: TObject);
begin
  KonvertirajHtmlDokumentaInPrikaziDokument();
end;

procedure TdlgRezerv_dok.FormCreate(Sender: TObject);
var
  btKonverzija: TToolButton;
begin
  if not Assigned(htmlEditorLocal) then
  begin
    htmlEditorLocal := TfrmHtmlEditor.Create(pnlBody);
    htmlEditorLocal.BorderStyle := bsNone;
    htmlEditorLocal.Parent := pnlBody;
    htmlEditorLocal.UseEdgeBrowser_prm := HTMLEditorUseEdgeBrowser_prm;
    htmlEditorLocal.Align := alClient;
    htmlEditorLocal.tabPDFPreview.TabVisible := False;
    htmlEditorLocal.tabHTMLPreview.PageIndex := 0;
    htmlEditorLocal.pcEditor.TabIndex := 0;
    // Poskrijemo gumbe, ki jih ne potrebujemo
    htmlEditorLocal.btSave.Visible := False;
    htmlEditorLocal.btSaveAsPDFstream.Visible := True; // Omogoèen PDF predogled
    // Nastavimo event na gumb za konverzijo ROS polj in ga prikažemo
    htmlEditorLocal.btKonverzija.OnClick := btKonverzijaClick;
    htmlEditorLocal.btKonverzija.Visible := True;
    htmlEditorLocal.btPrintPDF.Visible := False;
    btKonverzija := TToolButton.Create(htmlEditorLocal);
    btKonverzija.Caption := 'Konverzija ROS polj';
    btKonverzija.Style := tbsTextButton;
    htmlEditorLocal.Show;
    htmlEditorLocal.editorHTML.SetCaret(0,0);
    pnlVerzijaEmail.BringToFront;
  end;
end;

procedure TdlgRezerv_dok.FormShow(Sender: TObject);
var
  i, j, recID: Integer;
  dokFilterList: TcxFilterCriteriaItemList;
  gdpr_opis: string;
  Stream: TStream;
begin
  // Init
  btOK.ModalResult := mrNone;
  isLoadState := True;

  dmRezervDokumenti.pVirDok := pVirDok;

  if pVirDok = 3 then
  begin
//    if not Assigned(dmMICE) then

  end;

  // Naredimo da so vsi paneli visible
  pnlJezik.Visible := True;
  pnlInfo.Visible := True;
  pnlInfoPredloge.Visible := True;
  pnlInfoDokumenti.Visible := True;
  pnlInfoPodatki.Visible := True;
  pnlInfoPodatkiVzorec.Visible := True;
  pnlInfoPodatkiOstalo.Visible := True;
  pnlInfoPriloge.Visible := True;
  pnlPriloge.Visible := True;
  pnlVerzijaEmail.Visible := True;
  pnlPlacnik.Visible := True;
  pnlPlacnikMovable.Visible := True;

  // Reset plaènika
//  label10.Parent := pnlKongres;
//  label10.Left := 15;
//  label10.Top := 39;
//  cbPlacnik.Parent := pnlKongres;
//  cbPlacnik.Left := 62;
//  cbPlacnik.Top := 36;
//  cbPlacnik.Width := 316;

  pnlPlacnikMovable.Parent := pnlPlacnik;
  pnlPlacnikMovable.Align := alClient;
  cbPlacnik.Enabled := True;

  if pVirDok = 1 then   // Rezervacija
  begin
    cbPlacnik.Properties.ListSource := dmRezervDokumenti.dsRezPlacniki;
    dmRezervDokumenti.sqlRezPlacniki.Close;
    dmRezervDokumenti.sqlRezPlacniki.ParamByName('REZERVACIJA_ID').AsInteger :=  RezId;
    dmRezervDokumenti.sqlRezPlacniki.ParamByName('VERZIJA').AsString := cbVerzija.EditText;
    dmRezervDokumenti.sqlRezPlacniki.Active := True;

    // Èe je veè kot en zapis plaènikov (prvi je brez plaènika) nastavimo prvega plaènika
    if dmRezervDokumenti.sqlRezPlacniki.RecordCount > 1 then
    begin
      cbPlacnik.Properties.ListSource.DataSet.First;
      cbPlacnik.Properties.ListSource.DataSet.Next;
      cbPlacnik.EditValue := cbPlacnik.Properties.ListSource.DataSet.FieldByName('PLACNIK_ID').Value;
    end else
    begin
      cbPlacnik.EditValue := 0;
      cbPlacnik.Enabled := False;
    end;
  end else  // 3: MICE
  begin
    cbPlacnik.Properties.ListSource := dmRezervDokumenti.dsMicePlacniki;
  end;

  if TipOkna = 5 then
    dlgRezerv_dok.Width := 850
  else
    dlgRezerv_dok.Width := 1164;

  if TipOkna = 0 then //Priprava dokumenta
  begin
    zavihekEdit := (Priprava_dokumentov_pogled_zavihkov_prm in [0,2]);
    zavihekPreview := (Priprava_dokumentov_pogled_zavihkov_prm in [0,1]);
  end else
  if TipOkna = 1 then //Pošiljanje maila
  begin
    zavihekEdit := (Priprava_posiljanje_dokumentov_pogled_zavihkov_prm in [0,2]);
    zavihekPreview := (Priprava_posiljanje_dokumentov_pogled_zavihkov_prm in [0,1]);
  end;
  if TipOkna = 4 then //Urejanje dokumenta
  begin
    zavihekEdit := True;
    zavihekPreview := True;
  end;

  //cbVzorecSporocila.EditText := '';
//  edPosiljatelj.Text := ''; // TODO: DODAJ IZ uporabnika
  edSkp.Text := '';
  edReplayTo.Text := '';
  edPrejmnik.Text := '';
  edZadeva.Text := '';

  // Priprava okna glede na tip okna
  if (TipOkna = 0) then //Priprava/urejanje dokumenta
  begin
    pnlJezik.Top := 0;
    pnlJezik.Visible := True;
    cbJezikovnaSkupina.Enabled := True;
    pnlInfo.Visible := True;
    pnlInfoPredloge.Visible := True;

    if pVirDok = 1 then
    begin
      // Verzije ne prikazujemo, èe verzioniranje ni vklopljeno ali pa izbran dokument STORNO
      pnlVerzija.Visible := VerzijaDok_prm AND (Predpona <> 'STO');
      pnlKongres.Visible := False;
      cbVerzijaEmail.Visible := True;
      label7.Visible := True;
      if pnlVerzija.Visible then pnlVerzija.Top := 0;
    end else
    if pVirDok = 3 then
    begin
      pnlVerzija.Visible := False;
      pnlKongres.Visible := True;
      cbVerzijaEmail.Visible := False;
      label7.Visible := False;

      pnlPlacnikMovable.Parent := pnlPlacnik;
      pnlPlacnikMovable.Align := alClient;
      pnlKongres.Top := 0;
    end;
    pnlInfoDokumenti.Visible := False;
    pnlInfoPodatki.Visible := False;
    pnlInfoPodatki.Enabled := True;
    pnlInfoPodatkiVzorec.Visible := True;
    pnlInfoPodatkiOstalo.Visible := True;
    pnlInfoPriloge.Visible := False;
    pnlPriloge.Visible := False;
    pnlVerzijaEmail.Visible := False;
    btCancel.Caption := 'Preklièi';
    btOK.Visible := True;
    btOK.Caption := 'Shrani dokument';
    btOK.ImageIndex := 311;
    btOK.Enabled := True;
    Self.Caption := 'Priprava dokumenta';
  end else
  if TipOkna = 1 then // Pošiljanje maila
  begin
    pnlJezik.Top := 0;
    pnlJezik.Visible := True;
    cbJezikovnaSkupina.Enabled := True;
    pnlInfo.Top := pnlJezik.Height;
    pnlInfo.Visible := True;
    pnlInfoPredloge.Visible := False;
//    pnlInfoDokumenti.Visible := True;
//    pnlInfoDokumenti.Left := pnlInfoPodatki.Width + 1;
//    pnlInfoPodatki.Left := 1;
//    pnlInfoPodatki.Visible := True;
//    pnlInfoPodatki.Enabled := True;
//    pnlInfoPodatkiVzorec.Visible := True;
//    pnlInfoPodatkiOstalo.Visible := True;
//    pnlInfoPriloge.Visible := True;
    pnlInfoDokumenti.Visible := True;
    pnlInfoPodatki.Visible := True;
    pnlInfoPodatki.Enabled := True;
    pnlInfoPodatkiVzorec.Visible := True;
    pnlInfoPodatkiOstalo.Visible := True;
    pnlInfoPriloge.Visible := True;
    // Vrstni red za Align = alRight (veèji Left gre bolj desno)
    pnlInfoDokumenti.Left := 0;
    pnlInfoPriloge.Left := pnlInfo.ClientWidth;

    pnlPriloge.Visible := False;
    pnlVerzijaEmail.Visible := True;
    btCancel.Caption := 'Preklièi';
    btOK.Visible := True;
    btOK.Caption := 'Pošlji dokumentacijo';
    btOK.ImageIndex := 222;
    btOK.Enabled := True;
    Self.Caption := 'Pošiljanje dokumentacije';

    cbPosiljatelj.Visible := False;
    edPosiljatelj.Visible := True;

    pnlPlacnikMovable.Parent := pnlJezik;
    pnlPlacnikMovable.Align := alNone;
    pnlPlacnikMovable.Left := cbJezikovnaSkupina.Width + 80;
    pnlPlacnikMovable.Top := 3; // Label6.Top;

  end else
  if TipOkna = 2 then // Vpogled poslanega
  begin
    pnlJezik.Visible := False;
    cbJezikovnaSkupina.Enabled := False;
    pnlInfo.Visible := True;
    pnlInfoPredloge.Visible := False;
    pnlInfoDokumenti.Visible := False;
    pnlInfoPodatki.Visible := True;
    pnlInfoPodatki.Enabled := False;
    pnlInfoPodatkiVzorec.Visible := False;
    pnlInfoPodatkiOstalo.Visible := True;
    pnlInfoPriloge.Visible := False;
    pnlPriloge.Visible := True;
    pnlVerzijaEmail.Visible := False;
    btOK.Visible := True;
    btOK.Caption := 'Ponovno pošlji';
    btOK.ImageIndex := 225;
    btOK.Enabled := True;
    btCancel.Caption := 'Zapri';
    Self.Caption := 'Vsebina maila poslane dokumentacije';
    cbPosiljatelj.Visible := False;
    edPosiljatelj.Visible := True;
  end else
  if TipOkna = 3 then // HTML Predogled  dokumenta
  begin
    pnlJezik.Visible := False;
    pnlInfo.Visible := False;;
    pnlInfoPredloge.Visible := False;
    pnlPriloge.Visible := False;
    pnlVerzijaEmail.Visible := False;
    btOK.Visible := False;
    btCancel.Caption := 'Zapri';
    Self.Caption := 'Predogled dokumenta';
  end else
  if (TipOkna = 4) then //Urejanje dokumenta
  begin
    pnlJezik.Top := 0;
    pnlJezik.Visible := False;
    cbJezikovnaSkupina.Enabled := True;
    pnlInfo.Visible := False;
    pnlInfoPredloge.Visible := False;
    pnlInfoDokumenti.Visible := False;
    pnlInfoPodatki.Visible := False;
    pnlInfoPodatki.Enabled := False;
    pnlInfoPodatkiVzorec.Visible := True;
    pnlInfoPodatkiOstalo.Visible := True;
    pnlInfoPriloge.Visible := False;
    pnlPriloge.Visible := False;
    pnlVerzijaEmail.Visible := False;
    btCancel.Caption := 'Preklièi';
    btOK.Visible := True;
    btOK.Caption := 'Shrani dokument';
    btOK.ImageIndex := 311;
    btOK.Enabled := True;
    Self.Caption := 'Urejanje dokumenta';
  end else
  if TipOkna = 5 then // Pdf Predogled  dokumenta
  begin
    pnlJezik.Visible := False;
    pnlInfo.Visible := False;;
    pnlInfoPredloge.Visible := False;
    pnlPriloge.Visible := False;
    pnlVerzijaEmail.Visible := False;
    btOK.Visible := False;
    btCancel.Caption := 'Zapri';
    Self.Caption := 'Predogled dokumenta';
  end;

  // Combo z jeziki
  if (TipOkna = 0) or (TipOkna = 1) then
  begin
    if dmRezervDokumenti.sqlJS.Active = False then dmRezervDokumenti.PripraviJezikovneSkupine;  // Marjan hint optimizacija : daj v inicializacijo programa
    try

      cbJezikovnaSkupina.Properties.OnChange := nil;

      // za ostale dokumente beremo privzeto JS iz INI-ja
      if ((Predpona = 'OST') or (Predpona = 'OSTMICE')) and (Priprava_dokumentov_privzeta_js_za_OSTALO_prm  > 0)
        then PrivzetaJS := Priprava_dokumentov_privzeta_js_za_OSTALO_prm;

      if not dmRezervDokumenti.sqlJS.Locate('JEZIKOVNA_SKUPINA', IntToStr(PrivzetaJS))
        then cbJezikovnaSkupina.ItemIndex := 0
        else cbJezikovnaSkupina.EditValue := PrivzetaJS;

    finally
      cbJezikovnaSkupina.Properties.OnChange := cbJezikovnaSkupinaPropertiesChange;
    end;
  end;

  // Verzije dokuementa
  if (TipOkna = 0) or (TipOkna = 1)  then //Priprava dokumenta ALI Pošiljanja maila
  begin
    // Naložimo Combo z verzijami, kongresi in plaèniki
    cbVerzija.Properties.OnChange := nil;
    cbVerzijaEmail.Properties.OnChange := nil;
    cbKOngres.OnChange := nil;
    cbPlacnik.Properties.OnChange := nil;
    PodajNaborVerzij();
    cbVerzija.Properties.OnChange := cbVerzijaPropertiesChange;
    cbVerzijaEmail.Properties.OnChange := cbVerzijaEmailPropertiesChange;
    cbKOngres.OnChange := cbKongresChange;
    cbPlacnik.Properties.OnChange := cbPlanikPropertiesChange;
  end;

  // Pridobimo vzorce dokumentov, sporoèil
  TipPredloge := 0;
  if (TipOkna = 0) or (TipOkna = 1) then  //Priprava dokumenta ALI Pošiljanja maila
  begin
    if TipOkna = 0 then //Priprava dokumenta
    begin
      VrstaPredloge := 1;
      // Rezervacije
      if Predpona = 'POT' then TipPredloge := 1
      else if Predpona = 'OST' then TipPredloge := 2
      else if Predpona = 'BLG' then TipPredloge := 3
      else if Predpona = 'PON' then TipPredloge := 4
      else if Predpona = 'STO' then TipPredloge := 5
      // Pogodbe
      else if Predpona = 'OSTMICE' then TipPredloge := 12
      else if Predpona = 'POTMICE' then TipPredloge := 11
      else if Predpona = 'BLGMICE' then TipPredloge := 13
      else if Predpona = 'PONMICE' then TipPredloge := 14
      else if Predpona = 'STOMICE' then TipPredloge := 15;
    end else
    if TipOkna = 1 then  // Pošiljanja maila
    begin
      VrstaPredloge := 2;
    end;
//    ResetirajHtmlEditor;
    htmlEditorLocal.ResetHtmlEditor;
    PripraviVzorce;
//    // Èe je samo ena predloga maila izberemo prvo
//    cbVzorecSporocila.ItemIndex := -1;
//    if VrstaPredloge = 2 then
//      if TvVzorci.DataController.RecordCount = 1 then cbVzorecSporocila.ItemIndex := 0;
    cbVzorecSporocila.Properties.OnChange := nil;
    try
      cbVzorecSporocila.Clear;
      cbVzorecSporocila.ItemIndex := -1;
      if VrstaPredloge = 2 then
        if TvVzorci.DataController.RecordCount = 1 then cbVzorecSporocila.ItemIndex := 0;
    finally
      cbVzorecSporocila.Properties.OnChange := cbVzorecSporocilaPropertiesChange;
    end;
  end;

  if (TipOkna = 0) then  //Priprava dokumenta
  begin
    grdVzorciDok_tv.OnFocusedRecordChanged := nil;
    if grdVzorciDok_tv.DataController.RecordCount > 0 then
    begin
      grdVzorciDok_tv.DataController.BeginUpdate;
      try
        grdVzorciDok_tv.DataController.ClearSelection;
      finally
        grdVzorciDok_tv.DataController.EndUpdate;
      end;
    end;
    grdVzorciDok_tv.OnFocusedRecordChanged := grdVzorciDok_tvFocusedRecordChanged;
  end;

  // Priloge
  if (TipOkna = 1) then  // Pošiljanja maila
  begin
    dmRezervDokumenti.PripraviPriloge(Integer(cbJezikovnaSkupina.EditValue), RezId, PogId, PogMiceGlId);
//    // Nastavimo, da so vse priloge checked
//    if grdExtDok_tv.DataController.RecordCount > 0 then
//    begin
//      grdExtDok_tv.DataController.BeginUpdate;
//      try
//        grdExtDok_tv.DataController.sele;
//      finally
//        grdExtDok_tv.DataController.EndUpdate;
//      end;
//    end;
  end;

  // Nastavitev prikaza samo aktualnih dokumentov - sinhronizacija checkboxa
  if TipOkna = 1 then  // Pošiljanja maila
  begin
    cbDokAktualni.Properties.OnChange := nil;
    cbDokAktualni.Checked := dmRezervDokumenti.prikazSamoZadnjihDok;
    cbDokAktualni.Properties.OnChange := cbDokAktualniPropertiesChange;
    if TipPosiljanja = 0 then
    begin
      grdDokumenti_tv.DataController.Filter.Clear;
      grdDokumenti_tv.DataController.Filter.Active := False;
    end else
    if TipPosiljanja in [4, 14] then
    begin
      Self.Caption := Self.Caption + ' (PONUDBA)';

      grdDokumenti_tv.DataController.Filter.Clear;
      dokFilterList := grdDokumenti_tv.DataController.Filter.Root.AddItemList(fboOr);
      case pVirDok of
        1: // Rezervacija
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'PON', 'PON');
        end;
        3: // Pogodba
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'PONMICE', 'PONMICE')
        end;
      end;
      dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'DOK', 'DOK');
      grdDokumenti_tv.DataController.Filter.Active := True;
    end else
    if TipPosiljanja in [1,11] then
    begin
      Self.Caption := Self.Caption + ' (POTRDITEV)';
      grdDokumenti_tv.DataController.Filter.Clear;
      dokFilterList := grdDokumenti_tv.DataController.Filter.Root.AddItemList(fboOr);
      case pVirDok of
        1: // Rezervacija
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'POT', 'POT');
        end;
        3: // Pogodba
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'POTMICE', 'POTMICE');
        end;
      end;
      dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'DOK', 'DOK');
      grdDokumenti_tv.DataController.Filter.Active := True;
    end else
    if TipPosiljanja in [5,15] then
    begin
      Self.Caption := Self.Caption + ' (STORNO)';
      grdDokumenti_tv.DataController.Filter.Clear;
      dokFilterList := grdDokumenti_tv.DataController.Filter.Root.AddItemList(fboOr);
      case pVirDok of
        1: // Rezervacija
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'STO', 'STO');
        end;
        3: // Pogodba
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'STOMICE', 'STOMICE');
        end;
      end;
      dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'DOK', 'DOK');
      grdDokumenti_tv.DataController.Filter.Active := True;
    end else
    if TipPosiljanja in [2,12] then
    begin
      Self.Caption := Self.Caption + ' (OSTALO)';
      grdDokumenti_tv.DataController.Filter.Clear;
      dokFilterList := grdDokumenti_tv.DataController.Filter.Root.AddItemList(fboOr);
      case pVirDok of
        1: // Rezervacija
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'OST', 'OST');
        end;
        3: // Pogodba
        begin
          dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'OSTMICE', 'OSTMICE');
        end;
      end;
//      dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'OST', 'OST');
      dokFilterList.AddItem(grdDokumenti_tvTIP_DOKUMENT, foLike,'DOK', 'DOK');
      grdDokumenti_tv.DataController.Filter.Active := True;
    end;

    if PredIzbraniDokumenti.Count > 0 then
    begin
      recID := -1;
      grdDokumenti_tv.Controller.ClearSelection;
      if grdDokumenti_tv.DataController.Filter.Active then
      begin
        for i := 0 to grdDokumenti_tv.DataController.FilteredRecordCount - 1 do
        begin
          for j := 0 to PredIzbraniDokumenti.Count - 1 do
          begin
            recID := grdDokumenti_tv.DataController.FilteredRecordIndex[i];
            if (grdDokumenti_tv.DataController.Values[recID, grdDokumenti_tvPOT_DOKUMENT.Index] <> Null) and
               (grdDokumenti_tv.DataController.Values[recID, grdDokumenti_tvPOT_DOKUMENT.Index] = PredIzbraniDokumenti[j]) then
            begin
              grdDokumenti_tv.DataController.ChangeRowSelection(grdDokumenti_tv.DataController.GetRowIndexByRecordIndex(recID, False), True);
            end;
          end;
        end;
      end else
      begin
        for i := 0 to grdDokumenti_tv.ViewData.RowCount - 1 do
        begin
          for j := 0 to PredIzbraniDokumenti.Count - 1 do
          begin
            recID := grdDokumenti_tv.ViewData.Rows[i].RecordIndex;
            if (grdDokumenti_tv.DataController.Values[recID, grdDokumenti_tvPOT_DOKUMENT.Index] <> Null) and
               (grdDokumenti_tv.DataController.Values[recID, grdDokumenti_tvPOT_DOKUMENT.Index] = PredIzbraniDokumenti[j]) then
            begin
              grdDokumenti_tv.DataController.ChangeRowSelection(grdDokumenti_tv.DataController.GetRowIndexByRecordIndex(recID, False), True);
            end;
          end;
        end;
      end;
    end;

    // Èe ni niè izbrano in obstaja samo en zapis med dokumentih ga izberi
    if (grdDokumenti_tv.DataController.Filter.Active) and
       (grdDokumenti_tv.DataController.FilteredRecordCount = 1)
    then grdDokumenti_tv.DataController.ChangeRowSelection(grdDokumenti_tv.DataController.GetRowIndexByRecordIndex(grdDokumenti_tv.ViewData.Rows[0].RecordIndex, False), True);

  end;

  // Vidnost zavihkov v HTML editorju
  htmlEditorLocal.tabHTMLEdit.TabVisible := zavihekEdit;
  if (zavihekEdit) and (htmlEditorLocal.editorHTML.CanFocus)
    then htmlEditorLocal.editorHTML.SetFocus;
  htmlEditorLocal.tabHTMLPreview.TabVisible := zavihekPreview;
  htmlEditorLocal.tabPDFPreview.TabVisible := False;
  // PDF predogled prikazujemo samo pri kreiranju in urejanju dokumenta
  htmlEditorLocal.btSaveAsPDFstream.Visible := (zavihekEdit and (TipOkna in [0,4]));

  if TipOkna = 2 then // Nastavitev prikaza poslanih dokumentov
  begin
    edPosiljatelj.Text := dmRezervDokumenti.sqlRezPoslanoNASLOV_POSILJATELJ.AsString;
    edReplayTo.Text := dmRezervDokumenti.sqlRezPoslanoNASLOV_REPLYTO.AsString;
    edPrejmnik.Text := dmRezervDokumenti.sqlRezPoslanoNASLOV_PREJEMNIK.AsString;
    edSkp.Text := dmRezervDokumenti.sqlRezPoslanoNASLOV_SKP.AsString;
    edZadeva.Text := dmRezervDokumenti.sqlRezPoslanoSUBJECT.AsString;
    dmRezervDokumenti.PripraviPregledPoslanihPrilog(dmRezervDokumenti.sqlRezPoslanoREZERV_POSILJ_DOK_AI.AsInteger);
    htmlEditorLocal.tabHTMLPreview.TabVisible := True;
    htmlEditorLocal.tabHTMLEdit.TabVisible := False;
    htmlEditorLocal.pcEditor.ActivePage := htmlEditorLocal.tabHTMLPreview;
    htmlEditorLocal.LoadHtmlPreview(dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString);
    // Naložimo tudi editor, da se lahko tiska / izvoz v PDF
    htmlEditorLocal.editorHTML.LoadFromString(dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString);
    htmlEditorLocal.editorHTML.Doc.InnerHTML := dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString;
    htmlEditorLocal.editorHTML.SetCaret(0,0);
    if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
  end
  else if TipOkna = 3 then // Predogled dokumenta
  begin
    PripraviHTMLPreview(dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString, False);
  end;

  if TipOkna = 4 then // Nastavitev prikaza urejanja dokumenta
  begin
    // Zapis dokumenta mora tako ali tako obstajati in biti oznaèen
    PripraviHTMLPreview(dmRezervDokumenti.sqlRezDokVSEBINA.AsWideString, True);
    sqlWork.Close;
  end;

  if TipOkna = 5 then // Nastavitev prikaza PDF dokumenta
  begin
    Stream := TMemoryStream.Create;
    try
//      dmSQL.Query('SELECT MIME, DATOTEKA FROM EVROCANJE WHERE EVROCANJE_ID = '+dmRezervDokumenti.sqlRezDokEVROCANJE_ID.AsString, 'dbRecepc');
      case pVirDok of
        1: // Rezervacija
        begin
          dmSQL.Query('SELECT MIME, DATOTEKA FROM EVROCANJE WHERE EVROCANJE_ID = '+dmRezervDokumenti.sqlRezDokEVROCANJE_ID.AsString, 'dbRecepc');
        end;
        5: // Napotnica
        begin
          dmSQL.Query('SELECT MIME, DATOTEKA FROM EVROCANJE WHERE HIS_NAPOTNICA_ID = '+IntToStr(NapotId), 'dbRecepc');
        end;
      end;

      htmlEditorLocal.ClearPdfPreview;
      htmlEditorLocal.tabHTMLEdit.TabVisible := False;
      htmlEditorLocal.tabHTMLPreview.TabVisible := False;
      htmlEditorLocal.tabPDFPreview.TabVisible := True;

      if not dmSQL.Prazno then
      begin
        if (not dmSQL.SQL.FieldByName('DATOTEKA').IsNull) and (ContainsText(UpperCase(dmSQL.SQL.FieldByName('MIME').AsString), 'PDF')) then
        begin
          TBlobField(dmSQL.SQL.FieldByName('DATOTEKA')).SaveToStream(Stream);
          Stream.Position := 0;
          PripraviPDFPreview(Stream);
        end;
      end;
    finally
      Stream.Free;
    end;
    sqlWork.Close;
  end;

  // Vnos zapisa za GDPR
  case TipOkna of
    0: gdpr_opis := 'Priprava dokumenta';
    1: gdpr_opis := 'Pošiljanje maila z dokumentacijo';
    2,5: gdpr_opis := 'Vpogled poslanih dokumentov';
    3: gdpr_opis := 'Predogled dokumenta';
    4: gdpr_opis := 'Urejanje dokumenta';
  end;
  if pVirDok = 1 {* Rezervacija*} then
  begin
    dmKronologija.gdpr_rezervacija(AppGlob.Uporabnik, RezId, 1, 'HIS', gdpr_opis + ' - Rezervacija');
  end else
  if pVirDok = 3 {* MICE*} then
  begin
    sqlWork.Close;
    sqlWork.SQL.Text := 'SELECT PARTNER_ID FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(PogMiceGlId);
    sqlWork.Active := True;
    if sqlWork.RecordCount > 0
      then dmKronologija.gdpr_partner(AppGlob.Uporabnik, sqlWork.Fields[0].AsInteger, 1, 'HIS', gdpr_opis + ' - MICE');
    sqlWork.Close;
  end;

  isLoadState := False;

  // Load state je gotov, zdaj klièem prviè prikaz
  if (TipOkna = 0) then  //Priprava dokumenta
  begin
    KonvertirajPredlogoDokumentaInPrikaziDokument();
  end else
//  if  (TipOkna = 1) then  // Pošiljanja maila
//  begin
//    KonvertirajPredlogoSporocilaInPrikaziSporocilo();
//  end;
  if (TipOkna = 1) and (cbVzorecSporocila.ItemIndex <> -1) then  // Pošiljanja maila
  begin
    KonvertirajPredlogoSporocilaInPrikaziSporocilo();
  end;

end;

procedure TdlgRezerv_dok.grdPriloge_tvCustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  APainter: TcxPainterAccess;
  recID, imgIdx: Integer;
  file_path, file_ext: string;
begin
  if (AViewInfo.Item <> grdPriloge_tvICON) then Exit;

  recID := AViewInfo.GridRecord.RecordIndex;
  file_path := grdPriloge_tv.DataController.Values[recID, grdPriloge_tvPOT_DOKUMENT.Index];
  if file_path = '' then Exit;

  file_ext := UpperCase(ExtractFileExt(file_path));

  if file_ext = '.CSV' then imgIdx := 142
  else if file_ext = '.DOC' then imgIdx := 143
  else if file_ext = '.DOCX' then imgIdx := 144
  else if MatchStr(file_ext,['.HTM', '.HTML']) then imgIdx := 146
  else if MatchStr(file_ext, ['.JPG', '.JPEG', '.GIF', '.PNG', '.TIFF', '.BMP']) then imgIdx := 147
  else if file_ext = '.PDF' then imgIdx := 150
  else if file_ext = '.XML' then imgIdx := 155
  else imgIdx := 20;

  APainter := TcxPainterAccess(TcxViewInfoAcess(AViewInfo).GetPainterClass.Create(ACanvas, AViewInfo));
  with APainter do
  begin
    try
      with TcxCustomTextEditViewInfo(AViewInfo.EditViewInfo).TextRect do
        Left := Left + frmStylesRcp.IkoneRcp.Width + 1;
      DrawContent;
      DrawBorders;

      // Izris ikonce
      frmStylesRcp.IkoneRcp.Draw(ACanvas.Canvas,
                                    AViewInfo.ClientBounds.Left + 1,
                                    AViewInfo.ClientBounds.Top + 1,
                                    imgIdx);

    finally
      Free;
    end;
  end;
  ADone := True;
end;

procedure TdlgRezerv_dok.grdPriloge_tvDblClick(Sender: TObject);
var filepath: string;
begin
  try
    Screen.Cursor := crHourGlass;
    filepath := string(grdPriloge_tv.DataController.Values[grdPriloge_tv.Controller.SelectedRecords[0].RecordIndex, grdPriloge_tvPOT_DOKUMENT.Index]);
    ShellExecute(Handle, 'open', PChar(filepath), nil, nil,SW_SHOWNORMAL) ;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TdlgRezerv_dok.grdVzorciDok_tvFocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  if Self.Visible and dmRezervDokumenti.delajKonverzijo then
  begin
    if pnlInfoPredloge.Visible then
    begin
      if  Integer(cbJezikovnaSkupina.EditValue) = 0
        then PrivzetaJS := dmRezervDokumenti.sqlRezDokPredlogaJEZIKOVNA_SKUPINA.AsInteger
        else PrivzetaJS := Integer(cbJezikovnaSkupina.EditValue);

      KonvertirajPredlogoDokumentaInPrikaziDokument();
    end;
  end;
end;

procedure TdlgRezerv_dok.KonvertirajPredlogoDokumentaInPrikaziDokument();
var
  v, currVer: string;
  html: WideString;
begin

  if isLoadState then Exit;

  try
    Screen.Cursor := crHourGlass;

    v := '';

    currVer := cbVerzija.EditText;
    html := dmRezervDokumenti.sqlRezDokPredlogaVSEBINA.AsWideString;

    case pVirDok of
      1: // Rezervacija
      begin
        dmDolocila.IzpisVWord(TipPredloge, 0, False, False, 2, v, html , DokumentNaziv, currVer, PrivzetaJS, cbPlacnik.EditValue);
      end;
      3: // Pogodba
      begin
        DokumentNaziv := predpona + IntToStr(PogId) + '_' + IntToStr(PogMiceGlId) + '_P' + IntToStr(PogMicePlacnikId) ; //IntToStr(NativeInt(cbKongres.Items.Objects[cbKongres.ItemIndex]));

        UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  PrivzetaJS, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, html);
      end;
    end;

    htmlEditorLocal.pcEditor.TabIndex := 0;

    // Naložimo HTML v editor in viewer v pravem vrstnem redu zaradi hitrosti
    if (zavihekEdit = True) and (zavihekPreview = False) then
    begin
//      htmlEditorLocal.editorHTML.Doc.InnerHTML.Empty;
      htmlEditorLocal.editorHTML.LoadFromString(html);
      htmlEditorLocal.editorHTML.Doc.InnerHTML := html;
      htmlEditorLocal.editorHTML.Refresh(True);
      htmlEditorLocal.ClearHtmlPreview;
      htmlEditorLocal.LoadHtmlPreview(html);
      htmlEditorLocal.editorHTML.SetCaret(0,0);
      if Self.Visible and htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
    end else
    begin
      htmlEditorLocal.ClearHtmlPreview;
      htmlEditorLocal.LoadHtmlPreview(html);
//      htmlEditorLocal.editorHTML.Doc.InnerHTML.Empty;
      htmlEditorLocal.editorHTML.LoadFromString(html);
      htmlEditorLocal.editorHTML.Doc.InnerHTML := html;
      htmlEditorLocal.editorHTML.Refresh(True);
      htmlEditorLocal.editorHTML.SetCaret(0,0);
      if Self.Visible and htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

// Ta procedura za razliko od KonvertirajPredlogoDokumentaInPrikaziDokument ne vzame vzorca ampak
// obstojeèo vsebino v HTMLEditorju in jo konvertira
procedure TdlgRezerv_dok.KonvertirajHtmlDokumentaInPrikaziDokument();
var
  v, currVer: string;
  html: WideString;
begin
  try
    Screen.Cursor := crHourGlass;

    v := '';

    currVer := cbVerzija.EditText;
    html := htmlEditorLocal.editorHTML.Doc.InnerHTML;

    case pVirDok of
      1: // Rezervacija
      begin
        dmDolocila.IzpisVWord(TipPredloge, 0, False, False, 2, v, html , DokumentNaziv, currVer, PrivzetaJS, cbPlacnik.EditValue);
      end;
      3: // Pogodba
      begin
        DokumentNaziv := predpona + IntToStr(PogId) + '_' + IntToStr(PogMiceGlId) + '_P' + IntToStr(PogMicePlacnikId);
        UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  PrivzetaJS, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, html);
      end;
    end;

    // Naložimo HTML v editor in viewer
    htmlEditorLocal.ClearHtmlPreview;
    htmlEditorLocal.LoadHtmlPreview(html);
//    htmlEditorLocal.editorHTML.Doc.InnerHTML.Empty;
    htmlEditorLocal.editorHTML.LoadFromString(html);
    htmlEditorLocal.editorHTML.Doc.InnerHTML := html;
    htmlEditorLocal.editorHTML.SetCaret(0,0);
    if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TdlgRezerv_dok.KonvertirajPredlogoSporocilaInPrikaziSporocilo();
var
  v, r, t, currVer: string;
  html, zadeva: WideString;
begin

  if isLoadState then Exit;

  try
    Screen.Cursor := crHourGlass;

    html := dmRezervDokumenti.sqlRezDokPredlogaVSEBINA.AsWideString;
    v := '';
    r := '';
    t := '*';  // Tukaj ni verzioniranja zato  je vedno *  ZL - 19.12.2023

//    currVer := cbVerzijaEmail.EditText;
    case pVirDok of
      1: // Rezervacija
      begin
        dmDolocila.IzpisVWord(-1, 0, False, False, VrstaPredloge, v, html, r, t, PrivzetaJS, cbPlacnik.EditValue);
      end;
      3: // Pogodba
      begin
        UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId, PrivzetaJS, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, html);
      end;
    end;


//    // Vsebina dokumenta v telesu maila
//    if ContainsText(html, '##DOKUMENT##') then
//    begin
//      VstaviIzbraniDokumentVTeloMaila(html);
//    end;

    // Naložimo HTML v editor in viewer
    htmlEditorLocal.ClearHtmlPreview;
    htmlEditorLocal.LoadHtmlPreview(html);
//    htmlEditorLocal.editorHTML.Doc.InnerHTML.Empty;
    htmlEditorLocal.editorHTML.LoadFromString(html);
    htmlEditorLocal.editorHTML.Doc.InnerHTML := html;
    htmlEditorLocal.editorHTML.Doc.Refresh;
    htmlEditorLocal.editorHTML.SetCaret(0,0);
    if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;

    zadeva := edZadeva.Text;
    if ContainsText(zadeva, '##') or ContainsText(zadeva, '$$') then
    begin
      case pVirDok of
        1: // Rezervacija
        begin
          dmDolocila.IzpisVWord(-1, 0, False, False, VrstaPredloge, v, zadeva, r, t, PrivzetaJS, cbPlacnik.EditValue);
        end;
        3: // Pogodba
        begin
          UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  PrivzetaJS, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, zadeva);
        end;
      end;
      edZadeva.Text := zadeva;
    end;


  finally
    Screen.Cursor := crDefault;
  end;
end;

function TdlgRezerv_dok.VstaviIzbraniDokumentVTeloMaila(pHtml: WideString): WideString;
var
  html, htmlOld: WideString;
  fnd: Boolean;
  i, id: Integer;
begin
      // Vsebina dokumenta v telesu maila
    if ContainsText(html, '##DOKUMENT##') then
    begin
      fnd := False;
      htmlOld := htmlEditorLocal.editorHTML.Doc.InnerHTML;
      if (grdDokumenti_tv.Controller.SelectedRowCount > 0) then
      begin
        for i := 0 to grdDokumenti_tv.Controller.SelectedRowCount - 1 do
        begin
          // Fokusiran in ni lasten dokument
          if (grdDokumenti_tv.Controller.SelectedRecords[i].Focused) and
             (grdDokumenti_tv.DataController.Values[grdDokumenti_tv.Controller.SelectedRecords[i].RecordIndex, grdDokumenti_tvTIP_DOKUMENT.Index] <> 'DOK') then
          begin
            id := Integer(grdDokumenti_tv.Controller.FocusedRow.Values[grdDokumenti_tvDOKUMENT_AI.Index]);
            sqlWork.Close;
            sqlWork.SQL.Text := 'SELECT VSEBINA FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = ' + IntToStr(id);
            sqlWork.Active := True;
            if sqlWork.RecordCount = 1 then
            begin
              html := StrFunc.WideStringReplace(html,
                                               '##DOKUMENT##',
                                               '<div class=''ROS_DOKUMENT_START'' style=''display:none;''>' + sqlWork.Fields[0].AsWideString + '<div class=''ROS_DOKUMENT_END'' style=''display:none;''>',
                                               [rfReplaceAll]);
            end;
            sqlWork.Close;
            fnd := True;
            Break;
          end;
        end;
        if fnd = False then html := htmlOld;
      end;
    end;
end;

procedure TdlgRezerv_dok.PripraviHTMLPreview(pHtml: WideString; pAlowEdit: Boolean);
begin
  htmlEditorLocal.tabHTMLPreview.TabVisible := True;
  htmlEditorLocal.tabPDFPreview.TabVisible := False;
  if pAlowEdit then
  begin
    htmlEditorLocal.tabHTMLEdit.TabVisible := True;
    htmlEditorLocal.pcEditor.ActivePage := htmlEditorLocal.tabHTMLEdit;
  end else
  begin
    htmlEditorLocal.tabHTMLEdit.TabVisible := False;
    htmlEditorLocal.pcEditor.ActivePage := htmlEditorLocal.tabHTMLPreview;
  end;
  // V vsakem primeru napolnimo tudi editor, da lahko tiskamo ali izvozimo v pdf
  htmlEditorLocal.editorHTML.LoadFromString(pHtml);
  htmlEditorLocal.editorHTML.Doc.InnerHTML := pHtml;
  htmlEditorLocal.ClearHtmlPreview;
  htmlEditorLocal.LoadHtmlPreview(pHtml);
  htmlEditorLocal.editorHTML.SetCaret(0,0);
  if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
end;

procedure TdlgRezerv_dok.PripraviPDFPreview(pPDFstream: TStream);
begin
  htmlEditorLocal.ClearHtmlPreview;
  htmlEditorLocal.tabHTMLPreview.TabVisible := False;
  // V vsakem primeru napolnimo tudi editor, da lahko tiskamo ali izvozimo v pdf
  htmlEditorLocal.editorHTML.LoadFromString('');
  htmlEditorLocal.editorHTML.Doc.InnerHTML := '';
  htmlEditorLocal.tabHTMLEdit.TabVisible := False;
  htmlEditorLocal.tabPDFPreview.TabVisible := True;
  htmlEditorLocal.pcEditor.ActivePage := htmlEditorLocal.tabPDFPreview;

  htmlEditorLocal.LoadPdfFromStream(pPDFstream);

end;

procedure TdlgRezerv_dok.PripraviVzorce;
begin
  if VrstaPredloge = 1 // Predloga dokumenta
    then dmRezervDokumenti.PripraviPredloge(VrstaPredloge, TipPredloge, Integer(cbJezikovnaSkupina.EditValue), RezId, PogId, PogMiceGlId)
  else
  if VrstaPredloge = 2 then // Predloga emaila
  begin
    cbVzorecSporocila.Properties.OnChange := nil;
    dmRezervDokumenti.PripraviPredloge(VrstaPredloge, TipPosiljanja, Integer(cbJezikovnaSkupina.EditValue), RezId, PogId, PogMiceGlId);
    cbVzorecSporocila.Properties.OnChange := cbVzorecSporocilaPropertiesChange;
  end;
end;


procedure TdlgRezerv_dok.PodajNaborVerzij;
var
  s: string;
  i, isel: Integer;
begin


  case pVirDok of
    1: // Rezervacija
    begin
      cbVerzija.Properties.Items.Clear;
      cbVerzija.Properties.Items.Add('*');
      cbVerzijaEmail.Properties.Items.Clear;
      cbVerzijaEmail.Properties.Items.Add('*');
      dmSQL.Query('select distinct VERZIJA from REZERV_DOLOCILA '+
                  ' where REZERVACIJA_ID = '+IntToStr(RezId) +
                    ' and coalesce(VERZIJA,''*'') <> ''*'''+
                    ' and coalesce(STATUS,'' '') <> ''S'''+
                    ' order by 1', 'dbRecepc');
      if not dmSQL.Prazno then begin
        while not dmSQL.SQL.EOF do begin
          cbVerzija.Properties.Items.Add(dmSQL.SQL.FieldByName('VERZIJA').AsString);
          cbVerzijaEmail.Properties.Items.Add(dmSQL.SQL.FieldByName('VERZIJA').AsString);
          dmSQL.SQL.Next;
        end;
      end;
      cbVerzija.ItemIndex := 0;
      cbVerzijaEmail.ItemIndex := 0;

      // Osvežimo plaènike
      dmRezervDokumenti.sqlRezPlacniki.Close;
      dmRezervDokumenti.sqlRezPlacniki.ParamByName('REZERVACIJA_ID').AsInteger :=  RezId;
      dmRezervDokumenti.sqlRezPlacniki.ParamByName('VERZIJA').AsString := cbVerzija.EditText;
      dmRezervDokumenti.sqlRezPlacniki.Active := True;

      // Èe je veè kot en zapis plaènikov (prvi je brez plaènika) nastavimo prvega plaènika
      if dmRezervDokumenti.sqlRezPlacniki.RecordCount > 1 then
      begin
        cbPlacnik.Properties.ListSource.DataSet.First;
        cbPlacnik.Properties.ListSource.DataSet.Next;
        cbPlacnik.EditValue := cbPlacnik.Properties.ListSource.DataSet.FieldByName('PLACNIK_ID').Value;
      end else
      begin
        cbPlacnik.EditValue := 0;
        cbPlacnik.Enabled := False;
      end;

    end;
    3: // Pogodba
    begin
      // VERZIJE kongresov v pogodbi
      cbKongres.Clear;
      i := -1;
      isel := 0;

      dmSQL.Query('SELECT MICEGL_AI, NAZIV, DATUM_URA_OD, DATUM_URA_DO FROM MICE_GL '+
                  ' where POGODBA_ID = '+IntToStr(PogId) + ' ORDER BY NAZIV', 'dbRecepc');
      if not dmSQL.Prazno then begin
        while not dmSQL.SQL.EOF do begin
          s:= dmSQL.SQL.FieldByName('NAZIV').AsString;
          if (dmSQL.SQL.FieldByName('DATUM_URA_OD').AsVariant <> Null) and
             (dmSQL.SQL.FieldByName('DATUM_URA_DO').AsVariant <> Null)
          then s:= s + ' (' + FormatDateTime ('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime) + '-' +
                              FormatDateTime ('dd.mm.yyyy hh:nn', dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime) + ')';

          Inc(i);
          cbKongres.AddItem(s, TObject(dmSQL.SQL.FieldByName('MICEGL_AI').AsInteger));
          // Oznaèimo tistega, ki je izbran na maski pogodbe
          if PogMiceGlId = dmSQL.SQL.FieldByName('MICEGL_AI').AsInteger then isel := i;

          dmSQL.SQL.Next;
        end;
        cbKongres.ItemIndex := isel;

        dmRezervDokumenti.sqlMicePlacniki.Close;
        dmRezervDokumenti.sqlMicePlacniki.ParamByName('MICEGL_AI').AsInteger := PogMiceGlId;
        dmRezervDokumenti.sqlMicePlacniki.Active := True;
        cbPlacnik.EditValue := 0;
      end;
    end;
  end;

end;

function TdlgRezerv_dok.CleanDelphiLineBreaks (pString: WideString): WideString;
begin
  Result := StringReplace(pString,'#$D#$A','',[rfReplaceAll]);
end;

function TdlgRezerv_dok.ConvertDelphiLineBreaksToHTML (pString: WideString): WideString;
begin
  Result := StringReplace(pString,'#$D#$A','<br />',[rfReplaceAll]);
end;

//procedure TdlgRezerv_dok.HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer; pShowMessages: Boolean; pSenderEml, pReplyToEml: string);
//begin
//  HitroPosiljanjeDokumentacije(pPredlogaID, pDokumentiIdList, pTipPosiljanja, pRezId, pShowMessages, pSenderEml, pReplyToEml, 0, 1);
//end;

procedure TdlgRezerv_dok.HitroPosiljanjeDokumentacije(pPredlogaID: Integer; pDokumentiIdList: TStringList; pTipPosiljanja: Integer; pRezId: Integer; pShowMessages: Boolean; pSenderEml, pReplyToEml: string; pPogId: Integer; pVirDokLoc: Integer);
begin
  HitroPosiljanjeDokumentacije(pPredlogaID, pDokumentiIdList, pTipPosiljanja, pRezId, pShowMessages, pSenderEml, pReplyToEml, pPogId, pVirDokLoc, 0);
end;

procedure TdlgRezerv_dok.HitroPosiljanjeDokumentacije(pPredlogaID: Integer;
                                                                    pDokumentiIdList: TStringList;
                                                                    pTipPosiljanja: Integer;
                                                                    pRezId: Integer;
                                                                    pShowMessages: Boolean;
                                                                    pSenderEml, pReplyToEml: string;
                                                                    pPogId: Integer;
                                                                    pVirDokLoc: Integer;
                                                                    pKongresId: Integer);
var
  html, zadeva: WideString;
  v, r, t, eml_prejemnik, eml_posiljatelj, eml_posiljatelj_naziv, eml_replyto, eml_skp: string;
  recID, i, jezik_sk, tip_dok: Integer;
  imeDok, currVer, eml, emlNaziv, tekst: string;
  flgOK: Boolean;
begin

  // Najdemo predlogo
//  if dmRezervDokumenti.sqlRezDokPredloga.Locate('REZERV_DOK_PREDLOGA_AI', pPredlogaID) then
//  begin
  sqlWork.Close;
  sqlWork.SQL.Text := 'SELECT * FROM REZERV_DOK_PREDLOGA WHERE REZERV_DOK_PREDLOGA_AI = ' + IntToStr(pPredlogaID);
  sqlWork.Open();
  if sqlWork.RecordCount > 0 then
  begin

    TipPosiljanja := pTipPosiljanja;
    dmRezervDokumenti.PripraviEmailNaslove(pPredlogaID);

    // Jezikovna skupina predloge
    jezik_sk := sqlWork.FieldByName('JEZIKOVNA_SKUPINA').AsInteger;

    // Priprava pošiljatelja
    eml := '';
    emlNaziv := '';
    if pSenderEml <> '' then   // Èe je podan preko parametra potem vzami tistega drugaèe ga dobimo po klasiènem postopku
    begin
      eml := pSenderEml;
      emlNaziv := pSenderEml;
    end
    else dmRezervDokumenti.VrniPosiljateljEmail(eml, emlNaziv);
    eml_posiljatelj := eml;
    eml_posiljatelj_naziv := emlNaziv;

    // Priprava ReplyTo
    eml := '';
    emlNaziv := '';
    if pReplyToEml <> '' then
    begin
      eml := pReplyToEml;
      emlNaziv := pReplyToEml;
    end else dmRezervDokumenti.VrniReplyToEmail(eml, emlNaziv);
    eml_replyto := eml;

    // Prejemniki
    eml_prejemnik := '';
    emlNaziv := '';

    if eml_prejemnik = '' then
    begin
      case pVirDokLoc of
        1: // Rezervacija
        begin
           // Poberemo prejemnike iz nastavitev
          dmRezervDokumenti.VrniPrejemnikEmail(eml_prejemnik, emlNaziv);
          // Èe tam ne obstaja ga vzami iz glave rezervacije
          if (eml_prejemnik = '') or (eml_prejemnik = 'EMPTY') then eml_prejemnik := dmGlaveRezervacij.tblGlaveRezervacijEMAIL.Text;
        end;
        3: // Pogodba - kongres
        begin
          dmSQL.Query('SELECT KON_EMAIL FROM MICE_GL WHERE MICEGL_AI = ' + IntToStr(pKongresId), 'DBRECEPC');
          if not dmSQL.Prazno then eml_prejemnik := dmSQL.SQL.Fields[0].AsString;
        end;
      end;
    end;

     // Èe je izbrano, da pošljemo kopijo pošiljatelju ga dodamo med skp prejemnike
    eml_skp := '';
    if dmRezervDokumenti.jePosiljateljMedPrejemniki and (eml_posiljatelj <> '') then
    begin
      eml_skp := eml_posiljatelj;
    end;

    // Dodamo še mail (èe ne obstaja) za bcc iz parametra E_MAIL POSLJI BCC NA NASLOV
    if Email_poslji_bcc_na_mail_prm <> '' then
    begin
      if (eml_skp = '')
        then eml_skp := Email_poslji_bcc_na_mail_prm
      else
      begin
        if not ContainsText(eml_skp, Email_poslji_bcc_na_mail_prm)
          then eml_skp := eml_skp + ';' + Email_poslji_bcc_na_mail_prm;
      end;
    end;

    // Zadeva
    zadeva := sqlWork.FieldByName('SUBJECT').AsWideString;

    // Priprava emaila
    html := sqlWork.FieldByName('VSEBINA').AsWideString;

    // Konverzija vsebine maila
    v := '';
    r := '';
    t := '*';

    case pVirDokLoc of
      1: // Rezervacija
      begin
        dmDolocila.IzpisVWord(-1, 0, False, False, 2, v, html, r, t, jezik_sk, -1);
      end;
      3: // Pogodba
      begin
        if Self.Visible
          then UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  jezik_sk, pPredlogaID, html)
          //Èe se HitroPosiljanjeDokumentacije za MICE kdaj klièe brez prikaza okna, je bolj varno uporabiti parameter pPogId
          else UnitPosiljDok.KonvertirajHTMLmice(pPogId, pKongresId, PogMicePlacnikId,  jezik_sk, pPredlogaID, html);
//          then UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  jezik_sk, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, html)
//          else UnitPosiljDok.KonvertirajHTMLmice(PogId, pKongresId, PogMicePlacnikId,  jezik_sk, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, html);
      end;
    end;

    if Self.Visible then
    begin
      htmlEditorLocal.editorHTML.LoadFromString(html);
      htmlEditorLocal.editorHTML.Doc.InnerHTML := html;
      htmlEditorLocal.editorHTML.Doc.Refresh;
      html := htmlEditorLocal.editorHTML.Doc.InnerHTML;
      htmlEditorLocal.editorHTML.SetCaret(0,0);
      if htmlEditorLocal.editorHTML.CanFocus then htmlEditorLocal.editorHTML.SetFocus;
    end;

    // Konverzija zadeve
    if ContainsText(zadeva, '##') or ContainsText(zadeva, '$$') then
    begin
//      dmDolocila.IzpisVWord(-1, 0, False, False, 2, v, zadeva, r, t, PrivzetaJS);  // Popravek - vzami JS iz predloge - ZL 19.01.2023
      case pVirDokLoc of
        1: // Rezervacija
        begin
          dmDolocila.IzpisVWord(-1, 0, False, False, 2, v, zadeva, r, t, jezik_sk, -1);
        end;
        3: // Pogodba
        begin
          if Self.Visible
            then UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  jezik_sk, pPredlogaID, zadeva)
            //Èe se HitroPosiljanjeDokumentacije za MICE kdaj klièe brez prikaza okna, je bolj varno uporabiti parameter pPogId
            else UnitPosiljDok.KonvertirajHTMLmice(pPogId, pKongresId, PogMicePlacnikId,  jezik_sk, pPredlogaID, zadeva);
//          then UnitPosiljDok.KonvertirajHTMLmice(PogId, PogMiceGlId, PogMicePlacnikId,  jezik_sk, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, zadeva)
//          else UnitPosiljDok.KonvertirajHTMLmice(PogId, pKongresId, PogMicePlacnikId,  jezik_sk, dmRezervDokumenti.sqlRezDokPredlogaREZERV_DOK_PREDLOGA_AI.AsInteger, zadeva);
        end;
      end;
    end;

    // Kontrole pred pošiljanjem

    case pVirDokLoc of
      1: // Rezervacija
      begin
        tekst := 'REZERVACIJE - REZ:'+ IntToStr(pRezId);
      end;
      3: // Pogodba
      begin
        tekst := 'POGODBE - POG:'+ IntToStr(pPogId) + ' DOGODEK:' + IntToStr(pKongresId) ;
      end;
    end;

    flgOK := True;
    if flgOK and (Length(html) < 20) then
    begin
      if pShowMessages
        then ShowMessage('Vsebina sporoèila ne sme biti prazna!')
        else dmKronologija.VpisiKronologijo(TrenutniObrat, AppGlob.Uporabnik, Now,'HITRO POŠILJANJE DOKUMENTACIJE ' + tekst + ' NAPAKA: Vsebina sporoèila ne sme biti prazna');
      flgOK := False;
    end;
    if flgOK and (eml_prejemnik = '') then
    begin
      if pShowMessages
        then ShowMessage('Prejemnik je obvezen!')
        else dmKronologija.VpisiKronologijo(TrenutniObrat, AppGlob.Uporabnik, Now,'HITRO POŠILJANJE DOKUMENTACIJE ' + tekst + ' NAPAKA: Prejemnik je obvezen');
      flgOK := False;
    end;
    if flgOK and (eml_posiljatelj = '') then
    begin
      if pShowMessages
        then ShowMessage('Pošiljatelj je obvezen!')
        else dmKronologija.VpisiKronologijo(TrenutniObrat, AppGlob.Uporabnik, Now,'HITRO POŠILJANJE DOKUMENTACIJE ' + tekst + ' NAPAKA: Pošiljatelj je obvezen');
      flgOK := False;
    end;
    if flgOK and (zadeva = '') then
    begin
      if pShowMessages
        then ShowMessage('Zadeva sporoèila je obvezen podatek!')
        else dmKronologija.VpisiKronologijo(TrenutniObrat, AppGlob.Uporabnik, Now,'HITRO POŠILJANJE DOKUMENTACIJE ' + tekst + ' NAPAKA: Zadeva sporoèila je obvezen podatek');
      flgOK := False;
    end;
    if flgOK and (pDokumentiIdList.Count = 0) then
    begin
      if pShowMessages then
      begin
        if (MessageDlg('Noben dokument ni izbran! Nadaljujem?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
          then flgOK := True
          else flgOK := False;
      end;
    end;

    if flgOK and pShowMessages
      then flgOK := MessageDlg('Ali ste preprièani, da želite poslati sporoèilo?' + sLineBreak + sLineBreak + 'Prejemnik: ' + eml_prejemnik, mtConfirmation, [mbYes, mbNo], 0) = mrYes;

    if flgOK then
    begin
      // Dobim ID sporoèila
      sqlWork.Close;
      sqlWork.SQL.Clear;
      if MsSql
      then sqlWork.SQL.Text := 'SELECT NEXT VALUE FOR REZERV_POSILJ_DOK_SEQ'
      else sqlWork.SQL.Text := 'SELECT REZERV_POSILJ_DOK_SEQ.NEXTVAL FROM DUAL';
      sqlWork.Open();
      recID  := sqlWork.Fields[0].AsInteger;

      // Kreiramo osnovni zapis z vsebino maila
      if not dmRezervDokumenti.sqlRezPoslano.Active then dmRezervDokumenti.sqlRezPoslano.Active := True;
      dmRezervDokumenti.sqlRezPoslano.Insert;
      dmRezervDokumenti.sqlRezPoslanoREZERV_POSILJ_DOK_AI.AsInteger := recID;
      case pVirDokLoc of
        1: // Rezervacija
        begin
          dmRezervDokumenti.sqlRezPoslanoREZERVACIJA_ID.AsInteger := pRezId;
          dmRezervDokumenti.sqlRezPoslanoPOGODBA_ID.AsInteger := 0;
          dmRezervDokumenti.sqlRezPoslanoMICEGL_AI.AsInteger := 0;
        end;
        3: // Pogodba
        begin
          dmRezervDokumenti.sqlRezPoslanoREZERVACIJA_ID.AsInteger := 0;
          dmRezervDokumenti.sqlRezPoslanoPOGODBA_ID.AsInteger := pPogId;
          dmRezervDokumenti.sqlRezPoslanoMICEGL_AI.AsInteger := pKongresId;
        end;
      end;
//      dmRezervDokumenti.sqlRezPoslanoREZERVACIJA_ID.AsInteger := pRezId;
//      dmRezervDokumenti.sqlRezPoslanoPOGODBA_ID.AsInteger := pPogId;
      dmRezervDokumenti.sqlRezPoslanoTIP_POSILJANJA.AsInteger := TipPosiljanja;
      dmRezervDokumenti.sqlRezPoslanoDATUM_KREIRANJA.AsDateTime := Now;
      dmRezervDokumenti.sqlRezPoslanoOSEBA_ID.AsInteger := AppGlob.Uporabnik;
      dmRezervDokumenti.sqlRezPoslanoJEZIKOVNA_SKUPINA.AsInteger := jezik_sk;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_PREJEMNIK.AsString := eml_prejemnik;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_POSILJATELJ.AsString := eml_posiljatelj;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_REPLYTO.AsString := eml_replyto;
      dmRezervDokumenti.sqlRezPoslanoNASLOV_SKP.AsString := eml_skp;
      dmRezervDokumenti.sqlRezPoslanoSUBJECT.AsString := zadeva;
      dmRezervDokumenti.sqlRezPoslanoSPOROCILO.AsWideString := html;
      dmRezervDokumenti.sqlRezPoslanoSTATUS.AsInteger := 0;
      dmRezervDokumenti.sqlRezPoslano.Post;

      // Vsako izbrano prilogo oz dokument zapiše v bazo
      sqlWork.Close;
      sqlWork.SQL.Clear;
      sqlWork.SQL.Text := 'INSERT INTO REZERV_POSILJ_DOK_VR (REZERV_POSILJ_DOK_AI, VRSTA_DOKUMENTA, DOKUMENT_ID, POT_DOKUMENT) ' +
                          'VALUES (:REZERV_POSILJ_DOK_AI, :VRSTA_DOKUMENTA, :DOKUMENT_ID, :POT_DOKUMENT)';
      // Pri hitrem pošiljanju brez prilog
//      for i := 0 to grdExtDok_tv.Controller.SelectedRecordCount - 1 do
//      begin
//        imeDok := grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvPOT_DOKUMENT.Index];
//        sqlWork.Close;
//        sqlWork.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := recID;
//        sqlWork.ParamByName('VRSTA_DOKUMENTA').AsInteger := 3; // Reklame oz priloge
//        sqlWork.ParamByName('DOKUMENT_ID').AsInteger := Integer(grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvREZERV_DOK_PREDLOGA_AI.Index]) ;
//  //        sqlWork.ParamByName('POT_DOKUMENT').AsString := FPotZaWord + 'Priloge\' + grdExtDok_tv.DataController.Values[grdExtDok_tv.Controller.SelectedRecords[i].RecordIndex, grdExtDok_tvFileName.Index];
//        sqlWork.ParamByName('POT_DOKUMENT').AsString := imeDok;
//        sqlWork.ExecSQL;
//
//      end;

      // Vsaki izbrani dokument:
      // - konvertiramo v pdf
      // - shranimo v file system
      // - shranimo v bazo explicitno pot
      for i := 0 to pDokumentiIdList.Count - 1 do
      begin

        dmSQL.Query('SELECT VSEBINA, POT_DOKUMENT, TIP_DOKUMENT FROM REZERV_DOKUMENTI WHERE DOKUMENT_AI = ' + pDokumentiIdList[i], 'dbRecepc');
        if not dmSQL.Prazno then
        begin
          if dmSQL.SQL.FieldByName('TIP_DOKUMENT').AsString = 'DOK' then  // Lasten dokument
          begin
            imeDok := IncludeTrailingPathDelimiter(PotDokumentiWord_prm) + dmSQL.SQL.FieldByName('POT_DOKUMENT').AsString;
            tip_dok := 4; // Lasten dokument
          end else
          begin  // ROS dokument
            html := dmSQL.SQL.Fields[0].AsWideString;
            imeDok := FPotZaWord + 'Dokument\' + dmSQL.SQL.FieldByName('POT_DOKUMENT').AsString + '.pdf';
            tip_dok := 1; // Dokument
            // Konverzija in shranjevanje PDF èe pdf še ne obstaja
            if not FileExists(imeDok) then htmlEditorLocal.SavePDFToFile(imeDok, html);
          end;
          // TODO: Tukaj dodaj kontrolo èe datoteka obstaja

          // Zapis v bazo
          sqlWork.Close;
          sqlWork.ParamByName('REZERV_POSILJ_DOK_AI').AsInteger := recID;
          sqlWork.ParamByName('VRSTA_DOKUMENTA').AsInteger := tip_dok;
          sqlWork.ParamByName('DOKUMENT_ID').AsInteger := StrToInt(pDokumentiIdList[i]);
          sqlWork.ParamByName('POT_DOKUMENT').AsString := imeDok;
          sqlWork.ExecSQL;

        end;
      end;

      sqlWork.Close;

      // Spremenimo status v pripravljeno za pošiljanje
      dmSQL.Exec('UPDATE REZERV_POSILJ_DOK SET STATUS = 1 WHERE REZERV_POSILJ_DOK_AI = ' + IntToStr(recID), 'dbRecepc');

      // Nastavimo številko rezervacije zaradi refresha
      RezId := pRezId;

      PosljiEmailDokumentacije(recID, False, emlNaziv);

      case pVirDokLoc of
      1: // Rezervacija
      begin
        dmKronologija.VpisiKronologijo(TrenutniObrat,
                               AppGlob.Uporabnik, Now,
                               'HITRO POŠILJANJE DOKUMENTACIJE REZERVACIJE - REZ:'+
                               IntToStr(RezId) + ' - EMAIL:' + zadeva + ' - ' + eml_prejemnik);
      end;
      3: // Pogodba
      begin
        dmKronologija.VpisiKronologijo(TrenutniObrat,
                               AppGlob.Uporabnik, Now,
                               'HITRO POŠILJANJE DOKUMENTACIJE POGODBE - POG:'+
                               IntToStr(PogId) + 'DOGODEK:' + IntToStr(pKongresId) + ' - EMAIL:' + zadeva + ' - ' + eml_prejemnik);
      end;
    end;

    end;
  end;
end;

function TdlgRezerv_dok.PreveriPotDatoteke(pFilePath: string): string;
var filename, arhivpath: string;
begin
  // Preveri èe datoteka obstaja med Dokumenti. Èe ne obstaja pa preveri èe obstaja v arhivu
  // Èe datoteke
  if FileExists(pFilePath)
    then Result := pFilePath
  else
  begin
    if PotZaStareDokumente_prm <> '' then
    begin
      filename := ExtractFileName(pFilePath);
      arhivpath := PotZaStareDokumente_prm + filename;
      if FileExists(arhivpath)
        then Result := arhivpath
        else Result := '';
    end
    else Result := '';
  end;
end;

end.
