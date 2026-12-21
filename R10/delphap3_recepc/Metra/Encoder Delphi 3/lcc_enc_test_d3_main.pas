unit lcc_enc_test_d3_main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniFiles, ExtCtrls, StdCtrls, ComCtrls, lcc_enc_TLB;

type
  TForm_Main = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Image1: TImage;
    Label12: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    GroupBox2: TGroupBox;
    Image2: TImage;
    Label1: TLabel;
    Edit4: TEdit;
    GroupBox3: TGroupBox;
    Image_K0: TImage;
    Label2: TLabel;
    Edit5: TEdit;
    GroupBox4: TGroupBox;
    Image4: TImage;
    TabSheet3: TTabSheet;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Edit6: TEdit;
    Label3: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Edit7: TEdit;
    CheckBox1: TCheckBox;
    Label10: TLabel;
    Edit8: TEdit;
    TabSheet2: TTabSheet;
    Button5: TButton;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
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
    Label32: TLabel;
    Button6: TButton;
    Button7: TButton;
    Label7: TLabel;
    ComboBox1: TComboBox;
    Button8: TButton;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    Label11: TLabel;
    CheckBox4: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
  private
    { Private declarations }
    LCCEncoder1 : ILCCEncoder;
  public
    { Public declarations }
  end;

var
  Form_Main: TForm_Main;

implementation

{$R *.DFM}

procedure TForm_Main.FormCreate(Sender: TObject);
begin
  LCCEncoder1 := CoLCCEncoder.Create;

  Application.Title := Caption;

  PageControl1.ActivePage := TabSheet1;

  Edit1.Text := DateToStr( Now );
  Edit3.Text := '6';
  ComboBox1.ItemIndex := 2;
end;

procedure TForm_Main.Edit1Change(Sender: TObject);
begin
  try
    Edit2.Text := DateToStr( StrToDate( Edit1.Text ) + StrToInt( Edit3.Text ) );
  except
    Edit2.Text := EmptyStr;
  end;
end;

procedure TForm_Main.Edit2Change(Sender: TObject);
begin
  try
    Edit3.Text := IntToStr( Round( StrToDate( Edit2.Text ) - StrToDate( Edit1.Text ) ) );
  except
  end;
end;

procedure TForm_Main.Edit3Change(Sender: TObject);
begin
  try
    Edit2.Text := DateToStr( StrToDate( Edit1.Text ) + StrToInt( Edit3.Text ) );
  except
    Edit2.Text := EmptyStr;
  end;
end;

procedure TForm_Main.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '-' then
    try
      Key := #0;
      Edit1.Text := DateToStr( StrToDate( Edit1.Text ) - 1 );
    except
    end;
  if Key = '+' then
    try
      Key := #0;
      Edit1.Text := DateToStr( StrToDate( Edit1.Text ) + 1 );
    except
    end;
end;

procedure TForm_Main.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '-' then
    try
      Key := #0;
      Edit2.Text := DateToStr( StrToDate( Edit2.Text ) - 1 );
    except
    end;
  if Key = '+' then
    try
      Key := #0;
      Edit2.Text := DateToStr( StrToDate( Edit2.Text ) + 1 );
    except
    end;
end;

procedure TForm_Main.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = '-' then
    try
      Key := #0;
      Edit3.Text := IntToStr( StrToInt( Edit3.Text ) - 1 );
    except
    end;
  if Key = '+' then
    try
      Key := #0;
      Edit3.Text := IntToStr( StrToInt( Edit3.Text ) + 1 );
    except
    end;
end;

procedure TForm_Main.Button2Click(Sender: TObject);
begin
  Button2.Enabled := False;
  try
    LCCEncoder1.Login( Handle );
  finally
    Button2.Enabled := True;
  end;
end;

procedure TForm_Main.Button1Click(Sender: TObject);
begin
  LCCEncoder1.SystemSetup( Handle );
end;

procedure TForm_Main.Button3Click(Sender: TObject);
begin
  LCCEncoder1.RefreshTables;
end;

procedure TForm_Main.Button4Click(Sender: TObject);
begin
  LCCEncoder1.IssueClear;
  if Edit6.Text <> '' then
    begin
      LCCEncoder1.IssueTicket := StrToIntDef( Edit6.Text, 0 );
      LCCEncoder1.IssueTicketDateFrom := StrToDate( Edit1.Text );
      LCCEncoder1.IssueTicketDateTo   := StrToDate( Edit2.Text );
      LCCEncoder1.IssueTicketLocker := StrToIntDef( Edit8.Text, 0 );
      if CheckBox4.Checked
        then LCCEncoder1.IssueTicketPlaceLimit[ 31 - 1 ] := 2
        else LCCEncoder1.IssueTicketPlaceLimit[ 31 - 1 ] := 1;
    end;
  if Edit7.Text <> '' then
    begin
      LCCEncoder1.IssueHotel := StrToIntDef( Edit7.Text, 0 );
      LCCEncoder1.IssueHotelDateFrom := StrToDate( Edit1.Text );
      LCCEncoder1.IssueHotelDateTo   := StrToDate( Edit2.Text );
      LCCEncoder1.IssueHotelRoom := StrToIntDef( Edit5.Text, 0 );
      LCCEncoder1.IssueHotelDuplicate := CheckBox1.Checked;
    end;
  LCCEncoder1.IssueName := Edit4.Text;
  LCCEncoder1.IssueCheck;
  Label3.Caption := FloatToStr( LCCEncoder1.IssueValue );
  if LCCEncoder1.Issue( Handle, ComboBox1.ItemIndex ) <> 0 then
    if ComboBox1.ItemIndex <> 2 then
      ShowMessage( 'Issue Failed!' );
end;

procedure TForm_Main.Button5Click(Sender: TObject);
begin
  Label24.Caption := '-';
  Label27.Caption := '-';
  Label28.Caption := '-';
  Label18.Caption := '-';
  Label29.Caption := '';
  Label19.Caption := '-';
  Label20.Caption := '-';
  Label30.Caption := '';
  Label21.Caption := '-';
  Label22.Caption := '-';
  Label32.Caption := '';
  Label11.Caption := '-';
  Button6.Enabled := False;
  Button7.Enabled := False;
  Button8.Enabled := False;
  CheckBox2.Checked := False;
  CheckBox2.Enabled := False;
  CheckBox3.Checked := False;
  CheckBox3.Enabled := False;
  if LCCEncoder1.Read( Handle, ComboBox1.ItemIndex ) = 0 then
    begin
      // read
      Label24.Caption := IntToStr( LCCEncoder1.ReadNumber );
      if LCCEncoder1.ReadValid
        then Label27.Caption := 'Yes'
        else Label27.Caption := 'No';
      if LCCEncoder1.ReadUsed
        then Label28.Caption := 'Yes'
        else Label28.Caption := 'No';
      if LCCEncoder1.ReadTicket <> 0 then
        Label18.Caption := IntToStr( LCCEncoder1.ReadTicket );
      if LCCEncoder1.ReadHotel then
        Label19.Caption := 'Yes';
      if LCCEncoder1.ReadToken then
        begin
          Label20.Caption := Format( 'Balance: %d, Limit: %d, Dont Return: %d', [ LCCEncoder1.ReadTokenBalance, LCCEncoder1.ReadTokenLimit, LCCEncoder1.ReadTokenDonReturn ] );
        end;
      if LCCEncoder1.ReadName <> '' then
        Label21.Caption := '"' + LCCEncoder1.ReadName + '"';
      if LCCEncoder1.ReadDeposit then
        Label22.Caption := FloatToStr( LCCEncoder1.ReadDepositValue );

      // return
      if LCCEncoder1.ReturnAvailable then
        begin
          Button6.Enabled := True;
          if LCCEncoder1.ReadToken then
            begin
              if LCCEncoder1.ReturnTokenRefund > 0 then
                Label30.Caption := Label30.Caption + Format( '(Return-Refund: %d, Value: %f) ', [ LCCEncoder1.ReturnTokenRefund, LCCEncoder1.ReturnTokenRefundValue ] );
              if LCCEncoder1.ReturnTokenCharge > 0 then
                Label30.Caption := Label30.Caption + Format( '(Return-charge: %d, Value: %f) ', [ LCCEncoder1.ReturnTokenCharge, LCCEncoder1.ReturnTokenChargeValue ] );
            end;
          if LCCEncoder1.ReadDeposit then
            if LCCEncoder1.ReturnDeposit then
              Label32.Caption := Label32.Caption + Format( '(Return: %f) ', [ LCCEncoder1.ReturnDepositValue ] );
        end;

      // reversal
      if LCCEncoder1.ReversalAvailable then
        begin
          Button7.Enabled := True;
          if LCCEncoder1.ReadTicket <> 0 then
            Label29.Caption := Label29.Caption + Format( '(Reversal: %f) ', [ LCCEncoder1.ReversalTicketValue ] );
          if LCCEncoder1.ReadToken then
            Label30.Caption := Label30.Caption + Format( '(Reversal: %f) ', [ LCCEncoder1.ReversalTokenValue ] );
          if LCCEncoder1.ReadDeposit then
            Label32.Caption := Label32.Caption + Format( '(Reversal: %f) ', [ LCCEncoder1.ReversalDepositValue ] );
        end;

      // procedure exit
      if LCCEncoder1.ProcedureExitAvailable then
        begin
          Button8.Enabled := True;
          if LCCEncoder1.ProcedureExitTokenChargeAvailable then
            begin
              CheckBox2.Enabled := True;
              Label11.Caption := Format( '(Exit-charge: %d, Value: %f) ', [ LCCEncoder1.ProcedureExitTokenCharge, LCCEncoder1.ProcedureExitTokenChargeValue ] );
            end;
          CheckBox3.Enabled := LCCEncoder1.ProcedureExitAccount2Available;
        end;
    end;
end;

procedure TForm_Main.Button6Click(Sender: TObject);
begin
  LCCEncoder1.Return( Handle, ComboBox1.ItemIndex );
end;

procedure TForm_Main.Button7Click(Sender: TObject);
begin
  LCCEncoder1.Reversal( Handle, ComboBox1.ItemIndex );
end;

procedure TForm_Main.Button8Click(Sender: TObject);
begin
  LCCEncoder1.ProcedureExitTokenChargeFlag := CheckBox2.Checked;
  LCCEncoder1.ProcedureExitAccount2Flag := CheckBox3.Checked;
  LCCEncoder1.ProcedureExit( Handle, ComboBox1.ItemIndex );
end;

end.
