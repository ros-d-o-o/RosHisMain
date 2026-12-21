unit DialogPartner;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls, wwdblook, 
  Wwdbedit, Mask, Wwdotdot, Wwdbcomb, DB, Wwtable;

type
  TdlgPartnerji = class(TdlgOsnova)
    TabPartner: TPageControl;
    Osnova: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    DBENaziv: TwwDBEdit;
    DBENaslov: TwwDBEdit;
    DBLookupPosta: TwwDBLookupCombo;
    DBEdavcna: TwwDBEdit;
    wwDBEdit4: TwwDBEdit;
    wwDBEdit5: TwwDBEdit;
    wwDBEdit6: TwwDBEdit;
    wwDBEdit7: TwwDBEdit;
    wwDBEdit8: TwwDBEdit;
    wwDBEdit9: TwwDBEdit;
    Kupci: TTabSheet;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    MemoNazivmemo: TDBMemo;
    wwDBEdit10: TwwDBEdit;
    wwDBEdit11: TwwDBEdit;
    dbKlavzula: TwwDBEdit;
    wwDBEdit13: TwwDBEdit;
    wwDBEdit14: TwwDBEdit;
    wwDBEdit15: TwwDBEdit;
    Dobavitelji: TTabSheet;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    DBMemo2: TDBMemo;
    wwDBEdit16: TwwDBEdit;
    wwDBEdit17: TwwDBEdit;
    wwDBEdit18: TwwDBEdit;
    wwDBEdit19: TwwDBEdit;
    wwDBEdit20: TwwDBEdit;
    wwDBEdit21: TwwDBEdit;
    wwDBEdit22: TwwDBEdit;
    wwDBEdit23: TwwDBEdit;
    Kreditorji: TTabSheet;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    DBMemo3: TDBMemo;
    wwDBEdit24: TwwDBEdit;
    wwDBEdit25: TwwDBEdit;
    wwDBEdit27: TwwDBEdit;
    wwDBEdit28: TwwDBEdit;
    wwDBEdit29: TwwDBEdit;
    Zdravstvo: TTabSheet;
    Label33: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    DBMemo4: TDBMemo;
    wwDBEdit26: TwwDBEdit;
    wwDBEdit30: TwwDBEdit;
    wwDBEdit31: TwwDBEdit;
    wwDBEdit32: TwwDBEdit;
    wwDBEdit33: TwwDBEdit;
    wwDBEdit34: TwwDBEdit;
    wwDBEdit35: TwwDBEdit;
    wwDBEdit36: TwwDBEdit;
    Strmesta: TTabSheet;
    Dodatki: TTabSheet;
    Label6: TLabel;
    DBLookUpOce: TwwDBLookupCombo;
    BitBtnSinc_id: TBitBtn;
    cbTipPartnerja: TwwDBLookupCombo;
    cbKlavzula: TwwDBLookupCombo;
    edPartner_id: TwwDBEdit;
    Label45: TLabel;
    edNazivPosta: TwwDBEdit;
    Label46: TLabel;
    procedure DBLookupPostaEnter(Sender: TObject);
    procedure DBLookupPostaExit(Sender: TObject);
    procedure DBLookupPostaNotInList(Sender: TObject;
      LookupTable: TwwTable; NewValue: string; var Accept: Boolean);
    procedure DBLookupNazivPosteNotInList(Sender: TObject;
      LookupTable: TwwTable; NewValue: string; var Accept: Boolean);
    procedure DBLookupNazivPosteEnter(Sender: TObject);
    procedure DBLookupNazivPosteExit(Sender: TObject);
    procedure DBENazivExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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

uses
  DataPartnerji, DataPartnerjiOsnova, DataSQL;

var
  pomposta:String;
  senaziv:Boolean;

{$R *.DFM}

procedure TdlgPartnerji.DBLookupPostaEnter(Sender: TObject);
var
 pomp : Integer;
begin
  pomp:=dmPartnerji.tblPartnerjiPartner_id.AsInteger;
  inherited;
    with dmPartnerji do
    Begin
         if UpperCase(TblPoste.IndexFieldnames) <>'POSTA_ID' then
            TblPoste.IndexFieldnames:='POSTA_ID';
    End;
  dmPartnerji.tblPartnerjiPartner_id.AsInteger:=pomp;
end;

procedure TdlgPartnerji.DBLookupPostaExit(Sender: TObject);
begin
  inherited;
    with DMpartnerji do
    begin
         tblPoste.LOCATE('POSTA_ID',tblPartnerji.FIELDBYNAME('POSTA_ID').AsInteger,[]);
         IF  (tblPartnerji.STATE=dsEdit) or (tblPartnerji.STATE=dsInsert) then
         Begin
              tblPartnerji.FIELDBYNAME('NAZIVPOSTA').ASSTRING:=tblPOSTe.FIELDBYNAME('NAZIVPOSTA').ASSTRING;
//              tblPartnerji.FIELDBYNAME('POSTA_ID').ASSTRING:=tblPOSTe.FIELDBYNAME('POSTA_ID').ASSTRING;
         End;
    end;
end;

procedure TdlgPartnerji.DBLookupPostaNotInList(Sender: TObject;
  LookupTable: TwwTable; NewValue: string; var Accept: Boolean);
begin
  inherited;
  Accept:=True;
  with DMPartnerji do
  begin
       TblPoste.insert;
       Tblposte.fieldbyname('posta_id').asstring:=NewValue;
       pomposta:=NewValue;
       senaziv:=true;
       TblPoste.post;
       TblPoste.edit;
  end;

end;

procedure TdlgPartnerji.DBLookupNazivPosteNotInList(Sender: TObject;
  LookupTable: TwwTable; NewValue: string; var Accept: Boolean);
begin
  inherited;
  Accept:=True;
  If senaziv then
  begin
    with DMPartnerji do
    begin
       Tblposte.Locate('Posta_id',pomposta,[]);
       Tblposte.edit;
       Tblposte.fieldbyname('nazivposta').asstring:=NewValue;
       Tblposte.post;
    end;
    senaziv:=False;
  end
  else {prvo se je vnesel naziv - tega ne dopustimo !}
  begin
       Accept:=False;
       ShowMessage('Številka pošte ni vpisana');
  end;

end;

procedure TdlgPartnerji.DBLookupNazivPosteEnter(Sender: TObject);
var
 pomp : Integer;
begin
  pomp:=dmPartnerji.tblPartnerjiPartner_id.AsInteger;
  inherited;
    with dmPartnerji do
    Begin
         if UpperCase(TblPoste.IndexFieldnames) <>'NAZIVPOSTA' then
            TblPoste.IndexFieldnames:='NAZIVPOSTA';
    End;
  dmPartnerji.tblPartnerjiPartner_id.AsInteger:=pomp;
end;

procedure TdlgPartnerji.DBLookupNazivPosteExit(Sender: TObject);
begin
  inherited;
    with DMpartnerji do
    begin
         tblPoste.LOCATE('POSTA_ID',tblPartnerji.FIELDBYNAME('POSTA_ID').AsInteger,[]);
         IF  (tblPartnerji.STATE=dsEdit) or (tblPartnerji.STATE=dsInsert) then
         Begin
              tblPartnerji.FIELDBYNAME('NAZIVPOSTA').ASSTRING:=tblPOSTe.FIELDBYNAME('NAZIVPOSTA').ASSTRING;
              tblPartnerji.FIELDBYNAME('POSTA_ID').ASSTRING:=tblPOSTe.FIELDBYNAME('POSTA_ID').ASSTRING;
         End;
    end;

end;

procedure TdlgPartnerji.DBENazivExit(Sender: TObject);
begin
  inherited;
  {napolnimo še fakturni naziv}
  if dmPartnerji.tblPartnerjiNazivMemo.AsString = '' then
     dmPartnerji.tblPartnerjiNazivMemo.AsString:=dmPartnerji.tblPartnerjiNaziv.AsString;
end;

procedure TdlgPartnerji.FormShow(Sender: TObject);
begin
  inherited;
  TabPartner.ActivePage:=Osnova;
end;
procedure TdlgPartnerji.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key= VK_F10 then Begin
     key:=0;
     TabPartner.SelectNextPage(True);
  end;

end;

procedure TdlgPartnerji.DBEdavcnaExit(Sender: TObject);
begin
  inherited;
  //poiscimo ali ta številka že obstaja
  if dmPartnerji.tblPartnerjiDAVCNASTEVILKA.AsInteger > 0 then Begin
        dmSQL.Query('SELECT DAVCNASTEVILKA, PARTNER_ID,NAZIV FROM PARTNER WHERE DAVCNASTEVILKA ='+IntToStr(dmPartnerji.tblPartnerjiDAVCNASTEVILKA.AsInteger),dmPartnerji.tblPartnerji.ConnectionName);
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
        dmSQL.Query('SELECT PARTNER_ID,NAZIV, DAVCNASTEVILKA FROM PARTNER WHERE PARTNER_ID ='+IntToStr(dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger),dmPartnerji.tblPartnerji.ConnectionName);
        if not dmSQL.Prazno then
           if dmPartnerji.tblPartnerjiPARTNER_ID.AsInteger = dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger then Begin
              MessageDlg('Šifra že obstaja za partnerja ! '+dmSQL.SQL.FieldByName('PARTNER_ID').AsString+' '+dmSQL.SQL.FieldByName('NAZIV').AsString, mtConfirmation, [mbYes, mbNo], 0);
              edPartner_id.Text:='';
              ActiveControl:=edPartner_id;
           end;
  end; // if > 0

end;

initialization
  RegisterClass(TdlgPartnerji);
end.
