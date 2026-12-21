unit FormGosti_KK;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, 
  cxData, cxDataStorage, cxEdit, cxDBData, cxGridCustomTableView, 
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, 
  cxGrid, cxButtonEdit, Menus, cxContainer, cxTextEdit, cxButtons, 
  FloatingWindow, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxNavigator, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxDateRanges,
  dxScrollbarAnnotations;

type Tkodiraj=function(str:ShortString):ShortString;
type TDEkodiraj=function(str:ShortString):ShortString;

type
  TfrmGosti_KK = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TButton;
    dsGosti_KK: TwwDataSource;
    sqlGosti_KK: TFDQuery;
    sqlGosti_KKVIR: TStringField;
    sqlGosti_KKID: TFloatField;
    sqlGosti_KKIME_GOSTA: TStringField;
    sqlGosti_KKNASLOV: TStringField;
    sqlGosti_KKKRAJ: TStringField;
    sqlGosti_KKDRZAVA: TStringField;
    sqlGosti_KKOBRAT: TStringField;
    sqlGosti_KKPRIHOD: TDateTimeField;
    sqlGosti_KKODHOD: TDateTimeField;
    sqlGosti_KKKK_1: TStringField;
    sqlGosti_KKKK_2: TStringField;
    sqlGosti_KKKK_VELJ: TStringField;
    grdGosti_KK: TcxGrid;
    grdGosti_KKDBTableView1: TcxGridDBTableView;
    grdGosti_KKLevel1: TcxGridLevel;
    grdGosti_KKDBTableView1VIR: TcxGridDBColumn;
    grdGosti_KKDBTableView1ID: TcxGridDBColumn;
    grdGosti_KKDBTableView1IME_GOSTA: TcxGridDBColumn;
    grdGosti_KKDBTableView1NASLOV: TcxGridDBColumn;
    grdGosti_KKDBTableView1KRAJ: TcxGridDBColumn;
    grdGosti_KKDBTableView1DRZAVA: TcxGridDBColumn;
    grdGosti_KKDBTableView1OBRAT: TcxGridDBColumn;
    grdGosti_KKDBTableView1PRIHOD: TcxGridDBColumn;
    grdGosti_KKDBTableView1ODHOD: TcxGridDBColumn;
    grdGosti_KKDBTableView1Column1: TcxGridDBColumn;
    pnl_KK: TROS_L_okno;
    Panel1: TPanel;
    btn_zapripaketinfo: TcxButton;
    Panel8: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    edCVC: TcxTextEdit;
    edSt: TcxTextEdit;
    edDat: TcxTextEdit;
    Label5: TLabel;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure btn_zapripaketinfoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdGosti_KKDBTableView1Column1PropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure pnl_KKShow(Sender: TObject);
  private
    { Private declarations }
    GostID : double;
    function Odkodiraj_KK(Niz : string) : string;
    function Zakodiraj_KK(Niz : string) : string;
  public
    { Public declarations }
    procedure ObdelajListoGostov_KK(G_ID : Double);
  end;

var
  frmGosti_KK: TfrmGosti_KK;

implementation

uses
  DataListe, OdjavaGlob, UnitKonvertSQL, DataSQL, Global_params, AppGlob, 
  UnitPrevod, DataKronologija, FormStylesRcp, FormOpombaKK;

{$R *.DFM}

procedure TfrmGosti_KK.btn_zapripaketinfoClick(Sender: TObject);
begin
  pnl_KK.Hide;
end;

procedure TfrmGosti_KK.FormShow(Sender: TObject);
begin
//grdGosti_KK.setfocus;

end;

procedure TfrmGosti_KK.grdGosti_KKDBTableView1Column1PropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  Opomba : string;
begin
  if not Glob_KK_Gost then begin
    Exit;
  end;


  if not frmOpombaKK.PodajOpomboKK(Opomba)then
    exit;

  edSt.Text := '';
  edCVC.Text := '';
  edDat.Text := '';

  if sqlGosti_KKKK_1.AsString <> '' then
    edSt.Text := Odkodiraj_KK(sqlGosti_KKKK_1.AsString);
  if sqlGosti_KKKK_2.AsString <> '' then
    edCVC.Text := Odkodiraj_KK(sqlGosti_KKKK_2.AsString);
  if sqlGosti_KKKK_VELJ.AsString <> '' then
    edDat.Text := Odkodiraj_KK(sqlGosti_KKKK_VELJ.AsString);

  dmKronologija.VpisiKronologijo(dmListe.TekociObrat,AppGlob.Uporabnik,now,
                                 'VPOGLED V PODATKE KREDITNE KARTICE -G:'+FloatToStr(sqlGosti_KKID.Value)+' - '+sqlGosti_KKIME_GOSTA.AsString+
                                 ' - opomba: '+Opomba);

  pnl_KK.Show;
end;

procedure TfrmGosti_KK.ObdelajListoGostov_KK(G_ID : Double);
begin
  with dmListe do begin
    GostID := G_ID;
    EditObrat.Text := NazivObrata(TekociObrat);
    pnl_KK.visible := false;


    PostaviPregled(Self);
    dmKronologija.gdpr_gost(TekocaOseba, G_id, 1, 'HIS', c_gdrp_gost_vpogled);

  if not btnCancel.Enabled then
     Show
   else
     ShowModal;

    sqlGosti_KK.Close;
  end;
end;

procedure TfrmGosti_KK.PostaviPregled(Sender: TObject);

begin
  with dmListe do begin
    sqlGosti_KK.Close;

    sqlGosti_KK.paramByName('OdObr').AsInteger:=Integer(SeznamObratov.Objects[0]);
    sqlGosti_KK.paramByName('DoObr').AsInteger:=Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    sqlGosti_KK.paramByName('Gost_Id').AsFloat:=GostID;

    sqlGosti_KK.Open;
  end;
end;

function TfrmGosti_KK.Odkodiraj_KK(Niz : string) : string;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Result:=dekodiraj(Niz);


    freelibrary(nit);

  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu podatkov'),mtError,[mbOk],0);
  end;
end;

procedure TfrmGosti_KK.pnl_KKShow(Sender: TObject);
begin
  btn_zapripaketinfo.SetFocus;
end;

function TfrmGosti_KK.Zakodiraj_KK(Niz : string) : string;
var nit: Thandle;
  kodiraj: Tkodiraj;
  dekodiraj: TDEkodiraj;
begin
  try
    nit := LoadLibrary(PCHAR(extractFilePath(Application.ExeName) + 'crypt.dll'));
    if nit > 0 then begin
      @kodiraj := GetprocAddress(nit, 'kodiraj');
      @dekodiraj := GetProcAddress(nit, 'dekodiraj');
    end;

    Result := kodiraj(Niz);

    freelibrary(nit);
  except
    MessageDlg(PrevedenTekst('Napaka pri zapisovanu podatkov'),mtError,[mbOk],0);
  end;
end;

end.
