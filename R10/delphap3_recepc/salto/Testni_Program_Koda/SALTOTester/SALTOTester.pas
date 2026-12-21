unit SALTOTester;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2010Blue, dxSkinscxPCPainter,
  dxBarBuiltInMenu, cxPC, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  Vcl.StdCtrls, Vcl.Menus, cxDropDownEdit, cxButtons, Vcl.ComCtrls, dxCore,
  cxDateUtils, cxCalendar;

type
  TForm1 = class(TForm)
    cxPageControl1: TcxPageControl;
    tab_CN: TcxTabSheet;
    tab_CC: TcxTabSheet;
    tab_CA: TcxTabSheet;
    tab_CO: TcxTabSheet;
    tab_CP: TcxTabSheet;
    tab_LT: TcxTabSheet;
    tab_CCM: TcxTabSheet;
    tab_CNM: TcxTabSheet;
    Label1: TLabel;
    ed_cn_encoder: TcxMaskEdit;
    btnSendCN: TcxButton;
    cb_cn_RetentionMode: TcxComboBox;
    Label2: TLabel;
    tab_Settings: TcxTabSheet;
    edIP: TcxTextEdit;
    edPort: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    ed_cn_room1: TcxTextEdit;
    ed_cn_room2: TcxTextEdit;
    ed_cn_room3: TcxTextEdit;
    ed_cn_room4: TcxTextEdit;
    Label9: TLabel;
    ed_cn_authgranted: TcxTextEdit;
    ed_cn_authdenied: TcxTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    cn_StartDate: TcxDateEdit;
    cn_EndDate: TcxDateEdit;
    Label12: TLabel;
    ed_cn_Operator: TcxTextEdit;
    Label13: TLabel;
    Label14: TLabel;
    ed_cn_Track1Data: TcxTextEdit;
    ed_cn_Track2Data: TcxTextEdit;
    Label15: TLabel;
    ed_cn_Track3Data: TcxTextEdit;
    Label16: TLabel;
    cb_cn_serial: TcxComboBox;
    Label17: TLabel;
    cc_cb_retention: TcxComboBox;
    cc_cb_serial: TcxComboBox;
    cc_EndDate: TcxDateEdit;
    btnSendCC: TcxButton;
    cc_StartDate: TcxDateEdit;
    cc_ed_authdenied: TcxTextEdit;
    cc_ed_authgranted: TcxTextEdit;
    cc_ed_encoder: TcxMaskEdit;
    cc_ed_operator: TcxTextEdit;
    cc_ed_room1: TcxTextEdit;
    cc_ed_room2: TcxTextEdit;
    cc_ed_room3: TcxTextEdit;
    cc_ed_room4: TcxTextEdit;
    cc_ed_track1data: TcxTextEdit;
    cc_ed_track2data: TcxTextEdit;
    cc_ed_track3data: TcxTextEdit;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    ca_ed_operator: TcxTextEdit;
    Label37: TLabel;
    ca_cb_serial: TcxComboBox;
    ca_ed_room1: TcxTextEdit;
    ca_cb_retention: TcxComboBox;
    ca_ed_encoder: TcxMaskEdit;
    btnSendCA: TcxButton;
    btnSendCO: TcxButton;
    co_ed_room: TcxTextEdit;
    Label38: TLabel;
    cp_ed_room: TcxTextEdit;
    Label39: TLabel;
    btnSendCP: TcxButton;
    Label40: TLabel;
    lt_ed_encoder: TcxMaskEdit;
    Label41: TLabel;
    lt_cb_retention: TcxComboBox;
    btnSendLT: TcxButton;
    Label43: TLabel;
    Label44: TLabel;
    cnm_ed_room1: TcxTextEdit;
    Label45: TLabel;
    cnm_ed_room2: TcxTextEdit;
    Label46: TLabel;
    cnm_ed_room3: TcxTextEdit;
    Label47: TLabel;
    cnm_ed_room4: TcxTextEdit;
    Label48: TLabel;
    cnm_ed_authgranted: TcxTextEdit;
    Label49: TLabel;
    cnm_ed_authdenied: TcxTextEdit;
    Label50: TLabel;
    cnm_CardStart: TcxDateEdit;
    Label51: TLabel;
    cnm_CardEnd: TcxDateEdit;
    Label52: TLabel;
    cnm_operator: TcxTextEdit;
    btnSendCNM: TcxButton;
    cnm_tel: TcxTextEdit;
    cnm_txtmsg: TcxTextEdit;
    Label53: TLabel;
    Label42: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    ccm_txtmsg: TcxTextEdit;
    ccm_operator: TcxTextEdit;
    ccm_CardEnd: TcxDateEdit;
    ccm_CardStart: TcxDateEdit;
    ccm_ed_authdenied: TcxTextEdit;
    ccm_ed_authgranted: TcxTextEdit;
    ccm_ed_room4: TcxTextEdit;
    ccm_ed_room3: TcxTextEdit;
    ccm_ed_room2: TcxTextEdit;
    ccm_ed_room1: TcxTextEdit;
    ccm_tel: TcxTextEdit;
    btnSendCCM: TcxButton;
    Label64: TLabel;
    cn_ed_NumCopies: TcxTextEdit;
    tab_P: TcxTabSheet;
    tab_L: TcxTabSheet;
    Label65: TLabel;
    p_cb_stlinije: TcxComboBox;
    Label66: TLabel;
    P_ed_encoder: TcxTextEdit;
    Label67: TLabel;
    Label68: TLabel;
    l_cb_stlinije: TcxComboBox;
    l_ed_encoder: TcxTextEdit;
    Label69: TLabel;
    p_texttowrite: TcxTextEdit;
    btnSendP: TcxButton;
    btnSendL: TcxButton;
    Label70: TLabel;
    p_cb_retention: TcxComboBox;
    Label71: TLabel;
    l_cb_retention: TcxComboBox;
    procedure btnSendCNClick(Sender: TObject);
    procedure btnSendCCClick(Sender: TObject);
    procedure btnSendCAClick(Sender: TObject);
    procedure btnSendCOClick(Sender: TObject);
    procedure btnSendCPClick(Sender: TObject);
    procedure btnSendLTClick(Sender: TObject);
    procedure btnSendCNMClick(Sender: TObject);
    procedure btnSendCCMClick(Sender: TObject);
    procedure btnSendPClick(Sender: TObject);
    procedure btnSendLClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses SALTOConnector;

procedure TForm1.btnSendCAClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CA;
begin
  IF((ca_ed_encoder.Text = '') OR (ca_cb_Retention.Text = '') OR (ca_ed_room1.Text = '')) then
  begin
    ShowMessage('Encoder, First Room & Retention Mode have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CA.Create(ca_ed_encoder.Text,ca_cb_Retention.Text[1],ca_ed_room1.Text);
  msg.OperatorData := ca_ed_Operator.Text;
  if(ca_cb_serial.Text = '')
  then msg.ReturnCardSerialNumber := 0
  else msg.ReturnCardSerialNumber := StrToInt(ca_cb_serial.Text);

  rezultat := TSALTOMsg_CA(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;

end;

procedure TForm1.btnSendCCClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CC;
begin
  IF((cc_ed_encoder.Text = '') OR (cc_cb_Retention.Text = '') OR (cc_ed_room1.Text = '')) then
  begin
    ShowMessage('Encoder, First Room & Retention Mode have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CC.Create(cc_ed_encoder.Text,cc_cb_Retention.Text[1],cc_ed_room1.Text);
  msg.SecondRoom := cc_ed_room2.Text;
  msg.ThirdRoom := cc_ed_room3.Text;
  msg.FourthRoom := cc_ed_room4.Text;
  msg.AuthorisationsGranted := cc_ed_authgranted.Text;
  msg.AuthorisationsDenied := cc_Ed_authdenied.Text;
  msg.Card_Start := cc_StartDate.Date;
  msg.Card_End := cc_EndDate.Date;
  msg.OperatorData := cc_ed_Operator.Text;
  msg.Track1Data := cc_ed_Track1Data.Text;
  msg.Track2Data := cc_ed_Track2Data.Text;
  msg.Track3Data := cc_ed_Track3Data.Text;
  if(cc_cb_serial.Text = '')
  then msg.ReturnCardSerialNumber := 0
  else msg.ReturnCardSerialNumber := StrToInt(cc_cb_serial.Text);

  rezultat := TSALTOMsg_CC(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;

end;

procedure TForm1.btnSendCCMClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CCM;
begin
  IF((ccm_tel.Text = '') OR (ccm_ed_room1.Text = '') OR (ccm_txtmsg.Text = '')) then
  begin
    ShowMessage('Phone Number, Room and TxtMsg have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CCM.Create(ccm_tel.Text,ccm_ed_room1.Text,ccm_txtmsg.Text);
  msg.SecondRoom := ccm_ed_room2.Text;
  msg.ThirdRoom := ccm_ed_room3.Text;
  msg.FourthRoom := ccm_ed_room4.Text;
  msg.AuthorisationsGranted := ccm_ed_authgranted.Text;
  msg.AuthorisationsDenied := ccm_ed_authdenied.Text;
  msg.Card_Start := ccm_CardStart.Date;
  msg.Card_End := ccm_CardEnd.Date;
  msg.OperatorData := ccm_Operator.Text;
  msg.TextMessage := ccm_txtmsg.Text;

  rezultat := TSALTOMsg_CCM(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendCNClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CN;
begin
  IF((ed_cn_encoder.Text = '') OR (cb_cn_RetentionMode.Text = '') OR (ed_cn_room1.Text = '')) then
  begin
    ShowMessage('Encoder, First Room & Retention Mode have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CN.Create(ed_cn_encoder.Text,cb_cn_RetentionMode.Text[1],ed_cn_room1.Text);
  msg.SecondRoom := ed_cn_room2.Text;
  msg.ThirdRoom := ed_cn_room3.Text;
  msg.FourthRoom := ed_cn_room4.Text;
  msg.AuthorisationsGranted := ed_cn_authgranted.Text;
  msg.AuthorisationsDenied := ed_cn_authdenied.Text;
  msg.Card_Start := cn_StartDate.Date;
  msg.Card_End := cn_EndDate.Date;
  msg.OperatorData := ed_cn_Operator.Text;
  msg.Track1Data := ed_cn_Track1Data.Text;
  msg.Track2Data := ed_cn_Track2Data.Text;
  msg.Track3Data := ed_cn_Track3Data.Text;
  msg.NumCopies := StrToInt(cn_ed_NumCopies.Text);
  if(cb_cn_serial.Text = '')
  then msg.ReturnCardSerialNumber := 0
  else msg.ReturnCardSerialNumber := StrToInt(cb_cn_serial.Text);

  rezultat := TSALTOMsg_CN(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendCNMClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CNM;
begin
  IF((cnm_tel.Text = '') OR (cnm_ed_room1.Text = '') OR (cnm_txtmsg.Text = '')) then
  begin
    ShowMessage('Phone Number, Room and TxtMsg have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CNM.Create(cnm_tel.Text,cnm_ed_room1.Text,cnm_txtmsg.Text);
  msg.SecondRoom := cnm_ed_room2.Text;
  msg.ThirdRoom := cnm_ed_room3.Text;
  msg.FourthRoom := cnm_ed_room4.Text;
  msg.AuthorisationsGranted := cnm_ed_authgranted.Text;
  msg.AuthorisationsDenied := cnm_ed_authdenied.Text;
  msg.Card_Start := cnm_CardStart.Date;
  msg.Card_End := cnm_CardEnd.Date;
  msg.OperatorData := cnm_Operator.Text;
  msg.TextMessage := cnm_txtmsg.Text;

  rezultat := TSALTOMsg_CNM(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendCOClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CO;
begin
 IF(co_ed_room.Text = '') then
  begin
    ShowMessage('Room has to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CO.Create(co_ed_room.Text);
  rezultat := TSALTOMsg_CO(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendCPClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_CP;
begin
 IF(cp_ed_room.Text = '') then
  begin
    ShowMessage('Room has to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_CP.Create(cp_ed_room.Text);
  rezultat := TSALTOMsg_CP(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendLClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_L;
begin
 IF((l_ed_encoder.Text = '') or (l_cb_stlinije.Text = '') or (l_cb_retention.Text = '')) then
  begin
    ShowMessage('All fields have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_L.Create(StrToInt(p_cb_stlinije.Text),p_ed_encoder.Text,p_cb_retention.Text[1]);
  rezultat := TSALTOMsg_L(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendLTClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_LT;
begin
 IF((lt_ed_encoder.Text = '') and (lt_cb_retention.Text = '')) then
  begin
    ShowMessage('Room & Retention has to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_LT.Create(lt_ed_encoder.Text,lt_cb_retention.Text[1]);
  rezultat := TSALTOMsg_LT(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

procedure TForm1.btnSendPClick(Sender: TObject);
var msg,rezultat : TSALTOMsg_P;
begin
 IF((p_ed_encoder.Text = '') or (p_cb_stlinije.Text = '') or (p_texttowrite.Text = '') or (p_cb_retention.Text = '')) then
  begin
    ShowMessage('All fields have to be filled.');
    Abort;
  end;

  msg := TSALTOMsg_P.Create(StrToInt(p_cb_stlinije.Text),p_ed_encoder.Text,p_cb_retention.Text[1],p_texttowrite.Text);
  rezultat := TSALTOMsg_P(modulSALTO.PosljiSaltoCommand(msg));

  if(rezultat <> nil) then
  begin
    if(rezultat.Odgovor <> nil) then
    begin
      if(rezultat.Odgovor.IsError) then
      begin
        ShowMessage(rezultat.Odgovor.ErrorMsg);
      end
      else ShowMessage(rezultat.msg);
    end;
  end;
end;

end.
