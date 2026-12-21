unit DialogPartnerji;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls,
  wwdbedit, Wwdotdot, Wwdbcomb;

type
  TdlgPartnerji = class(TdlgOsnova)
    Label1: TLabel;
    edPartner_id: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    dbNazivPosta: TDBEdit;
    Label8: TLabel;
    DBEdavcna: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBEdit11: TDBEdit;
    Label12: TLabel;
    DBEdit12: TDBEdit;
    Label13: TLabel;
    DBEdit13: TDBEdit;
    Label14: TLabel;
    DBEdit14: TDBEdit;
    Label15: TLabel;
    DBEdit15: TDBEdit;
    Label16: TLabel;
    DBMemo1: TDBMemo;
    Label17: TLabel;
    DBEdit16: TDBEdit;
    Label18: TLabel;
    DBEdit17: TDBEdit;
    Label19: TLabel;
    DBEdit18: TDBEdit;
    Label20: TLabel;
    DBEdit19: TDBEdit;
    Label21: TLabel;
    DBEdit20: TDBEdit;
    Label22: TLabel;
    DBEdit21: TDBEdit;
    Label23: TLabel;
    DBEdit22: TDBEdit;
    Label24: TLabel;
    DBEdit23: TDBEdit;
    Label25: TLabel;
    DBEdit24: TDBEdit;
    Label26: TLabel;
    DBEdit25: TDBEdit;
    Label27: TLabel;
    DBEdit26: TDBEdit;
    Label28: TLabel;
    cbPoste: TDBLookupComboBox;
    cbTip: TwwDBComboBox;
    procedure DBEdit6KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPosteExit(Sender: TObject);
    procedure DBEdavcnaExit(Sender: TObject);
    procedure edPartner_idExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgPartnerji: TdlgPartnerji;

implementation

uses DataPartnerji, DataSQL;

{$R *.DFM}

procedure TdlgPartnerji.DBEdit6KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
   if Key = VK_F2 then
    begin
      Key := 0;
      cbPoste.DropDown;
      ActiveControl:=cbPoste;
    end;

end;

procedure TdlgPartnerji.cbPosteExit(Sender: TObject);
begin
  inherited;
  dbNazivPosta.Text:=cbPoste.Text;
end;

procedure TdlgPartnerji.DBEdavcnaExit(Sender: TObject);
begin
  inherited;
  if dmPartnerji.tblPartnerjiDAVCNASTEVILKA.AsInteger > 0 then Begin
        dmSQL.Query('SELECT DAVCNASTEVILKA, PARTNER_ID,NAZIV FROM PARTNER WHERE DAVCNASTEVILKA ='+IntToStr(dmPartnerji.tblPartnerjiDAVCNASTEVILKA.AsInteger),'DBRECEPC');
        if not dmSQL.Prazno then
           if dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger <> dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger then Begin
              MessageDlg('Davèna številka že obstaja za partnerja ! '+dmSQL.SQL.FieldByName('PARTNER_ID').AsString+' '+dmSQL.SQL.FieldByName('NAZIV').AsString, mtConfirmation, [mbYes, mbNo], 0);
              ActiveControl:=DBEdavcna;
           end;
  end; // if > 0

end;

procedure TdlgPartnerji.edPartner_idExit(Sender: TObject);
begin
  inherited;
  if dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger > 0 then Begin
        dmSQL.Query('SELECT PARTNER_ID,NAZIV, DAVCNASTEVILKA FROM PARTNER WHERE PARTNER_ID ='+IntToStr(dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger),'DBRECEPC');
        if not dmSQL.Prazno then
           if dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger = dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger then Begin
              MessageDlg('Šifra že obstaja za partnerja ! '+dmSQL.SQL.FieldByName('PARTNER_ID').AsString+' '+dmSQL.SQL.FieldByName('NAZIV').AsString, mtConfirmation, [mbYes, mbNo], 0);
              edPartner_id.Text:='';
              ActiveControl:=edPartner_id;
           end;
  end; // if > 0

end;

end.
