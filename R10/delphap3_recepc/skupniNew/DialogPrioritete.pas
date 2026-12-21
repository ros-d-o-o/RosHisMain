unit DialogPrioritete;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls, Mask, Db;

type
  TdlgPrioritete = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    CheckBox7: TCheckBox;
    CheckBox8: TCheckBox;
    CheckBox9: TCheckBox;
    CheckBox10: TCheckBox;
    CheckBox11: TCheckBox;
    CheckBox12: TCheckBox;
    procedure DBEdit1Exit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLookupComboBox1Exit(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure RefreshFrom;
    Procedure RefreshTo;
  end;

var
  dlgPrioritete: TdlgPrioritete;

implementation

uses
  DataPrioritete, DataSQL;

{$R *.DFM}

Procedure TdlgPrioritete.RefreshFrom;
 begin
  {}
  While Length(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString) <12 Do
   dmPrioritete.tblPrioritete.FieldByName('INFO').AsString := dmPrioritete.tblPrioritete.FieldByName('INFO').AsString + 'o';
   
  CheckBox1.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[1]) = 'X';
  CheckBox2.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[2]) = 'X';
  CheckBox3.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[3]) = 'X';
  CheckBox4.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[4]) = 'X';
  CheckBox5.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[5]) = 'X';
  CheckBox6.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[6]) = 'X';
  CheckBox7.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[7]) = 'X';
  CheckBox8.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[8]) = 'X';
  CheckBox9.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[9]) = 'X';
  CheckBox10.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[10]) = 'X';
  CheckBox11.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[11]) = 'X';
  CheckBox12.Checked := UpperCase(dmPrioritete.tblPrioritete.FieldByName('INFO').AsString[12]) = 'X';

 end;
Procedure TdlgPrioritete.RefreshTo;
 Var St : String;
 begin
  St := 'oooooooooooo';
  If CheckBox1.Checked Then
  St[1] := 'X';
  If CheckBox2.Checked Then
  St[2] := 'X';
  If CheckBox3.Checked Then
  St[3] := 'X';
  If CheckBox4.Checked Then
  St[4] := 'X';
  If CheckBox5.Checked Then
  St[5] := 'X';
  If CheckBox6.Checked Then
  St[6] := 'X';
  If CheckBox7.Checked Then
  St[7] := 'X';
  If CheckBox8.Checked Then
  St[8] := 'X';
  If CheckBox9.Checked Then
  St[9] := 'X';
  If CheckBox10.Checked Then
  St[10] := 'X';
  If CheckBox11.Checked Then
  St[11] := 'X';
  If CheckBox11.Checked Then
  St[12] := 'X';
  {}
  dmPrioritete.tblPrioritete.FieldByName('INFO').AsString := St;  
 end;

procedure TdlgPrioritete.DBEdit1Exit(Sender: TObject);
begin
  inherited;
  RefreshFrom;
  If dmPrioritete.tblPrioritete.State in [dsInsert] Then
   Begin
     dmSQL.Query(' SELECT OSEBA_ID FROM OSEBPRIOR '+
                 ' WHERE OSEBA_ID ='+IntToStr(dmPrioritete.tblPrioritete.FieldByName('OSEBA_ID').AsInteger)  ,'GASTRO');

     If Not dmSQL.Prazno Then
      Begin
       ShowMessage('Ta oseba že ima zapis v prioritetah!');
       dmPrioritete.tblPrioritete.Cancel;
       dmPrioritete.tblPrioritete.Insert;
       DBEdit1.SetFocus;
       DBEdit1.SelectAll;
      End;
   End;

end;

procedure TdlgPrioritete.FormShow(Sender: TObject);
begin
  inherited;
  If dmPrioritete.tblPrioritete.State In [dsInsert] Then
   Begin
    DBLookupComboBox1.ReadOnly := False;
    DBEdit1.ReadOnly := False;
   End Else
   Begin
    DBLookupComboBox1.ReadOnly := True;
    DBEdit1.ReadOnly := True;
   End;
  RefreshFrom;

end;

procedure TdlgPrioritete.DBLookupComboBox1Exit(Sender: TObject);
begin
  inherited;
  RefreshFrom;
end;

procedure TdlgPrioritete.btnOkClick(Sender: TObject);
begin
  inherited;
  RefreshTo;
end;

end.
