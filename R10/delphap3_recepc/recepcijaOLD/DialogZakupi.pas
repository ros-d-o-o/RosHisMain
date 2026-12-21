unit DialogZakupi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DIALOGOSNOVA, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls;

type
  TdlgZakupi = class(TdlgOsnova)
    cbObrat: TComboBox;
    Label1: TLabel;
    edTipProstora: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    cbTipProstora: TDBLookupComboBox;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Label6: TLabel;
    DBEdit5: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edTipProstoraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit4Exit(Sender: TObject);
    procedure DBEdit5KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit5Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgZakupi: TdlgZakupi;

implementation

uses DataZakupi, DataRezervacije, RecpGlob, UnitListeREC, Global_params,
  FormIzbiraProstora, UnitPrevod;

{$R *.DFM}

procedure TdlgZakupi.FormShow(Sender: TObject);
var
  Obrat : Integer;
begin
  inherited;
  Obrat := dmZakupi.tblZakupiOBRAT_ID.AsInteger;
  if Obrat<0 then
    Obrat := 0;
  cbObrat.ItemIndex := PozicijaObrata(Obrat);
end;

procedure TdlgZakupi.cbObratChange(Sender: TObject);
begin
  dmZakupi.tblZakupiOBRAT_ID.AsInteger := SifraObrataIzPozicije(cbObrat.ItemIndex);
end;

procedure TdlgZakupi.FormCreate(Sender: TObject);
begin
  inherited;
  with cbObrat do
    begin
      Items.Assign(SeznamObratov);
      ItemIndex := PozicijaObrata(RecpGlob.TekociObrat);
    end;
end;

procedure TdlgZakupi.edTipProstoraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    begin
      ActiveControl := cbTipProstora;
      cbTipProstora.DropDown;
      Key := 0;
    end;
end;

procedure TdlgZakupi.DBEdit4Exit(Sender: TObject);
begin
  inherited;
  if dmZakupi.tblZakupiSTEVILO.AsInteger > 1 then begin
    Label6.Visible := false;
    DBEdit5.Visible := false;
  end
  else begin
    Label6.Visible := true;
    DBEdit5.Visible := true;
  end;
end;

procedure TdlgZakupi.DBEdit5KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var Soba,status:integer;
    D_od : TDateTime;
begin
  inherited;
  with dmZakupi do
    case key of
      VK_F2 : begin
                Key:=0;
                if tblZakupiDATUM_OD.AsDateTime<Date then
                  D_od := Date
                else
                  D_od := tblZakupiDATUM_OD.AsDateTime;

                if frmIzbiraProstora.IzbiraProstora(false,
                                                    tblZakupiOBRAT_ID.AsInteger,0, 0,
                                                    tblZakupiTIP_PROSTOR_ID.AsInteger,
                                                    D_od,tblZakupiDATUM_DO.AsDateTime,
                                                    'N', Soba) then
                  tblZakupiPROSTOR_ID.AsInteger:=Soba;
              end;
      VK_F3 : begin
                Key:=0;
                if ListaSobTipa(tblZakupiOBRAT_ID.AsInteger,0,tblZakupiTIP_PROSTOR_ID.AsInteger,
                                 Soba,status) then
                  tblZakupiPROSTOR_ID.AsInteger:=Soba;
              end;
    end;
end;

procedure TdlgZakupi.DBEdit5Exit(Sender: TObject);
var tip,status,nadstropje:integer;
    Tekst,Lega : string;
begin
  inherited;

  with dmZakupi do begin
    if tblZakupiPROSTOR_ID.AsInteger = 0 then exit;

    if SobaObstaja(tblZakupiOBRAT_ID.AsInteger,0,tblZakupiPROSTOR_ID.AsInteger, tip,status,nadstropje,Lega) then begin
      if not(tblZakupiTIP_PROSTOR_ID.AsInteger=tip) then begin
        if Prevedi_prm then
          Tekst := 'Tip sobe ne odgovara! Dali odabrem drugi tip sobe?'
        else
          Tekst := 'Tip prostora ni ustrezen! Ali doloèim ustrezen tip?';

        if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
          tblZakupiTIP_PROSTOR_ID.AsInteger := tip;
        end
        else begin
          ActiveControl:=DBEdit5;
          DBEdit5.SelectAll;
        end;
      end;
    end
    else begin
      ActiveControl:=DBEdit5;
      DBEdit5.SelectAll;
    end;
  end;
end;

end.
