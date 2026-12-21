unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, KasaTiskalnik, Spin;

type
  TForm1 = class(TForm)
    Button1: TButton;
    ComboBox1: TComboBox;
    Edit1: TEdit;
    Label1: TLabel;
    SpinEdit1: TSpinEdit;
    Label15: TLabel;
    Label2: TLabel;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Edit2: TEdit;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    Button10: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Tiskalnik : TTiskalnik;
  end;

var
  Form1: TForm1;

implementation

uses  Printers, KasaVariable;

{$R *.DFM}
{
Tukaj so uniti potrebni za delovanje "KASA" tiskalnika,
zraven je pa še demonstracijski program:


Redosled operacij : Izbira tiskalnika, Izbira kodne tabele, izbira escape kod,
                    INICIALIZACIJA

Za tiskanje pa: Zaèetek dokumenta, Tiskanje, Konec dokumenta !
}

procedure TForm1.Button1Click(Sender: TObject);
begin
  EscR := Edit1.Text;
  Tiskalnik_Za_RAcune :=   ComboBox1.Text;
  CPTiskalnik_Za_RAcune := SpinEdit1.Value;
//Najbrž iz INI fajla?!

  Tiskalnik := TTiskalnik.Create;

  Tiskalnik.Inicializacija(  Beseda_v_Stevila(Beseda(EscR,1)),
                             Beseda_v_Stevila(Beseda(EscR,2)),
                             Beseda_v_Stevila(Beseda(EscR,3)),
                             Beseda_v_Stevila(Beseda(EscR,4)),
                             Beseda_v_Stevila(Beseda(EscR,5)),
                             Beseda_v_Stevila(Beseda(EscR,6)),
                             Beseda_v_Stevila(Beseda(EscR,7)),
                             Beseda_v_Stevila(Beseda(EscR,8)),
                             Tiskalnik_Za_RAcune,CPTiskalnik_Za_RAcune);

  Button1.enabled := False;
  Button2.Enabled := True;

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
 ComboBox1.Items := Printer.Printers;
//Epson
 Edit1.Text := '27-64-27-51 '+ 
               '27-71 '+
               '27-72 '+
               '27-52 '+
               '27-53 '+
               '27-14 '+
               '20 '+
               '0 ';

end;

procedure TForm1.Button2Click(Sender: TObject);
begin
 Tiskalnik.SprostiTiskalnik;
 Tiskalnik.Free ;
 Tiskalnik := Nil;

 Button1.Enabled := True;
 Button2.Enabled := False;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Tiskalnik.ZacetekDokumenta('Test');
  
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
 Tiskalnik.Tisk_P(Edit2.text);
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
 Tiskalnik.Tisk_B(Edit2.text);

end;

procedure TForm1.Button6Click(Sender: TObject);
begin
 Tiskalnik.Tisk_I(Edit2.text);

end;

procedure TForm1.Button7Click(Sender: TObject);
begin
 Tiskalnik.Tisk_W(Edit2.text);

end;

procedure TForm1.Button8Click(Sender: TObject);
begin
 Tiskalnik.KonecDokumenta;
end;

procedure TForm1.Button9Click(Sender: TObject);
begin
 Tiskalnik.FF;
end;

procedure TForm1.Button10Click(Sender: TObject);
begin
 Tiskalnik.LF;

end;

end.
