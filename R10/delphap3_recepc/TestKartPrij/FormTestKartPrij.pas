unit FormTestKartPrij;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask;

type
  TfrmTestKartPrij = class(TForm)
    btnIzbiraPrij_S: TButton;
    btnIzbiraPrij_G: TButton;
    btnVpisi: TButton;
    btnVpisKartPrij: TButton;
    brnIntPlac: TButton;
    edZnesek: TMaskEdit;
    btnUpdate: TButton;
    btnSaldo: TButton;
    stKart: TMaskEdit;
    Label1: TLabel;
    Label2: TLabel;
    btnInsertWrite: TButton;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure btnIzbiraPrij_SClick(Sender: TObject);
    procedure btnIzbiraPrij_GClick(Sender: TObject);
    procedure btnVpisiClick(Sender: TObject);
    procedure btnVpisKartPrijClick(Sender: TObject);
    procedure brnIntPlacClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnSaldoClick(Sender: TObject);
    procedure btnInsertWriteClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTestKartPrij: TfrmTestKartPrij;

implementation

uses FormKartPrij, DataKartPrij, VingCard;

{$R *.DFM}

procedure TfrmTestKartPrij.btnIzbiraPrij_SClick(Sender: TObject);
var
  Prijava_id,Obrat_id : LongInt;
begin
  IzbiraPrijavePrekoSobe(Prijava_id,Obrat_id);
end;

procedure TfrmTestKartPrij.btnIzbiraPrij_GClick(Sender: TObject);
var
  Prijava_id,Obrat_id : LongInt;
begin
  IzbiraPrijavePrekoGosta(Prijava_id,Obrat_id);
end;

procedure TfrmTestKartPrij.btnVpisiClick(Sender: TObject);
begin
  VpisStoritveGostuOK(13266,1,7,100,11111,1,1);
end;

procedure TfrmTestKartPrij.btnVpisKartPrijClick(Sender: TObject);
begin
                     {Obrat,Prijava,Placnik,Soba,CenikAi : LongInt;
                      ImeGosta,ImeStor : string;
                      DatumOd,DatumDo : TDateTime;}
  VpisGostaKartPrijOK(1,1,1,111,1,
                      'Novi gost','Storitev',
                      Date,Date+1);
end;


procedure TfrmTestKartPrij.Button3Click(Sender: TObject);
begin
                         {Obrat,Prijava,Placnik,Soba_old,Soba_new,CenikAi : LongInt;
                          ImeGosta,ImeStor : string;
                          DatumOd,DatumDo : TDateTime;}
  SpremeniGostaKartPrijOK(1,1,1,112,111,1,
                          'Novi gost','Storitev',
                          Date,Date+1);
end;



procedure TfrmTestKartPrij.brnIntPlacClick(Sender: TObject);
begin
   dmKartPrij.InsertKartica('I',StrToFloat(edZnesek.text),0);
end;

procedure TfrmTestKartPrij.btnUpdateClick(Sender: TObject);
begin
  dmKartPrij.UpdateSaldoKartica(stKart.Text,2500,StrToFloat(edZnesek.text));
end;

procedure TfrmTestKartPrij.btnSaldoClick(Sender: TObject);
begin
  edZnesek.text:=FloatToStr(dmKartPrij.CheckKartica(stKart.Text));
end;

procedure TfrmTestKartPrij.btnInsertWriteClick(Sender: TObject);
begin
   dmKartPrij.InsertKartica('I',StrToFloat(edZnesek.text),1);
end;

procedure TfrmTestKartPrij.Button1Click(Sender: TObject);
begin
    ObdelajGostaPMS_VCS(6,false,  0,0,0,'',0,0,0);
end;

procedure TfrmTestKartPrij.Button2Click(Sender: TObject);
begin
  ObdelajGostaPMS_VCS(2,false, 111,0,1,'Priimek Ime',
                       Date,Date+1,100);

end;

end.
