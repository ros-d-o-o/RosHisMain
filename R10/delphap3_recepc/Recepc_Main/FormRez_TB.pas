unit FormRez_TB;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxContainer, cxDataUtils,
  dxDateRanges, Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit, Vcl.Buttons,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, Vcl.ExtCtrls, Vcl.ComCtrls, cxLabel,
  dxScrollbarAnnotations;

type
  TfrmRez_TB = class(TfrmEmpty)
    pnlGlava: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1emso: TcxGridDBColumn;
    cxGrid1DBTableView1ime: TcxGridDBColumn;
    cxGrid1DBTableView1priimek: TcxGridDBColumn;
    cxGrid1DBTableView1Vr_TB: TcxGridDBColumn;
    cxGrid1DBTableView1znesek: TcxGridDBColumn;
    cxGrid1DBTableView1docnumber: TcxGridDBColumn;
    cxGrid1DBTableView1IsDonor: TcxGridDBColumn;
    cxGrid1DBTableView1prijava_id: TcxGridDBColumn;
    cxGrid1DBTableView1gost_id: TcxGridDBColumn;
    cxGrid1DBTableView1IdNO: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Label24: TLabel;
    Label23: TLabel;
    btnDonator_vpisi: TSpeedButton;
    btnDonator_brisi: TSpeedButton;
    btnStornoTB: TSpeedButton;
    cxGrid1DBTableView1Vr_TB21: TcxGridDBColumn;
    cxGrid1DBTableView1znesek21: TcxGridDBColumn;
    cxGrid1DBTableView1docnumber21: TcxGridDBColumn;
    cxStyleTB: TcxStyleRepository;
    cxStyle20: TcxStyle;
    cxStyle21: TcxStyle;
    Panel1: TPanel;
    cxLabel2: TcxLabel;
    cxLabel1: TcxLabel;
    function GetEditorWC(AControl: TWinControl): TcxCustomEdit;
    procedure cxGrid1DBTableView1EditChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxGrid1DBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure cxGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnStornoTBClick(Sender: TObject);
    procedure btnDonator_vpisiClick(Sender: TObject);
    procedure btnDonator_brisiClick(Sender: TObject);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    editingGridControl: TwinControl; // Variabla, ki drži kontrolo, ki se ureja v gridu
    procedure PostaviDataSet_tblGosti;
    procedure OdpriSeznam;
    function NovaPozicijaPlacila(ID,Zap:Integer):Integer;
    function RezervirajBon(ID,P_ID : Integer; var DocNumber : string) : boolean;
    function RezervirajBonDonor(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string; vrstabona:Integer=1) : boolean;
    procedure ZapisiPlaciloTB(PrijavaID,
                              P_ID,M_ID, IdNO : integer;
                              emso, ime, priimek : string;
                              Znesek : Double;
                              Dat1,Dat2 : TDateTime;
                              TipPlacila : Integer;
                              DocNum : string);
    function StornoTB(ID : integer) : boolean;
  public
    { Public declarations }
    tb_Soba : integer;
    tb_Obrat : integer;
    tb_Prijave : string
  end;

var
  frmRez_TB: TfrmRez_TB;

implementation

{$R *.dfm}

uses DataSQL, Service1,uServiceProvider, UnitListeREC, U_TB, {Globals,} UnitPrevod,
  Global_params, Appglob, DataOdjava, DataKronologija, RecpGlob, FormDelamPozor;

function TfrmRez_TB.GetEditorWC(AControl: TWinControl): TcxCustomEdit;
//var
// AControl: TWinControl;
begin
  Result := nil;
//  AControl := Screen.ActiveControl;

  if Supports(AControl, IcxInnerEditHelper) or Supports(AControl, IcxContainerInnerControl)
  then Result := TcxCustomEdit(AControl.Owner)
  else if AControl is TcxCustomEdit
  then Result := TcxCustomEdit(AControl);
end;

function TfrmRez_TB.RezervirajBon(ID,P_ID : Integer; var DocNumber : string) : boolean;
begin
  Result := true;

  Result := tb_RezervirajBon(ID,P_ID, DocNumber);

end;

function TfrmRez_TB.RezervirajBonDonor(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber : string; vrstabona:Integer=1) : boolean;
begin
  Result := true;
  if vrstabona=1 then
    Result := tb_RezervirajDonorBon(ID,P_ID, pemso, pime, ppriimek, pznesek, DocNumber)
//  else
//    Result := tb_RezervirajDonorBon21(ID,P_ID, pemso, pime, ppriimek, pznesek, DocNumber)

end;

function TfrmRez_TB.NovaPozicijaPlacila(ID,Zap:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
              ' where RACUN_ID='+IntToStr(ID)+
                ' and RACUN_ZAP='+IntToStr(Zap), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;


procedure TfrmRez_TB.ZapisiPlaciloTB(PrijavaID,
                                     P_ID,M_ID, IdNO : integer;
                                     emso, ime, priimek : string;
                                     Znesek : Double;
                                     Dat1,Dat2 : TDateTime;
                                     TipPlacila : integer;
                                     DocNum : string);
var
  Pozicija : integer;
  Stavek, ZnesPlac_str : string;
begin
//  with dmOdjava do begin
    Pozicija := NovaPozicijaPlacila(0,0);

//    if P_ID=0 then begin
//      P_ID := Pozicija;
//      dsGostiTB.DataSet.Edit;
//      dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := P_ID;
//      dsGostiTB.DataSet.Post;
//    end;

    str(Znesek:13:2,ZnesPlac_str);

    if M_ID=0 then begin // master
      emso := '';
      ime := '';
      priimek := '';
    end;

    Stavek :=  'INSERT INTO RACUNI_PLACILA '+
               '( RACUN_ID, RACUN_ZAP, POZICIJA, '+
                 'TIP_PLACILO_ID, '+
                 'ZNESEK, NETO_ZNESEK, PROVIZIJA, '+
                 'STATUS, DATUM_UPDATE, OBRAT_ID, OSEBA_ID, '+
                 'DEVIZNI_ZNESEK, DEVIZNI_NETO_ZNESEK, VALUTA_ID, TECAJ, '+
                 'REZERVACIJA_ID, '+
                 'STEVILKA, STR_MESTO, CMP_GOST_ID,LIKVIDATOR, '+
                 'TB_1, TB_2, TB_3, TB_D1, TB_D2, TB_DN_R, TB_DN_D ) '+
               'VALUES ('+IntToStr(0)+','+
                          IntToStr(0)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(TipPlacila)+','+
                          ZnesPlac_str+','+
                          ZnesPlac_str+','+
                          IntToStr(0)+','+
                          IntToStr(0)+','+
                          FormatSQLDateTime(Now)+','+
                          IntToStr(tb_Obrat)+','+
                          IntToStr(AppGlob.Uporabnik)+','+
                          ZnesPlac_str+','+
                          ZnesPlac_str+','+
                          IntToStr(VodilnaValuta_prm)+','+
                          IntToStr(1)+','+
                          IntToStr(-PrijavaID)+','+
                          #39+DocNum+#39+','+
                          IntToStr(IdNO)+','+
                          IntToStr(P_ID)+','+
                          IntToStr(M_ID)+','+
                          #39+emso+#39+','+
                          #39+ime+#39+','+
                          #39+priimek+#39+','+
                          FormatSQLDateTime(Dat1)+','+
                          FormatSQLDateTime(Dat2)+','+
                          #39+DocNum+#39+','+
                          'null)';

      dmSQL.Exec(Stavek, 'dbRecepc');

//  end;
end;


procedure TfrmRez_TB.btnDonator_brisiClick(Sender: TObject);
begin
  if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
     (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '') AND
     (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '') then begin

    if Application.MessageBox(PChar(PrevedenTekst('Potrdi brisanje donatorja')), PChar(PrevedenTekst('Brisanje')),
                              MB_ICONINFORMATION+MB_YESNO) = IDYES then

    dmOdjava.dsGostiTB.DataSet.Delete;
  end
  else if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
          ((dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '') OR
           (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString <> '')) then begin

    if StornoTB(0) then
      dmOdjava.dsGostiTB.DataSet.Delete;

  end;
end;

procedure TfrmRez_TB.btnDonator_vpisiClick(Sender: TObject);
var
  Master : integer;
  Datum1,Datum2 : TdateTime;
  IdNO : Integer;
begin
  if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then begin

    Master := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
    IdNO   := dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger;
    Datum1 := dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime;
    Datum2 := dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime;

    dmOdjava.dsGostiTB.DataSet.Append;  // .Insert;
    dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := IdNO;
    dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := true;
    dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger := Master;
    dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime := Datum1;
    dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime := Datum2;

    cxGrid1DBTableView1.Controller.FocusedColumnIndex := 0;

  end;
end;

procedure TfrmRez_TB.btnOkClick(Sender: TObject);
var
  DocNumber : string;
  OK, obdelan : boolean;
  Bookmark_TB : TBookmark;
  PrijavaID : Integer;

  pemso, pime, ppriimek: string;
  pznesek: currency;
begin
  OK := false;
  if MessageDlg(PrevedenTekst('Potrdi rezervacijo turistiènih bonov?'), mtWarning,[mbYes,mbNo],0)=mrYes then begin

    OK := true;

    dmOdjava.dsGostiTB.DataSet.First;

    frmDelamPozor.PrikazOpozorilo('  Rezervacija turistiènih bonov ','Delam...');

    while not dmOdjava.dsGostiTB.DataSet.EOF do begin

// zapis TB2020
      if (dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat <> 0) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString='') then begin

        obdelan := false;
        PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
        if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then begin

          PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger;
          Bookmark_TB := dmOdjava.dsGostiTB.DataSet.Bookmark;
          pemso := dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
          pime := dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
          ppriimek := dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
          pznesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat;

          if dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger, []) then
            obdelan := RezervirajBonDonor(0,PrijavaID, pemso, pime, ppriimek, pznesek, DocNumber);

          dmOdjava.dsGostiTB.DataSet.Bookmark := Bookmark_TB;
        end
        else
          obdelan := RezervirajBon(0,PrijavaID, DocNumber);


        if obdelan then begin

          dmOdjava.dsGostiTB.DataSet.Edit;
          dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString := DocNumber;
          dmOdjava.dsGostiTB.DataSet.Post;



          ZapisiPlaciloTB(PrijavaID,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime,
                          PlaciloTB_prm,
                          DocNumber);

          dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                           'REZERVACIJA TB PRIJAVA    - P:'+
                           IntToStr(PrijavaID)+
                           ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                                 dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                           ' - TB:' + DocNumber+'  '+
                           FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat));

        end
        else
          OK := false;

      end;

// zapis TB2021
      if (dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat <> 0) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber21').AsString='') then begin

        obdelan := false;
        PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;
        if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then begin

          PrijavaID := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger;
          Bookmark_TB := dmOdjava.dsGostiTB.DataSet.Bookmark;
          pemso := dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
          pime := dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
          ppriimek := dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
          pznesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat;

          if dmOdjava.dsGostiTB.DataSet.Locate('prijava_id', dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger, []) then
//            obdelan := RezervirajBonDonor(0,PrijavaID, pemso, pime, ppriimek, pznesek, DocNumber);
            obdelan := tb_Bon21vse(2,0,PrijavaID, pemso, pime, ppriimek, pznesek, '', DocNumber);

          dmOdjava.dsGostiTB.DataSet.Bookmark := Bookmark_TB;
        end
        else
//          obdelan := RezervirajBon(0,PrijavaID, DocNumber);
          obdelan := tb_Bon21vse(2,0,PrijavaID, '', '', '', 0, '', DocNumber);


        if obdelan then begin

          dmOdjava.dsGostiTB.DataSet.Edit;
          dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString := DocNumber;
          dmOdjava.dsGostiTB.DataSet.Post;



          ZapisiPlaciloTB(PrijavaID,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime,
                          dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime,
                          PlaciloTB21_prm,
                          DocNumber);

          dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                           'REZERVACIJA TB PRIJAVA    - P:'+
                           IntToStr(PrijavaID)+
                           ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                                 dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                           ' - TB21:' + DocNumber+'  '+
                           FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat));

        end
        else
          OK := false;

      end;




      dmOdjava.dsGostiTB.DataSet.Next;

    end;

    frmDelamPozor.Close;

    if not OK then
      cxGrid1.SetFocus;

  end;

  if OK then
    inherited;
end;

function TfrmRez_TB.StornoTB(ID : integer) : boolean;
var
  odgovorWS: ResponseType;
  DocNumber : string;
  Prijava : Integer;
  OK : boolean;
begin
  Result := false;
  OK := false;

  if (
     ( (ID=0) AND ((dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '') OR
                   (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString <> '') ) )
     OR
     ( (ID=1) AND ((dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '')  ) )
     OR
     ( (ID=2) AND ((dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString <> '')  ) )

     ) AND
    (MessageDlg(PrevedenTekst('Potrdi storniranje rezervacije turistiènega bona?'), mtWarning,[mbYes,mbNo],0)=mrYes) then begin

//  if (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '') and
//     (MessageDlg(PrevedenTekst('Potrdi storniranje rezervacije turistiènega bona?'), mtWarning,[mbYes,mbNo],0)=mrYes) then begin

{TB20}
    if (ID in [0,1]) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '') then begin

      DocNumber := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString;
      if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then
        Prijava := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger
      else
        Prijava := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;

      if tb_StornoBon(0,Prijava, IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger), DocNumber) then begin

  //      dmsql.exec('delete from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(-dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger),'DBRECEPC');
        dmsql.exec('delete from RACUNI_PLACILA '+
                   ' where REZERVACIJA_ID='+IntToStr(-Prijava) +
                     ' and STEVILKA='''+DocNumber+'''','DBRECEPC');


        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                         'STORNO REZERVACIJE TB PRIJAVA    - P:'+
                         IntToStr(Prijava)+
                         ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                               dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                         ' - TB:' + DocNumber+'  '+
                         FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat));

        dmOdjava.dsGostiTB.DataSet.Edit;

        dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString := '';
        dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat := 0;
        if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
           (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '') AND
           (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '') then
          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := 0;
        dmOdjava.dsGostiTB.DataSet.Post;


        OK := true;
      end;
    end;

{TB21}
    if (ID in [0,2]) AND (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString <> '') then begin

      DocNumber := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString;
      if dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger<>0 then
        Prijava := dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger
      else
        Prijava := dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger;

      if tb_StornoBon21(0,Prijava, IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger), DocNumber) then begin

  //      dmsql.exec('delete from RACUNI_PLACILA where REZERVACIJA_ID='+IntToStr(-dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger),'DBRECEPC');
        dmsql.exec('delete from RACUNI_PLACILA '+
                   ' where REZERVACIJA_ID='+IntToStr(-Prijava) +
                     ' and STEVILKA='''+DocNumber+'''','DBRECEPC');


        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                         'STORNO REZERVACIJE TB PRIJAVA    - P:'+
                         IntToStr(Prijava)+
                         ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                               dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                         ' - TB21:' + DocNumber+'  '+
                         FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat));

        dmOdjava.dsGostiTB.DataSet.Edit;

        dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString := '';
        dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat := 0;
        if (dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true) AND
           (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '') AND
           (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '') then
          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := 0;
        dmOdjava.dsGostiTB.DataSet.Post;


        OK := true;
      end;
    end;


    if OK then begin

      dmOdjava.dsGostiTB.DataSet.Edit;

//      odgovorWS:=GetService1Soap.HisTbBalance(AppGlob.Uporabnik,
//                                              IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
//                                              dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
//                                              dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
//                                              dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
//                                              ''{rosref});
{TB21}
      odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(AppGlob.Uporabnik,
                                                IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                                dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                                                dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                                                dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                                                ''{rosref});
      if odgovorWS.fault='' then begin
        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);
      end;

      dmOdjava.dsGostiTB.DataSet.Post;


      Result := true;

    end;
  end;
end;

procedure TfrmRez_TB.btnStornoTBClick(Sender: TObject);
var
  col: TcxGridDBColumn;
  OK : integer;
begin

  col := cxGrid1DBTableView1.Columns[cxGrid1DBTableView1.Controller.FocusedColumnIndex];


  if (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString <> '') AND
     (dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString <> '') then begin

    if col.Index = cxGrid1DBTableView1znesek.Index then begin
      OK := MessageDlg('TURISTIÈNI BON 2020'+#13#10#13#10+
                       'Potrdi storniranje rezervacije turistiènega bona?', mtWarning,[mbYes,mbYesToAll,mbNo],0);

      if OK = mrYes then
        StornoTB(1)
      else if OK = mrYesToAll then
        StornoTB(0);

    end
    else begin
      OK := MessageDlg('TURISTIÈNI BON 2021'   +#13#10#13#10+
                       'Potrdi storniranje rezervacije turistiènega bona?', mtWarning,[mbYes,mbYesToAll,mbNo],0);

      if OK = mrYes then
        StornoTB(2)
      else if OK = mrYesToAll then
        StornoTB(0);

    end;

  end
  else
    StornoTB(0);

end;

procedure TfrmRez_TB.cxGrid1DBTableView1EditChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
// Zapišemo kontrolo, ki jo urejamo
  editingGridControl := Screen.ActiveControl;
end;

procedure TfrmRez_TB.cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  col: TcxGridDBColumn;
  curRecIndex : integer;

begin
//  col := cxGrid1DBTableView1.Columns[AItem.Index];
//    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;
//
//  if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index]
end;

procedure TfrmRez_TB.cxGrid1DBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  odgovorWS: ResponseType;

  col: TcxGridDBColumn;
  curRecIndex : integer;
  emso, ime, priimek : string;
  znesek : Currency;
  VrTB : Double;
begin
  col := cxGrid1DBTableView1.Columns[AItem.Index];

  if (col.Index = cxGrid1DBTableView1emso.Index) OR
     (col.Index = cxGrid1DBTableView1ime.Index) OR
     (col.Index = cxGrid1DBTableView1priimek.Index) then begin


    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index]<>null then
      emso := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index];
    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1ime.Index]<>null then
      ime := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1ime.Index];
    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1priimek.Index]<>null then
      priimek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1priimek.Index];


    if col.Index = cxGrid1DBTableView1emso.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then emso := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else emso := '';

  //      emso := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1emso.Index];
  //      emso := TcxTextEdit(GetEditor).EditValue;
    end;

    if col.Index = cxGrid1DBTableView1ime.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then ime := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else ime := '';
    end;

    if col.Index = cxGrid1DBTableView1priimek.Index then begin
     if TcxTextEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then priimek := TcxTextEdit(GetEditorWC(editingGridControl)).EditValue
       else priimek := '';
    end;


    if (emso<>'') AND (ime<>'') AND (priimek<>'') then begin
{TB21}
      odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(AppGlob.Uporabnik,
                                                IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                                emso,
                                                ime,
                                                priimek,
                                                '');
      if odgovorWS.fault='' then begin
        cxGrid1DBTableView1.DataController.PostEditingData;

//        if not TryStrToFloat(odgovorWS.data1,VrTB) then
//          if not TryStrToFloat(vvVejico(odgovorWS.data1),VrTB) then
//            VrTB := 0;

        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
        dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);

        if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then
//          dmSQL.Exec('update GOST set EMSO = '''+emso+''' where GOST_ID = '+FloatToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat), 'DBRECEPC');
          dmSQL.Exec('update GOST set EMSO = '''+emso+''', OSEBA_ID_SPREMEMBE = '+IntToStr(AppGlob.Uporabnik) +
                     ' where GOST_ID = '+FloatToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat), 'DBRECEPC');
      end;

//{!!!!!}
//      dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString:='50';

    end;
  end
  else if (col.Index = cxGrid1DBTableView1znesek.Index) then begin

    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek.Index]<>null then
      znesek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek.Index];

    if col.Index = cxGrid1DBTableView1znesek.Index then begin
     if TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then znesek := TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue
       else znesek := 0;
    end;

    if Znesek > dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency then begin
      Znesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency;

      cxGrid1DBTableView1.DataController.SetEditValue(col.Index, Znesek, evsvalue);

      cxGrid1DBTableView1.DataController.PostEditingData;
    end;

  end
{TB21}
  else if (col.Index = cxGrid1DBTableView1znesek21.Index) then begin

    curRecIndex := cxGrid1DBTableView1.DataController.FocusedRecordIndex;

    if cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek21.Index]<>null then
      znesek := cxGrid1DBTableView1.DataController.Values[curRecIndex, cxGrid1DBTableView1znesek21.Index];

    if col.Index = cxGrid1DBTableView1znesek21.Index then begin
     if TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue <> Null
       then znesek := TcxCurrencyEdit(GetEditorWC(editingGridControl)).EditValue
       else znesek := 0;
    end;

    if Znesek > dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency then begin
      Znesek := dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency;

      cxGrid1DBTableView1.DataController.SetEditValue(col.Index, Znesek, evsvalue);

      cxGrid1DBTableView1.DataController.PostEditingData;
    end;

  end;
end;

procedure TfrmRez_TB.cxGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
//  if dmOdjava.dsGostiTB.DataSet = nil then begin
//    PostaviDataSet_tblGosti;
//  end;

  if dmOdjava.dsGostiTB.DataSet <> nil then begin

    if dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false then begin

      cxGrid1DBTableView1emso.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString = '') OR
                                                 (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1emso.Options.Focusing := cxGrid1DBTableView1emso.Options.Editing;

      cxGrid1DBTableView1ime.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString = '');
      cxGrid1DBTableView1ime.Options.Focusing := cxGrid1DBTableView1ime.Options.Editing;
      cxGrid1DBTableView1priimek.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString = '');
      cxGrid1DBTableView1priimek.Options.Focusing := cxGrid1DBTableView1priimek.Options.Editing;

    end
    else begin
      cxGrid1DBTableView1emso.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString = '') OR
                                                 (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1emso.Options.Focusing := cxGrid1DBTableView1emso.Options.Editing;

      cxGrid1DBTableView1ime.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString = '') OR
                                                (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1ime.Options.Focusing := cxGrid1DBTableView1ime.Options.Editing;

      cxGrid1DBTableView1priimek.Options.Editing := (dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString = '') OR
                                                    (dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString = '');
      cxGrid1DBTableView1priimek.Options.Focusing := cxGrid1DBTableView1priimek.Options.Editing;
    end;

    cxGrid1DBTableView1znesek.Options.Editing := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber').AsString = '';
{TB21}
    cxGrid1DBTableView1znesek21.Options.Editing := dmOdjava.dsGostiTB.DataSet.FieldByName('docnumber21').AsString = '';

    btnDonator_vpisi.Enabled := dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = false;
    btnDonator_brisi.Enabled := dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean = true;

    btnStornoTB.Enabled := (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString <> '') or
                           (dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber21').AsString <> '');
  end;

end;

procedure TfrmRez_TB.cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : if dmOdjava.dsGostiTB.DataSet.State <> dsInsert then begin
                  Key := 0;
                  btnCancelClick(Self);
                end;
  end;
end;

procedure TfrmRez_TB.FormShow(Sender: TObject);
begin
  dmOdjava.dsGostiTB.DataSet.Active := false;
  OdpriSeznam;
end;


procedure TfrmRez_TB.PostaviDataSet_tblGosti;
begin
  if dmOdjava.dsGostiTB.DataSet <> dmOdjava.tblGostiTB1 then begin
    dmOdjava.dsGostiTB.DataSet := nil;
    dmOdjava.dsGostiTB.DataSet := dmOdjava.tblGostiTB1
  end;
end;

procedure TfrmRez_TB.OdpriSeznam;
var
  dmSQL1:TdmSql;
  odgovorWS: ResponseType;
  AjpesIdNO : integer;

  function PodatkiGostaOK : boolean;
  var
    Stavek : string;
  begin
    Result := false;

//    Stavek := 'select * from ( '+
//              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' union '+
//              'select KG.IDNO,KG_AI, KG.ZST, RP.TB_2 IME, RP.TB_3 PRI,RP.TB_1 EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, RP.CMP_GOST_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' inner join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                 ' and RP.STATUS <> 3 '+
//                                                                 ' and RP.LIKVIDATOR <> 0 '+
//                                                                 ' and coalesce(TB_DN_D,'' '') = '' '''+
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' ) P order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';

// old 03.08.2021
//    Stavek := 'select * from ( '+
//              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, RP.STR_MESTO, KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP, '+
//                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21, '+
//                    ' RP21.TB_D1 TB_D121, RP21.TB_D2 TB_D221, RP21.TB_DN_R TB_DN_R21, RP21.TB_DN_D TB_DN_D21, '+
//                    ' RP21.RACUN_ID RACUN_ID21, RP21.RACUN_ZAP RACUN_ZAP21 '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
//                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP21.STATUS <> 3 '+
//                                                                      ' and RP21.LIKVIDATOR = 0 '+
//                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//              ' union '+
//              'select KG.IDNO,KG_AI, KG.ZST, coalesce(RP.TB_2,RP21.TB_2) IME, coalesce(RP.TB_3,RP21.TB_3) PRI, coalesce(RP.TB_1,RP21.TB_1) EMSO, '+
//                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
//                    ' RP.ZNESEK, RP.STEVILKA, coalesce(RP.STR_MESTO,RP21.STR_MESTO) STR_MESTO, coalesce(RP.CMP_GOST_ID,RP21.CMP_GOST_ID) as PRIJAVA, coalesce(RP.LIKVIDATOR,RP21.LIKVIDATOR) LIKVIDATOR, '+
//                    ' RP.TB_1, RP.TB_2, RP.TB_3, RP.TB_D1, RP.TB_D2, RP.TB_DN_R, RP.TB_DN_D, '+
//                    ' RP.RACUN_ID, RP.RACUN_ZAP, '+
//                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21, '+
//                    ' RP21.TB_D1 TB_D121, RP21.TB_D2 TB_D221, RP21.TB_DN_R TB_DN_R21, RP21.TB_DN_D TB_DN_D21, '+
//                    ' RP21.RACUN_ID RACUN_ID21, RP21.RACUN_ZAP RACUN_ZAP21 '+
//               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
//                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP.STATUS <> 3 '+
//                                                                      ' and RP.LIKVIDATOR <> 0 '+
//                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
//                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
//                                                                      ' and RP21.STATUS <> 3 '+
//                                                                      ' and RP21.LIKVIDATOR <> 0 '+
//                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
//                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
//              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
//                ' and (RP.ZNESEK <> 0 or RP21.ZNESEK <> 0) '+
//              ' ) P order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';

    Stavek := 'select * from ( '+
              'select KG.IDNO, KG_AI, KG.ZST, KG.IME, KG.PRI,G.EMSO, '+
                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                    ' KG.PRIJAVA_ID as PRIJAVA, RP.LIKVIDATOR, '+
                    ' RP.ZNESEK, RP.STEVILKA, '+
                    ' RP21.ZNESEK ZNESEK21, RP21.STEVILKA STEVILKA21 '+
               ' from KNJIGA_GOSTOV KG inner join GOST G on G.GOST_ID = KG.GOST_ID '+
                                     ' left outer join RACUNI_PLACILA RP on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                                                                      ' and RP.STATUS <> 3 '+
                                                                      ' and RP.LIKVIDATOR = 0 '+
                                                                      ' and coalesce(TB_DN_D,'' '') = '' '''+
                                                                      ' and RP.TIP_PLACILO_ID = '+IntToStr(PlaciloTB_prm) +
                                     ' left outer join RACUNI_PLACILA RP21 on RP21.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                                                                      ' and RP21.STATUS <> 3 '+
                                                                      ' and RP21.LIKVIDATOR = 0 '+
                                                                      ' and coalesce(RP21.TB_DN_D,'' '') = '' '''+
                                                                      ' and RP21.TIP_PLACILO_ID = '+IntToStr(PlaciloTB21_prm) +
              ' where KG.PRIJAVA_ID in ('+tb_Prijave+')' +
              ' union '+
              'select KG.IDNO, KG_AI, KG.ZST, RP.TB_2 IME, RP.TB_3 PRI, RP.TB_1 EMSO, '+
                    ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                    ' RP.CMP_GOST_ID as PRIJAVA, RP.LIKVIDATOR, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB_prm)+' then RP.ZNESEK end) ZNESEK, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB_prm)+' then RP.STEVILKA end) STEVILKA, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB21_prm)+' then RP.ZNESEK end) ZNESEK21, '+
                    ' Max(case when RP.TIP_PLACILO_ID='+IntToStr(PlaciloTB21_prm)+' then RP.STEVILKA end) STEVILKA21 '+
               ' from RACUNI_PLACILA RP '+
                    ' inner join KNJIGA_GOSTOV KG on RP.REZERVACIJA_ID = -KG.PRIJAVA_ID '+
                    ' inner join GOST G on G.GOST_ID = KG.GOST_ID '+
               ' where RP.STATUS <> 3 '+
                 ' and RP.LIKVIDATOR <> 0 '+
                 ' and coalesce(TB_DN_D,'' '') = '' '''+
                 ' and RP.TIP_PLACILO_ID in ('+IntToStr(PlaciloTB_prm)+','+IntToStr(PlaciloTB21_prm)+')' +
                 ' and KG.PRIJAVA_ID  in ('+tb_Prijave+')' +
               ' group by KG.IDNO,KG_AI, KG.ZST, RP.TB_2, RP.TB_3, RP.TB_1, '+
                        ' KG.CASPRIHODA, KG.CASODHODA, KG.OBRAT_ID, KG.KATEGORIJA_ID, KG.PROSTOR_ID, KG.PRIJAVA_ID, KG.GOST_ID, '+
                        ' RP.CMP_GOST_ID, RP.LIKVIDATOR '+
              ' ) P order by PRIJAVA_ID, KG_AI desc, case when LIKVIDATOR is null then 0 else LIKVIDATOR end ';




    dmSQL1:=TdmSql.Create(self);

    dmSQL1.Query(Stavek, 'dbRecepc');


    Result := not dmSQL1.Prazno;

//    if (not dmSQL.Prazno) then begin
//      AjpesIdNO := dmSQL.SQL.FieldByName('IDNO').AsInteger;
//      GostEmso := dmSQL.SQL.FieldByName('EMSO').AsString;
//      GostIme := dmSQL.SQL.FieldByName('IME').AsString;
//      GostPriimek := dmSQL.SQL.FieldByName('PRI').AsString;
//      Result := (AjpesIdNO<>0) AND (GostEmso<>'') AND (GostIme<>'') AND (GostPriimek<>'');
//    end;
  end;


begin
  dmOdjava.Def_IdNO := IdNO_sobe(tb_Soba,tb_Obrat);

  if PodatkiGostaOK then begin

    PostaviDataSet_tblGosti;

    if not dmOdjava.dsGostiTB.DataSet.Active then
      dmOdjava.dsGostiTB.DataSet.Active := true;

    dmSQL1.SQL.First;
    while not dmSQL1.SQL.EOF do begin

//      if not dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;master_id;DocNumber',
//                                      VarArrayOf([//dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger,
//                                                  dmSQL1.SQL.FieldByName('PRIJAVA').AsInteger,
//                                                  dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger,
//                                                  dmSQL1.SQL.FieldByName('STEVILKA').AsString]), []) then begin
      if not dmOdjava.dsGostiTB.DataSet.Locate('prijava_id;master_id;DocNumber;DocNumber21',
                                      VarArrayOf([//dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger,
                                                  dmSQL1.SQL.FieldByName('PRIJAVA').AsInteger,
                                                  dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger,
                                                  dmSQL1.SQL.FieldByName('STEVILKA').AsString,
                                                  dmSQL1.SQL.FieldByName('STEVILKA21').AsString]), []) then begin

//        dmOdjava.dsGostiTB.DataSet.Insert;
        dmOdjava.dsGostiTB.DataSet.Append;
        dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString := dmSQL1.SQL.FieldByName('EMSO').AsString;
        dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString := dmSQL1.SQL.FieldByName('IME').AsString;
        dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString := dmSQL1.SQL.FieldByName('PRI').AsString;
        dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime := dmSQL1.SQL.FieldByName('CASPRIHODA').AsDateTime;
        dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime := dmSQL1.SQL.FieldByName('CASODHODA').AsDateTime;
        dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := false;
        if dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger = 0 then
          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := dmSQL1.SQL.FieldByName('PRIJAVA_ID').AsInteger
        else begin
          dmOdjava.dsGostiTB.DataSet.FieldByName('prijava_id').AsInteger := 0;
          dmOdjava.dsGostiTB.DataSet.FieldByName('IsDonor').AsBoolean := true;
        end;
        dmOdjava.dsGostiTB.DataSet.FieldByName('master_id').AsInteger := dmSQL1.SQL.FieldByName('LIKVIDATOR').AsInteger;
        dmOdjava.dsGostiTB.DataSet.FieldByName('gost_id').AsFloat := dmSQL1.SQL.FieldByName('GOST_ID').AsFloat;
        dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger := dmSQL1.SQL.FieldByName('IDNO').AsInteger;

        if dmSQL1.SQL.FieldByName('STEVILKA').AsString <> '' then begin
          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsFloat := dmSQL1.SQL.FieldByName('ZNESEK').AsFloat;
//          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;
        end;
        dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;

        if dmSQL1.SQL.FieldByName('STEVILKA21').AsString <> '' then begin
          dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsFloat := dmSQL1.SQL.FieldByName('ZNESEK21').AsFloat;
//          dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber').AsString := dmSQL1.SQL.FieldByName('STEVILKA').AsString;
        end;
        dmOdjava.dsGostiTB.DataSet.FieldByName('DocNumber21').AsString := dmSQL1.SQL.FieldByName('STEVILKA21').AsString;


//        CMP_GOST_ID
//        LIKVIDATOR



        if dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString <>'' then begin
//          odgovorWS:=GetService1Soap.HisTbBalance(AppGlob.Uporabnik,
//                                                  IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
//                                                  dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
//                                                  dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
//                                                  dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
//                                                  ''{rosref});
//          if odgovorWS.fault='' then
//            dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);

{TB21}
          odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21Balance(AppGlob.Uporabnik,
                                                    IntToStr(dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsInteger),
                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString,
                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString,
                                                    dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString,
                                                    ''{rosref});
          if odgovorWS.fault='' then begin
            dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsCurrency := ToNumber(odgovorWS.data1);
            dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB21').AsCurrency := ToNumber(odgovorWS.data2);
          end;


//            if dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString <> '' then
//              dmOdjava.dsGostiTB.DataSet.FieldByName('Vr_TB').AsString:='50';
        end;

        dmOdjava.dsGostiTB.DataSet.Post;

      end;

      dmSQL1.SQL.Next;
    end;

    try
      cxGrid1DBTableView1.Controller.FocusedColumnIndex := 0;
    except
    end;

    dmSQL1.Free;
    dmSQL1:=Nil;


    cxGrid1.SetFocus;
  end;
end;


end.
