unit FormIzbiraCenikOdbitekKopiranje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, Db, Grids, DBGrids, ExtCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIzbiraCenikOdbitekKopiranje = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    cbObrat: TComboBox;
    DBGrid1: TDBGrid;
    sqlDatCenika: TFDQuery;
    sqlDatCenikaDAT_VELJ_OD: TDateTimeField;
    sqlDatCenikaVELJA: TStringField;
    dsDatCenika: TDataSource;
    btnKopiranje: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure btnKopiranjeClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
  private
    { Private declarations }
    TekObrat : Integer;
    procedure NapolniSeznamCenikov;
  public
    { Public declarations }
    function IzbiraCenika(var Obrat:Integer;var Datum : TDateTime;
                          LahkoSpreminjaObrat:Boolean):Boolean;
  end;

var
  frmIzbiraCenikOdbitekKopiranje: TfrmIzbiraCenikOdbitekKopiranje;

implementation

uses
  RecpGlob;

{$R *.DFM}

function TfrmIzbiraCenikOdbitekKopiranje.IzbiraCenika(var Obrat:Integer;var Datum : TDateTime;
                       LahkoSpreminjaObrat:Boolean):Boolean;
begin
  TekObrat   := Obrat;
  cbObrat.ItemIndex := PozicijaObrata(TekObrat);

  if LahkoSpreminjaObrat then
    begin
      cbObrat.Enabled := True;
      {cbObrat.Style := csDropDownList;}
    end
  else
    begin
      cbObrat.Enabled := False;
      {cbObrat.Style := csSimple;}
    end;

  NapolniSeznamCenikov;
  Result := ShowModal=mrOk;
  if Result then begin
    Obrat   := TekObrat;
    Datum   := sqlDatCenikaDAT_VELJ_OD.AsDateTime;
  end;
end;

procedure TfrmIzbiraCenikOdbitekKopiranje.NapolniSeznamCenikov;
begin
  sqlDatCenika.Close;
  sqlDatCenika.paramByName('Obrat').AsInteger:=TekObrat;
  sqlDatCenika.Open;
  sqlDatCenika.Last;
end;

procedure TfrmIzbiraCenikOdbitekKopiranje.FormCreate(Sender: TObject);
begin
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := 0;
      TekObrat := SifraObrataIzPozicije(0);
    end;
end;

procedure TfrmIzbiraCenikOdbitekKopiranje.btnKopiranjeClick(
  Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmIzbiraCenikOdbitekKopiranje.cbObratChange(Sender: TObject);
begin
  TekObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  NapolniSeznamCenikov;
end;

end.
