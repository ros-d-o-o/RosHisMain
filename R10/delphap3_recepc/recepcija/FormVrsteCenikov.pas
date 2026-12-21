unit FormVrsteCenikov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Wwdbigrd, Wwdbgrid, Db, 
  Wwdatsrc, Wwquery, Buttons, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmVrsteCenikov = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    sqlCeniki: TFDQuery;
    sqlCenikiNAZIV: TStringField;
    sqlCenikiCENIK_ID: TFloatField;
    dsCeniki: TwwDataSource;
    grdCeniki: TwwDBGrid;
    sqlCenikiVRSTA: TFloatField;
    sqlCenikiREC_ZDR: TFloatField;
    sqlCenikiTIP_GOST_ID: TFloatField;
    sqlCenikiTIP_PROGRAM_ID: TFloatField;
    sqlCenikiTIP_PK_ID: TFloatField;
    sqlTG: TFDQuery;
    sqlCenikiNazivTG: TStringField;
    sqlTP: TFDQuery;
    sqlPK: TFDQuery;
    sqlCenikiNazivTP: TStringField;
    sqlCenikiNazivPK: TStringField;
    sqlCenikiWEB: TFloatField;
    sqlCenikiVELJA_OD: TDateTimeField;
    sqlCenikiVELJA_DO: TDateTimeField;
    sqlCenikiPRIHODI_OB: TStringField;
    sqlCenikiNOCITEV_MIN: TFloatField;
    sqlCenikiNOCITEV_MAX: TFloatField;
    sqlCenikiPONUDBA: TFloatField;
    pnlIzbira: TPanel;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Panel1: TPanel;
    cbNeaktiv: TCheckBox;
    wwDBLookupCombo1: TwwDBLookupCombo;
    wwDBLookupCombo2: TwwDBLookupCombo;
    wwDBLookupCombo3: TwwDBLookupCombo;
    btnOpomba: TSpeedButton;
    Panel2: TPanel;
    Panel5: TPanel;
    btnDodajanjePopust: TSpeedButton;
    btnSpreminjanjePopust: TSpeedButton;
    btnBrisanjePopust: TSpeedButton;
    grdPopust: TDBGrid;
    Panel3: TPanel;
    procedure sqlCenikiAfterPost(DataSet: TDataSet);
    procedure sqlCenikiBeforeDelete(DataSet: TDataSet);
    procedure sqlCenikiNewRecord(DataSet: TDataSet);
    procedure sqlCenikiBeforeEdit(DataSet: TDataSet);
    procedure sqlCenikiBeforePost(DataSet: TDataSet);
    procedure edtSearchKeyPress(Sender: TObject; var Key: Char);
    procedure grdCenikiDblClick(Sender: TObject);
    procedure grdCenikiRowChanged(Sender: TObject);
    procedure grdCenikiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdCenikiCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure grdCenikiTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure cbNeaktivClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnOpombaClick(Sender: TObject);
    procedure dsCenikiDataChange(Sender: TObject; Field: TField);
    procedure btnDodajanjePopustClick(Sender: TObject);
    procedure PoazurirajGumbePopust;
    procedure btnSpreminjanjePopustClick(Sender: TObject);
    procedure btnBrisanjePopustClick(Sender: TObject);
    procedure grdPopustDblClick(Sender: TObject);
    procedure grdPopustKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    F_WEB : integer;
    OrderBy : string;
    procedure PostaviPregled;
    procedure OdpriPopuste;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmVrsteCenikov: TfrmVrsteCenikov;

implementation

uses
  DataCenikOsnova, Global_params, DataSQL, AppGlob, DataOpombe, DialogOpombe, 
  FormPogPopust, RecpGlob;


{$R *.DFM}

procedure TfrmVrsteCenikov.PostaviPregled;
begin
  sqlCeniki.Close;
  sqlCeniki.SQL.Text := 'select * from VRSTA_CENIKA '+
                        ' where REC_ZDR=:R_Z '+
                        FilterCenika_prm;

  if not cbNeaktiv.Checked then
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' and VRSTA < 2 ';

  if OrderBy = 'CENIK_ID' then
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' order by CENIK_ID DESC '
  else if OrderBy = 'NazivTG' then
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' order by TIP_GOST_ID, CENIK_ID DESC '
  else if OrderBy = 'NazivTP' then
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' order by TIP_PROGRAM_ID, CENIK_ID DESC '
  else if OrderBy = 'NazivPK' then
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' order by TIP_PK_ID, CENIK_ID DESC '
  else
    sqlCeniki.SQL.Text := sqlCeniki.SQL.Text + ' order by '+OrderBy+', CENIK_ID DESC ';

  sqlCeniki.ParamByName('R_Z').AsInteger:=Rec_Zdr_prm;
  sqlCeniki.Open;
end;

procedure TfrmVrsteCenikov.Prikaz;
begin
  edtSearch.Text := '';
  if (not CheckWEB_prm) OR (Rec_Zdr_prm<>1) then begin
    sqlCenikiWEB.Destroy;
    frmVrsteCenikov.Width := frmVrsteCenikov.Width - 50;
  end;

  if (not CenikTG_TP_PK_prm) OR (Rec_Zdr_prm<>1) then begin
    sqlCenikiNazivTG.Destroy;
    sqlCenikiNazivTP.Destroy;
    sqlCenikiNazivPK.Destroy;
    frmVrsteCenikov.Width := frmVrsteCenikov.Width - 435;
  end;

  if (Recepcija_prm<>'BLED_GHT') OR (Rec_Zdr_prm<>1) then begin
    sqlCenikiVELJA_OD.Destroy;
    sqlCenikiVELJA_DO.Destroy;
    sqlCenikiPRIHODI_OB.Destroy;
    sqlCenikiNOCITEV_MIN.Destroy;
    sqlCenikiNOCITEV_MAX.Destroy;
    frmVrsteCenikov.Width := frmVrsteCenikov.Width - 308;
  end;

  if (Rec_Zdr_prm=1) AND (CenikTG_TP_PK_prm) then begin
    sqlTG.Open;
    sqlTP.Open;
    sqlPK.Open;
  end;

  OrderBy := 'CENIK_ID';

  PostaviPregled;


  ShowModal;

  sqlCeniki.Close;
  if (Rec_Zdr_prm=1) AND (CenikTG_TP_PK_prm) then begin
    sqlTG.Close;
    sqlTP.Close;
    sqlPK.Close;
  end;
end;

procedure TfrmVrsteCenikov.sqlCenikiAfterPost(DataSet: TDataSet);
var
  C_id : Integer;
begin
  C_id := sqlCenikiCENIK_ID.AsInteger;
  sqlCeniki.Close;
  sqlCeniki.ParamByName('R_Z').AsInteger:=Rec_Zdr_prm;
  sqlCeniki.Open;
  sqlCeniki.Locate('CENIK_ID',C_id,[]);
end;

procedure TfrmVrsteCenikov.sqlCenikiBeforeDelete(DataSet: TDataSet);
begin
  if (sqlCenikiCENIK_ID.AsInteger = IND_CENIK) OR
     (sqlCenikiCENIK_ID.AsInteger = SKU_CENIK) OR
     (sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK) then
    Abort;
end;

procedure TfrmVrsteCenikov.sqlCenikiNewRecord(DataSet: TDataSet);

  function NovaSifra(r_z : integer) : integer;
  begin
    result := 0;
    try
      dmSQL.Query('select min(CENIK_ID) as CENIK_ID from VRSTA_CENIKA '+
                  'where REC_ZDR='+IntToStr(r_z) +
                   FilterCenika_prm +
                   ' and CENIK_ID>'+IntToStr(MAX_POG_CENIK), 'dbRecepc');
      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('CENIK_ID').AsInteger<>0) then
        result := dmSQL.SQL.FieldByName('CENIK_ID').AsInteger -1;
    except
    end;
  end;

begin
  sqlCeniki['REC_ZDR'] := Rec_Zdr_prm;
  sqlCeniki['CENIK_ID'] := NovaSifra(Rec_Zdr_prm);
  sqlCeniki['TIP_GOST_ID'] := 0;
  sqlCeniki['TIP_PROGRAM_ID'] := 0;
  sqlCeniki['TIP_PK_ID'] := 0;
  sqlCeniki['VRSTA'] := 0;
  sqlCeniki['PONUDBA'] := 1;
  if CheckWEB_prm then
    sqlCeniki['WEB'] := 0;
  F_WEB := 0;
end;

procedure TfrmVrsteCenikov.sqlCenikiBeforeEdit(DataSet: TDataSet);
begin
  if (sqlCenikiCENIK_ID.AsInteger = IND_CENIK) OR
     (sqlCenikiCENIK_ID.AsInteger = SKU_CENIK) OR
     (sqlCenikiCENIK_ID.AsInteger = MAX_POG_CENIK) then
    Abort;

  if CheckWEB_prm then
    F_WEB := sqlCenikiWEB.AsInteger;
end;

procedure TfrmVrsteCenikov.sqlCenikiBeforePost(DataSet: TDataSet);
begin
  if not ((sqlCenikiCENIK_ID.AsInteger < SKU_CENIK) AND
          (sqlCenikiCENIK_ID.AsInteger > MAX_POG_CENIK)) then
    Abort

  else begin
    { preverimo ali se je spremenil WEB }
    if CheckWEB_prm AND
       (sqlCeniki.State = dsEdit) AND (sqlCenikiCENIK_ID.AsInteger > MAX_POG_CENIK) AND
       (F_WEB <> sqlCenikiWEB.AsInteger) then begin { sprememba }

      dmsql.Exec('update CENIK set WEB='+IntToStr(sqlCenikiWEB.AsInteger)+
                 ' where POGODBA_ID='+IntToStr(sqlCenikiCENIK_ID.AsInteger), 'dbRecepc');
    end;
  end;
end;

procedure TfrmVrsteCenikov.edtSearchKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    if IsNumber(Niz) then
      {Result := }sqlCeniki.Locate('CENIK_ID',StrToInt(Niz),[])
    else
      Result := sqlCeniki.Locate('NAZIV',Niz,[loCaseInsensitive,loPartialKey]);

  end;

begin
  if grdCeniki.Options = grdCeniki.Options-[dgRowSelect] then
    Exit;

  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmVrsteCenikov.FormCreate(Sender: TObject);
begin
  btnOpomba.Visible := g_ModulOpombe;
  Panel2.Visible := RezOtrokPopust_prm;
  Panel3.Visible := RezOtrokPopust_prm;
end;

procedure TfrmVrsteCenikov.grdCenikiDblClick(Sender: TObject);
begin
  grdCeniki.Options := grdCeniki.Options-[dgRowSelect];
end;

procedure TfrmVrsteCenikov.grdCenikiRowChanged(Sender: TObject);
begin
  if sqlCeniki.State = dsInsert then
    grdCeniki.Options := grdCeniki.Options-[dgRowSelect]
  else
    grdCeniki.Options := grdCeniki.Options+[dgRowSelect];
end;

procedure TfrmVrsteCenikov.grdCenikiKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_RETURN then
    grdCeniki.Options := grdCeniki.Options-[dgRowSelect];
end;

procedure TfrmVrsteCenikov.grdCenikiCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if AFieldName=OrderBy then
    ABrush.Color := clHighlightText;
end;

procedure TfrmVrsteCenikov.grdCenikiTitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id : Integer;
begin
//  if AFieldName='Stats_opis' then Exit;

  Id := sqlCenikiCENIK_ID.AsInteger;
  OrderBy := AFieldName;

  PostaviPregled;
  sqlCeniki.Locate('CENIK_ID',Id,[loPartialKey]);
end;

procedure TfrmVrsteCenikov.grdPopustDblClick(Sender: TObject);
begin
  with frmPogPopust do
    if sqlPopust.EOF and sqlPopust.BOF then
      btnDodajanjePopustClick(Sender)
    else
      btnSpreminjanjePopustClick(Sender);
end;

procedure TfrmVrsteCenikov.grdPopustKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_INSERT:
    begin
      btnDodajanjePopustClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjePopustClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      btnSpreminjanjePopustClick(Sender);
      Key := 0;
    end;
  end;
end;

procedure TfrmVrsteCenikov.PoazurirajGumbePopust;
var
  Prazno : Boolean;
begin
  with frmPogPopust do
    Prazno := sqlPopust.EOF and sqlPopust.BOF;

  btnSpreminjanjePopust.Enabled := not Prazno;
  btnBrisanjePopust.Enabled := not Prazno;
end;

procedure TfrmVrsteCenikov.btnBrisanjePopustClick(Sender: TObject);
var
  Tekst : string;
begin
  if not btnBrisanjePopust.Enabled then Exit;

  if Prevedi_prm then
    Tekst := 'Potvrdi brisanje popusta'
  else
    Tekst := 'Brišem tekoèi popust ?';

  SplosnoBrisanje(frmPogPopust.sqlPopust,Tekst);
  PoazurirajGumbePopust;

end;

procedure TfrmVrsteCenikov.btnDodajanjePopustClick(Sender: TObject);
begin
  if not btnDodajanjePopust.Enabled then Exit;

  with frmPogPopust do begin
    sqlPopust.Insert;
    sqlPopust['POG_REZ_ID'] := sqlCenikiCENIK_ID.AsInteger;
    sqlPopust['POZICIJA'] := NovaPozicija_pop_pog(sqlPopustPOG_REZ_ID.AsInteger);

    PopObrat := RecpGlob.TekociObrat;

    DodajanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TfrmVrsteCenikov.btnOpombaClick(Sender: TObject);
var
  Izvor : TIzvor;
begin
  with Izvor do begin
    Cenik := sqlCenikiCENIK_ID.AsInteger;
    Pogodba := 0;
    Rezervac := 0;
    Dolocilo := 0;
    Prijava := 0;
    Gost := 0;
    Racun := 0;
  end;

  dmOpombe.OpombaInit := true;
  dlgOpombe.SetZapisIzvor(Izvor);
  dlgOpombe.SetIzvor(1);  //cenik
  dlgOpombe.SetTip(0);    //
  dlgOpombe.SetID(sqlCenikiCENIK_ID.AsInteger,0);
  dmOpombe.OpombaInit := false;

  if dlgOpombe.Visible then
    dlgOpombe.RefreshOpombe();
  dlgOpombe.Show;
end;

procedure TfrmVrsteCenikov.btnSpreminjanjePopustClick(Sender: TObject);
begin
  if not btnSpreminjanjePopust.Enabled then Exit;

  with frmPogPopust do begin
    PopObrat := TekociObrat;

    SpreminjanjePopusta;

    sqlPopust.Close;
    sqlPopust.Open;
  end;

  PoazurirajGumbePopust;
end;

procedure TfrmVrsteCenikov.cbNeaktivClick(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmVrsteCenikov.OdpriPopuste;
begin
  with frmPogPopust do begin
    sqlPopust.SQL.Clear;
    sqlPopust.SQL.Add('SELECT * FROM POGODBA_POPUSTI '+
                      'WHERE POG_REZ_ID = '+IntToStr(sqlCenikiCENIK_ID.AsInteger)+
                      ' ORDER BY POZICIJA');
    sqlPopust.Open;
    Pog_Rez := 0;
  end;
end;



procedure TfrmVrsteCenikov.dsCenikiDataChange(Sender: TObject; Field: TField);
begin
  OdpriPopuste;
end;

end.
