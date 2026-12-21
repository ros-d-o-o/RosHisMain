unit DialogVrstePlacil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DialogOsnova, StdCtrls, Buttons, ExtCtrls, ComCtrls, wwdbedit, Wwdotdot,
  Wwdbcomb, Mask, DBCtrls;

type
  TdlgVrstePlacil = class(TdlgOsnova)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    wwDBComboBox1: TwwDBComboBox;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    wwDBComboBox2: TwwDBComboBox;
    Label6: TLabel;
    DBEdit8: TDBEdit;
    Label7: TLabel;
    DBEdit9: TDBEdit;
    wwDBComboBox3: TwwDBComboBox;
    Label8: TLabel;
    DBEdit10: TDBEdit;
    wwDBComboBox5: TwwDBComboBox;
    Label9: TLabel;
    DBEdit11: TDBEdit;
    wwDBComboBox4: TwwDBComboBox;
    procedure DBEdit4KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit5KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit9KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBEdit11KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dlgVrstePlacil: TdlgVrstePlacil;

implementation

uses DataVrstePlacil;

{$R *.DFM}

procedure TdlgVrstePlacil.DBEdit4KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  If Key = VK_Up Then
   Begin
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 0 Then
    dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 1;
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 1
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 2
    Else
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 2
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 3
    Else
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 3
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 5
    Else
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 5
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 6
    Else
    If dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger = 6
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('METODA').AsInteger := 1;
    Key := 0;

   End;

end;

procedure TdlgVrstePlacil.DBEdit5KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  If Key = VK_Up Then
   Begin
    If dmVrstePlacil.tblVrstePlacil.FieldByName('VRSTA').AsInteger = 1
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('VRSTA').AsInteger := 2
    Else dmVrstePlacil.tblVrstePlacil.FieldByName('VRSTA').AsInteger := 1;
    Key := 0;
   End;

end;

procedure TdlgVrstePlacil.DBEdit9KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  If Key = VK_Up Then
   Begin
    Key := 0;
    If dmVrstePlacil.tblVrstePlacil.FieldByName('INKASO').AsInteger = 1
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('INKASO').AsInteger := 2
    Else dmVrstePlacil.tblVrstePlacil.FieldByName('INKASO').AsInteger := 1;
   End;

end;

procedure TdlgVrstePlacil.DBEdit11KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  If Key = VK_Up Then
   Begin
    If dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString = ''
     Then dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString := 'I';


    If dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString[1] = 'I'
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString := 'P'
    Else

    If dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString[1] = 'P'
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString := 'N'
    Else
    If dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString[1] = 'N'
    Then dmVrstePlacil.tblVrstePlacil.FieldByName('VZPOREDNO_KNJIZENJE_V').AsString := 'I';
        Key := 0;

   End;

end;

end.
