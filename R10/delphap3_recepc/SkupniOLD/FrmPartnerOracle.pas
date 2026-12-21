unit FrmPartnerOracle;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, StdCtrls, Wwtable, DB, Wwquery, Wwdatsrc, Grids, Wwdbigrd, 
  Wwdbgrid, DBCtrls, Buttons, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TFrmPartnerSQL = class(TForm)
    Panel1: TPanel;
    DSSQLpartner: TwwDataSource;
    SQLPartner: TFDQuery;
    EditiSCI: TEdit;
    Label1: TLabel;
    DBNavSQL: TDBNavigator;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridSQL: TwwDBGrid;
    procedure EditiSCIExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    function IzbiraPartnerja(var Partner:Integer):Boolean;
  end;

var
  FrmPartnerSQL: TFrmPartnerSQL;

implementation

{$R *.DFM}

procedure TFrmPartnerSQL.EditiSCIExit(Sender: TObject);
begin
  SQLPartner.SQL.CLEAR;
  SQLPartner.SQL.ADD('SELECT PARTNER_ID, NAZIV FROM PARTNER WHERE NAZIV LIKE '+#39+'%'+EDITISCI.TEXT+'%'+#39+' ORDER BY NAZIV ASC');
  sqlPartner.ACTIVE:=TRUE;
end;

procedure TFrmPartnerSQL.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TFrmPartnerSQL.FormShow(Sender: TObject);
begin
  SQLPartner.SQL.CLEAR;
  SQLPartner.SQL.ADD('SELECT PARTNER_ID, NAZIV FROM PARTNER ORDER BY NAZIV ASC');
  sqlPartner.Active:=True;
  EditIsci.Clear;
  ActiveControl:=EditIsci;
end;

procedure TFrmPartnerSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  If key = VK_escape then ModalResult := mrCancel;
end;

function TFrmPartnerSQL.IzbiraPartnerja(var Partner:Integer):Boolean;
begin
  Result := ShowModal=mrOk;
  if Result then
    if SQLPartner.BOF and SQLPartner.EOF then { prazno }
      Result := False
    else
      Partner := SQLPartner['PARTNER_ID'];
end;

end.
