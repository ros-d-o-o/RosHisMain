unit FormCeneSestavljeneStoritve;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls;

type
  TfrmCeneSestavljeneStoritve = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    lblVrsta: TLabel;
    lblObrat: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lblDatum: TLabel;
    grdCenik: TDBGrid;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    lblStoritev: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure PripraviGlavo;
  public
    { Public declarations }
    procedure Prikaz(Cenik,Valuta:Integer);
  end;

var
  frmCeneSestavljeneStoritve: TfrmCeneSestavljeneStoritve;

implementation

uses DataCeneSestavljeneStoritve, DataCenik, FormIzbiraCenika, DB,
  DataCenikOsnova, RecpGlob, FormIzbiraCenikaZaKopiranje, DataSQL,
  Global_params;

{$R *.DFM}

procedure TfrmCeneSestavljeneStoritve.Prikaz(Cenik,Valuta:Integer);
begin
  with dmCeneSestavljeneStoritve do
    begin
      TekociCenik := -1;
      PostaviCenikInValuto(Cenik,Valuta);
      Caption := 'Cenik - sestava ';
      PripraviGlavo;
      ShowModal;
      if tblCene.State<>dsBrowse then
        tblCene.Post;
    end;
end;

procedure TfrmCeneSestavljeneStoritve.PripraviGlavo;
var
  Ind : Integer;
begin
  {lblVrsta.Caption := frmIzbiraCenika.cbVrsta.Text;
  lblObrat.Caption := frmIzbiraCenika.cbObrat.Text;

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatum);
  if dmCenik.TekociDatumDo = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.TekociDatumDo);}

  {if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    Ind := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Count - 1
  else
    Ind := IND_CENIK - dmCenik.tblCenikPOGODBA_ID.AsInteger;

  lblVrsta.Caption := frmIzbiraCenikaZaKopiranje.cbVrsta.Items.Strings[Ind];}

  if dmCenik.tblCenikPOGODBA_ID.AsInteger <= MAX_POG_CENIK then
    lblVrsta.Caption := 'Pogodbeni'
  else begin
    dmsql.query('SELECT * FROM VRSTA_CENIKA WHERE CENIK_ID='+IntToStr(dmCenik.tblCenikPOGODBA_ID.AsInteger)+
                                            ' AND REC_ZDR='+IntToStr(Rec_Zdr_prm),'DBRECEPC');
    if (not dmsql.Prazno) AND
       (dmsql.sql.fieldbyname('CENIK_ID').AsInteger = dmCenik.tblCenikPOGODBA_ID.AsInteger) then
      lblVrsta.Caption := dmsql.sql.fieldbyname('NAZIV').AsString;
  end;

  lblObrat.Caption := NazivObrata(dmCenik.tblCenikOBRAT_ID.AsInteger);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_OD.AsDateTime);
  if dmCenik.tblCenikDAT_VELJ_DO.AsDateTime = EncodeDate(1899,12,30) then
    lblDatum.Caption := lblDatum.Caption + '     --->'
  else
    lblDatum.Caption := lblDatum.Caption + '  -  '+FormatDateTime('dd.mm.yyyy',dmCenik.tblCenikDAT_VELJ_DO.AsDateTime);

  lblStoritev.Caption := dmCenik.tblCenik['NAZIV'];
end;

procedure TfrmCeneSestavljeneStoritve.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      Close;
      Key := 0;
    end
end;

end.
