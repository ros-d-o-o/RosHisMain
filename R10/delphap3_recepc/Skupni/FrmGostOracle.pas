unit FrmGostOracle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, StdCtrls, Wwtable, DB, Wwquery, Wwdatsrc, Grids, Wwdbigrd, Wwdbgrid, 
  DBCtrls, Buttons, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TFrmGostSQL = class(TForm)
    Panel1: TPanel;
    DSSQLgost: TwwDataSource;
    SQLGost: TFDQuery;
    EditiSCI: TEdit;
    Label1: TLabel;
    DBNavSQL: TDBNavigator;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridSQL: TwwDBGrid;
    SQLGostGOST_ID: TFloatField;
    SQLGostNAZIV: TStringField;
    SQLGostNAS_ULICA: TStringField;
    SQLGostNAS_POSTA: TStringField;
    SQLGostNAS_KRAJ: TStringField;
    SQLGostDAT_ROJSTVA: TDateTimeField;
    SQLGostKRAJ_ROJSTVA: TStringField;
    SQLGostOPOMBA: TStringField;
    procedure EditiSCIExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    function IzbiraGosta(var naziv:string;var st_gosta:integer;var naslov,kraj,rojen,opomba:string):Boolean;
  end;

var
  FrmGostSQL: TFrmGostSQL;

implementation

{$R *.DFM}

procedure TFrmGostSQL.EditiSCIExit(Sender: TObject);
begin
  SQLGost.SQL.CLEAR;
  SQLGost.SQL.ADD('SELECT GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, DAT_ROJSTVA, KRAJ_ROJSTVA, OPOMBA FROM GOST WHERE NAZIV LIKE '+#39+'%'+EDITISCI.TEXT+'%'+#39+' ORDER BY NAZIV ASC');
  sqlGost.ACTIVE:=TRUE;
end;

procedure TFrmGostSQL.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then Exit;        { if itn's an enter key }
  with Sender as TForm do
    begin
      Key := #0;                            { eat enter key }
      if ActiveControl is TwwDBGrid then
        ModalResult := mrOk
      else
        Perform(WM_NEXTDLGCTL, 0, 0);        { move to next control }
    end;
end;

procedure TFrmGostSQL.FormShow(Sender: TObject);
begin
  SQLGost.SQL.CLEAR;
  SQLGost.SQL.ADD('SELECT GOST_ID, NAZIV, NAS_ULICA, NAS_POSTA, NAS_KRAJ, DAT_ROJSTVA, KRAJ_ROJSTVA, OPOMBA FROM GOST ORDER BY NAZIV ASC');
  sqlGost.Active:=True;
  EditIsci.Clear;
  ActiveControl:=EditIsci;
end;

procedure TFrmGostSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  If key = VK_escape then ModalResult := mrCancel;
end;

function TFrmGostSQL.IzbiraGosta(var naziv:string;var st_gosta:integer;var naslov,kraj,rojen,opomba:string):Boolean;
begin
  Result := ShowModal=mrOk;
  if Result then
    if SQLGost.BOF and SQLGost.EOF then { prazno }
      Result := False
    else begin
      naziv:=sqlGostNaziv.asstring;
      st_gosta:=sqlGostGost_id.asinteger;
      naslov:=sqlGostNas_ulica.asstring;
      kraj:=sqlGostNas_posta.asstring+' '+sqlGostNas_kraj.asstring;
      rojen:=sqlGostDat_rojstva.asstring+' '+sqlGostKraj_rojstva.asstring;
      Opomba:=sqlGostOpomba.asstring;
    end;
end;

end.
