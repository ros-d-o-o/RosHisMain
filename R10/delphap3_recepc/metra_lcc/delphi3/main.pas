unit main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,IniFiles;

type
  TForm_Main = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Button7: TButton;
    Button2: TButton;
    Button1: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_Main: TForm_Main;

implementation

uses lcc_tool_API;

{$R *.DFM}

procedure TForm_Main.FormShow(Sender: TObject);
var
  filename : array[ 0 .. MAX_PATH + 1 ] of Char;
  size : Integer;
begin
  Edit1.Text := '';
  size := MAX_PATH;
  if LCC_DEI_GetFileName( filename , size ) = 0
    then Edit1.Text := StrPas( filename )
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
end;

procedure TForm_Main.Button7Click(Sender: TObject);
begin
  Close;
end;

procedure TForm_Main.Button2Click(Sender: TObject);
var
  ini : TIniFile;
  filename : String;
begin
  if MessageDlg( Format( 'Write data to file "%s"?' , [ Edit1.Text ] ) , mtConfirmation , [ mbYes , mbNo ] , 0 ) = mrYes then
    begin
      filename := Edit1.Text;

      DeleteFile( filename );

      ini := TIniFile.Create( filename );

      // write Main section
      ini.WriteString( 'Main' , 'Signature' , 'Sale' );
      ini.WriteString( 'Main' , 'Handle' , 'Sihot' );
      ini.WriteString( 'Main' , 'State' , '1' );

      // enumerate Inputs - one card
      ini.WriteString( 'Input' , '1' , 'Input 1' );

      // set Input 1 - card data
      ini.WriteString( 'Input 1' , 'Type' , '2' );
      ini.WriteString( 'Input 1' , 'Hotel' , '1' );
      ini.WriteString( 'Input 1' , 'Hotel Data' , 'Hotel data 1' );
      ini.WriteString( 'Input 1' , 'Access' , '1001' );
      ini.WriteString( 'Input 1' , 'Access Data' , 'Access Data 1' );
      ini.WriteString( 'Input 1' , 'Name' , 'ID HIT (123456..11)' );

      ini.WriteString( 'Hotel data 1' , 'Type' , '2' );
      ini.WriteString( 'Hotel data 1' , 'IntEdit_K1' , '204' );
      ini.WriteString( 'Hotel data 1' , 'Duplicate' , '2' );
      ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_From' , '20020626' );
      ini.WriteString( 'Hotel data 1' , 'MaskEdit_AbsoluteDate_To' , '20020628' );

      ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_From' , '20020626' );
      ini.WriteString( 'Access Data 1' , 'MaskEdit_AbsoluteDate_To' , '20020628' );

//      ini.WriteString( 'Input 1 H' , 'IntEdit_NumberOfDays' , '5' );
//      ini.WriteString( 'Input 1 H' , 'IntEdit_K1' , '555' );

      ini.Free;
    end;
end;

procedure TForm_Main.Button1Click(Sender: TObject);
begin
  if LCC_DEI_SaleAndBill <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
end;

procedure TForm_Main.Button3Click(Sender: TObject);
label
  99;
var
  ini : TIniFile;
  filename : String;
begin
  filename := Edit1.Text;

  ini := TIniFile.Create( filename );

  if CompareStr( ini.ReadString( 'Main' , 'Signature' , '' ) , 'Sale' ) <> 0 then
    begin
      MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
      goto 99;
    end;

  case ini.ReadInteger( 'Main' , 'State' , 0 ) of
    1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
    2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );
    3 :  MessageDlg( Format( 'File is processed. Card number = "%s"' , [ ini.ReadString( 'Card' , '1' , '' ) ] ) , mtInformation , [ mbOK ] , 0 );
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end;

99:
  ini.Free;
end;

procedure TForm_Main.Button4Click(Sender: TObject);
var
  ini : TIniFile;
  filename : String;
begin
  if MessageDlg( Format( 'Write data to file "%s"?' , [ Edit1.Text ] ) , mtConfirmation , [ mbYes , mbNo ] , 0 ) = mrYes then
    begin
      filename := Edit1.Text;

      DeleteFile( filename );

      ini := TIniFile.Create( filename );

      // write Main section
      ini.WriteString( 'Main' , 'Signature' , 'Info' );
      ini.WriteString( 'Main' , 'Handle' , 'Sample 2' );
      ini.WriteString( 'Main' , 'State' , '1' );

      ini.Free;
    end;
end;

procedure TForm_Main.Button5Click(Sender: TObject);
begin
  if LCC_DEI_InfoAndDone <> 0 then
    MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
end;

procedure TForm_Main.Button6Click(Sender: TObject);
label
  99;
var
  ini : TIniFile;
  filename : String;
begin
  filename := Edit1.Text;

  ini := TIniFile.Create( filename );

  if CompareStr( ini.ReadString( 'Main' , 'Signature' , '' ) , 'Info' ) <> 0 then
    begin
      MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
      goto 99;
    end;

  case ini.ReadInteger( 'Main' , 'State' , 0 ) of
    1 :  MessageDlg( 'File is created.' , mtInformation , [ mbOK ] , 0 );
    2 :  MessageDlg( 'File is in process.' , mtInformation , [ mbOK ] , 0 );
    3 :  MessageDlg( Format( 'File is processed. Card number = "%s"' , [ ini.ReadString( 'Info' , 'Card' , '' ) ] ) , mtInformation , [ mbOK ] , 0 );
    else MessageDlg( 'Error!' , mtError , [ mbOK ] , 0 );
  end;

99:
  ini.Free;
end;

end.
