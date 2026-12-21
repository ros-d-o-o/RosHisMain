unit FormOpombeCrmGost;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwdatsrc, Grids, DBGrids, StdCtrls, ComCtrls, wwriched,
  Wwdbigrd, Wwdbgrid, Mask, wwdbedit, Buttons, ExtCtrls, wwdblook,
  DBCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmOpombeCRMGost = class(TForm)
    sqlOpomba: TFDQuery;
    dsOpomba: TwwDataSource;
    wwDBGrid1: TwwDBGrid;
    sqlOpombaOpombaStr: TStringField;
    sqlOpombaCRM_ID: TFloatField;
    sqlOpombaIME_GOSTA: TStringField;
    sqlOpombaVRSTA_OPOMBE: TFloatField;
    sqlOpombaNAZIV: TStringField;
    sqlOpombaVPISNIK: TStringField;
    sqlOpombaDATUM_VNOSA: TDateTimeField;
    sqlOpombaPODROCJE: TStringField;
    sqlOpombaSTR_MESTO: TStringField;
    sqlOpombaOPIS: TStringField;
    sqlOpombaSTANJE: TFloatField;
    pnlGlava: TPanel;
    wwDBEdit2: TwwDBEdit;
    wwDBEdit1: TwwDBEdit;
    Label41: TLabel;
    Label2: TLabel;
    wwDBEdit3: TwwDBEdit;
    Label3: TLabel;
    wwDBEdit4: TwwDBEdit;
    StatusBar1: TStatusBar;
    pnlButtons: TPanel;
    btnCancel: TButton;
    Panel1: TPanel;
    sqlOsnova: TFDQuery;
    sqlVrsta: TFDQuery;
    sqlPodrocje: TFDQuery;
    sqlVrstaID: TFloatField;
    sqlVrstaNAZIV: TStringField;
    sqlPodrocjeAI: TFloatField;
    sqlPodrocjeNAZIV: TStringField;
    sqlOpomba_Ins: TFDQuery;
    sqlOpomba_InsOPOMBA_AI: TFloatField;
    sqlOpomba_InsCRM_ID: TFloatField;
    sqlOpomba_InsOPERATER_ID: TFloatField;
    sqlOpomba_InsDATUM_VNOSA: TDateTimeField;
    sqlOpomba_InsOPOMBA: TBlobField;
    sqlOpomba_InsSTR_MESTO_ID: TFloatField;
    sqlOpomba_InsPODROCJE: TFloatField;
    sqlOpomba_InsVRSTA_OPOMBE: TFloatField;
    dsOpomba_Ins: TwwDataSource;
    sqlOpomba_InsVrsta_naziv: TStringField;
    sqlOpomba_InsPodrocje_naziv: TStringField;
    Panel3: TPanel;
    //spOpomba: TFDStoredProc;
    sqlOpombaOPOMBA_AI: TFloatField;
    DBMemo1: TDBMemo;
    Splitter1: TSplitter;
    Panel5: TPanel;
    btnOK: TButton;
    btnCanc: TButton;
    btnNova: TButton;
    Label5: TLabel;
    cmbDrzava: TwwDBLookupCombo;
    spOpomba: TFDStoredProc;
    sqlOpombaOPOMBA: TMemoField;
    procedure sqlOpombaCalcFields(DataSet: TDataSet);
    procedure btnNovaClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    GostId : double;
  public
    { Public declarations }
    procedure PrikaziOpombeCRMGosta(G_id : double; Podrocje : Integer);
    procedure VpisiOpombeCRMGosta(G_id : double; Opomba : string);

  end;

var
  frmOpombeCRMGost: TfrmOpombeCRMGost;

implementation

uses
  AppGlob, Globals, Global_params, FormStylesRcp;

{$R *.DFM}

procedure TfrmOpombeCRMGost.PrikaziOpombeCRMGosta(G_id : double; Podrocje : Integer);
var
  Sort_str : string;
begin
  GostId := G_id;
  sqlOpomba.Close;

  sqlOpomba.SQL.Text := sqlOsnova.SQL.Text;

  Sort_str := 'ID';

  case Podrocje of
    1 : if (Rec_sort_prm<>'ID') AND (Rec_sort_prm<>'') then
          Sort_str := Rec_sort_prm;
    2 : if (C_in_sort_prm<>'ID') AND (C_in_sort_prm<>'') then
          Sort_str := C_in_sort_prm;
    3 : if (C_out_sort_prm<>'ID') AND (C_out_sort_prm<>'') then
          Sort_str := C_out_sort_prm;
    4 : if (Sobar_sort_prm<>'ID') AND (Sobar_sort_prm<>'') then
          Sort_str := Sobar_sort_prm;
  end;

  sqlOpomba.SQL.Text := sqlOpomba.SQL.Text + ' order by '+Sort_str+', CRM_GOST_OPOMBE.DATUM_VNOSA';
  sqlOpomba.paramByName('GostId').AsFloat := GostId;

  NullStrictConvert := false;
  sqlOpomba.Open;

  sqlOpomba_Ins.Close;
  sqlOpomba_Ins.paramByName('GostId').AsFloat := GostId;
  sqlOpomba_Ins.Open;

  sqlVrsta.Open;
  sqlPodrocje.Open;


  Panel1.BevelInner := bvNone;
  Panel5.Visible := false;
//  Panel1.Height := Panel1.Height - Panel2.Height;
  btnNova.Visible := true;
  btnOK.Visible := false;
  btnCanc.Visible := false;
  DBMemo1.DataSource := dsOpomba;

  activecontrol := wwDBGrid1;

  frmOpombeCRMGost.ShowModal;

  sqlOpomba.Close;
  sqlOpomba_Ins.Close;
  sqlVrsta.Close;
  sqlPodrocje.Close;
end;

procedure TfrmOpombeCRMGost.sqlOpombaCalcFields(DataSet: TDataSet);
begin
  sqlOpombaOpombaStr.AsString := copy(sqlOpomba.FieldByName('OPOMBA').AsString,1,100);

end;

procedure TfrmOpombeCRMGost.btnNovaClick(Sender: TObject);
begin
  Panel1.BevelInner := bvRaised;
  Panel5.Visible := true;
//  Panel1.Height := Panel1.Height + Panel2.Height;
  btnNova.Visible := false;
  btnOK.Visible := true;
  btnCanc.Visible := true;
  DBMemo1.DataSource := dsOpomba_ins;
  sqlOpomba_Ins.Close;
  sqlOpomba_Ins.paramByName('GostId').AsFloat := GostId;
  sqlOpomba_Ins.Open;
  sqlOpomba_Ins.Insert;

  sqlOpomba_Ins['CRM_ID'] := GostId;
  sqlOpomba_Ins['OPERATER_ID'] := AppGlob.Uporabnik;
  sqlOpomba_Ins['DATUM_VNOSA'] := Now;
  sqlOpomba_Ins['STR_MESTO_ID'] := Globals.TekociObrat;
  sqlOpomba_Ins['PODROCJE'] := 1;
  sqlOpomba_Ins['VRSTA_OPOMBE'] := 1;

  activecontrol := cmbDrzava;
end;

procedure TfrmOpombeCRMGost.btnOKClick(Sender: TObject);
var
  Sedaj : TDateTime;
begin
  if sqlOpomba_InsOPOMBA.AsString='' then
    Exit;

  Sedaj := Now;

  spOpomba.ParamByName('CRMID').Value := Trunc(GostId);
  spOpomba.ParamByName('OPERATER').Value := AppGlob.Uporabnik;
  spOpomba.ParamByName('DATUM').AsDateTime := Sedaj;
  spOpomba.ParamByName('OPOMBA').AsString := sqlOpomba_InsOPOMBA.AsString;
  spOpomba.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
  spOpomba.ParamByName('PODROCJE').Value := sqlOpomba_Ins['PODROCJE'];
  spOpomba.ParamByName('VRSTA_OPOMBE').Value := sqlOpomba_Ins['VRSTA_OPOMBE'];
  spOpomba.ExecProc;

  sqlOpomba_Ins.Cancel;
  sqlOpomba_Ins.Close;

  Panel1.BevelInner := bvNone;
  Panel5.Visible := false;
//  Panel1.Height := Panel1.Height - Panel2.Height;
  btnNova.Visible := true;
  btnOK.Visible := false;
  btnCanc.Visible := false;
  DBMemo1.DataSource := dsOpomba;

  sqlOpomba.Close;
  sqlOpomba.Open;

  sqlOpomba.Locate('DATUM_VNOSA',Sedaj,[]);
  activecontrol := wwDBGrid1;
end;

procedure TfrmOpombeCRMGost.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then Self.Close;
end;

procedure TfrmOpombeCRMGost.btnCancClick(Sender: TObject);
begin
  sqlOpomba_Ins.Cancel;
  sqlOpomba_Ins.Close;

  Panel1.BevelInner := bvNone;
  Panel5.Visible := false;
//  Panel1.Height := Panel1.Height - Panel2.Height;
  btnNova.Visible := true;
  btnOK.Visible := false;
  btnCanc.Visible := false;
  DBMemo1.DataSource := dsOpomba;
  activecontrol := wwDBGrid1;
end;

procedure TfrmOpombeCRMGost.VpisiOpombeCRMGosta(G_id : double; Opomba : string);
begin
  spOpomba.ParamByName('CRMID').Value := Trunc(G_Id);
  spOpomba.ParamByName('OPERATER').Value := AppGlob.Uporabnik;
  spOpomba.ParamByName('DATUM').AsDateTime := Now;
  spOpomba.ParamByName('OPOMBA').AsString := Opomba;
  spOpomba.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
  spOpomba.ParamByName('PODROCJE').Value := 1;
  spOpomba.ParamByName('VRSTA_OPOMBE').Value := 11;
  spOpomba.ExecProc;
end;

end.
