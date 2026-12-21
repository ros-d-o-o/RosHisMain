unit FormPartnerPopusti;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Mask, wwdbedit,
  Wwdotdot, Wwdbcomb, wwdblook, Buttons, Data.DB;

type
  TfrmPartnerPopusti = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    grdKrit: TDBGrid;
    Label1: TLabel;
    rgTipGosta: TRadioGroup;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    btnNovi: TSpeedButton;
    btnSprememba: TSpeedButton;
    btnBrisanje: TSpeedButton;
    btnPrint: TSpeedButton;
    BitBtn1: TBitBtn;
    edPartner: TEdit;
    edNazivPartner: TEdit;
    procedure grdKritKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdKritEnter(Sender: TObject);
    procedure rgTipGostaClick(Sender: TObject);
    procedure btnNoviClick(Sender: TObject);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnSpremembaClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure edPartnerExit(Sender: TObject);
    procedure edPartnerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    TekociTip : double;
    procedure PostaviPregled;
    procedure ObdelajZapis;
  public
    { Public declarations }
    procedure Prikaz(ID,CRM : byte);
  end;

var
  frmPartnerPopusti: TfrmPartnerPopusti;

implementation

uses AppGlob, UnitListeREC, FormDodajPartnerPopusti,
  FormQRPartnerPopusti, UnitPrevod;

{$R *.DFM}

procedure TfrmPartnerPopusti.edPartnerExit(Sender: TObject);
begin
  TekociTip := StrToFloat(edPartner.Text);

  PostaviPregled;
end;

procedure TfrmPartnerPopusti.PostaviPregled;
begin
  with frmDodajPartner_P do begin
    sqlPartner_Popust.Close;

    sqlPartner_Popust.sql.Text := 'select * from PARTNER_POPUST where PART_GOST = ' + IntToStr(ID_oper);

    if rgTipGosta.ItemIndex = 1 then
      sqlPartner_Popust.sql.Text := sqlPartner_Popust.sql.Text + ' and PARTNER_ID = ' + FloatToStr(TekociTip);

    case rgOblika.ItemIndex of
      0 :  sqlPartner_Popust.sql.Text := sqlPartner_Popust.sql.Text +
                                         ' ORDER BY PARTNER_ID,POPUST_ID';
      1 :  sqlPartner_Popust.sql.Text := sqlPartner_Popust.sql.Text +
                                         ' ORDER BY POPUST_ID,PARTNER_ID';
    end;

    sqlPartner_Popust.Open;
  end;
end;

procedure TfrmPartnerPopusti.Prikaz(ID,CRM : byte);
begin
  frmDodajPartner_P.ID_oper := ID;
  frmDodajPartner_P.CRM_oper := CRM;

  if frmDodajPartner_P.ID_oper=0 then begin
    Panel1.Caption := PrevedenTekst('POVEZAVA PARTNER - POPUST');
    Label1.Caption := PrevedenTekst('Izbira partnerja');
    Label2.Caption := PrevedenTekst('Partner');
  end
  else begin
    Panel1.Caption := PrevedenTekst('POVEZAVA GOST - POPUST');
    Label1.Caption := PrevedenTekst('Izbira gosta');
    Label2.Caption := PrevedenTekst('Gost');
  end;

  TekociTip := 0;
  edPartner.Text := '0';
  edNazivPartner.Text := '';

  rgTipGosta.ItemIndex := 0;
  edPartner.Visible := false;
  edNazivPartner.Visible := false;
  Label2.Visible := false;

  rgOblika.ItemIndex := 0;
  {ActiveControl := rgTipGosta;}

  PostaviPregled;
  ActiveControl := grdKrit;

  ShowModal;

end;

procedure TfrmPartnerPopusti.grdKritKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_Delete : begin
                  Key := 0;
                  btnBrisanjeClick(Sender);
                end;
    VK_Insert : begin
                  Key := 0;
                  btnNoviClick(Sender);
                end;
    VK_RETURN : begin
                  Key := 0;
                  btnSpremembaClick(Sender);
                end;
  end;
end;

procedure TfrmPartnerPopusti.grdKritEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmPartnerPopusti.rgTipGostaClick(Sender: TObject);
begin
  if rgTipGosta.ItemIndex = 0 then begin
    edPartner.Visible := false;
    edNazivPartner.Visible := false;
    Label2.Visible := false;
  end
  else begin
    edPartner.Visible := true;
    edNazivPartner.Visible := true;
    Label2.Visible := true;
  end;
end;

procedure TfrmPartnerPopusti.ObdelajZapis;
var
  Id1 : Double;
  Id2 : LongInt;
begin
  with frmDodajPartner_P do begin

    if frmDodajPartner_P.ShowModal = mrOK then begin
      sqlPartner_Popust.Post;

      Id1 := sqlPartner_PopustPARTNER_ID.Value;
      Id2 := sqlPartner_PopustPOPUST_ID.AsInteger;

      PostaviPregled;
      sqlPartner_Popust.Locate('PARTNER_ID;POPUST_ID',VarArrayOf([Id1,Id2]),[]);
    end
    else
      sqlPartner_Popust.Cancel;
  end;
end;

procedure TfrmPartnerPopusti.btnNoviClick(Sender: TObject);
begin
  with frmDodajPartner_P do begin
    frmDodajPartner_P.Operacija := 0;
    sqlPartner_Popust.Insert;
    sqlPartner_Popust['PART_GOST'] := ID_oper;

    if rgTipGosta.ItemIndex = 1 then
      sqlPartner_Popust['PARTNER_ID'] := TekociTip;

    ObdelajZapis;
  end;
end;

procedure TfrmPartnerPopusti.btnBrisanjeClick(Sender: TObject);
begin
  with frmDodajPartner_P do
    if not (sqlPartner_Popust.BOF AND sqlPartner_Popust.EOF) then
      SplosnoBrisanje(sqlPartner_Popust, 'Potrdi brisanje vrstice!');
end;

procedure TfrmPartnerPopusti.btnSpremembaClick(Sender: TObject);
begin
  with frmDodajPartner_P do
    if not (sqlPartner_Popust.BOF AND sqlPartner_Popust.EOF) then begin
      frmDodajPartner_P.Operacija := 1;
      sqlPartner_Popust.Edit;
      ObdelajZapis;
    end
    else begin
      btnNoviClick(Sender);
    end;
end;

procedure TfrmPartnerPopusti.btnPrintClick(Sender: TObject);
begin
  if rgOblika.ItemIndex=0 then
    try
      if QRPartnerPopust = nil then begin
         QRPartnerPopust:=TQRPartnerPopust.create(self);
      end;

      TiskajPartnerPopust;

    finally
      QRPartnerPopust.Free;
      QRPartnerPopust:=Nil;
    end;

end;

procedure TfrmPartnerPopusti.edPartnerKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  SifraG : double;
  Sifra, drz_id : integer;
  Naziv, naslov,kraj,rojen,opomba,spo : string;
  OK : boolean;
begin
  with frmDodajPartner_P do
    case key of
      VK_F2 : if ID_oper = 0 then begin
                if ListaPartnerjev(sifra, naziv) then begin
                  TekociTip := sifra;
                  edPartner.Text := FloatToStr(TekociTip);
                  edNazivPartner.Text := naziv;
                end;
              end
              else begin
                if CRM_oper=1 then
                  OK := ListaCRM_Gostov(sifraG, Naziv,naslov,kraj,rojen,opomba,drz_id,spo)
                else
                  OK := ListaVsehGostov(sifraG, Naziv,naslov,kraj,rojen,opomba,drz_id,spo);

                if OK then begin
                  TekociTip := sifraG;
                  edPartner.Text := FloatToStr(TekociTip);
                  edNazivPartner.Text := naziv;
                end;
              end;
    end;
end;

end.
