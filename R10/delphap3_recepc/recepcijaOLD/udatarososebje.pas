unit udatarososebje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wwidlg, DBCtrls, StdCtrls, Mask, Buttons, ExtCtrls, Wwlocate;

type
  Tfosebje = class(TForm)
    SpeedBar: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    ScrollBox: TScrollBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    EditOSEBA_ID: TDBEdit;
    EditNAZIV: TDBEdit;
    EditNAS_ULICA: TDBEdit;
    EditNAS_POSTA: TDBEdit;
    EditNAS_KRAJ: TDBEdit;
    EditFUNKCIJA: TDBEdit;
    EditSTR_MESTO_ID: TDBEdit;
    EditKAD_NORMATIV: TDBEdit;
    EditREG_ST_ZDRAVNIK: TDBEdit;
    EditSIS_KONTO: TDBEdit;
    EditKNJIG_SIFRA: TDBEdit;
    DBNavigator: TDBNavigator;
    wwListaosebje: TwwLookupDialog;
    wwlocateosebje: TwwLocateDialog;
    wwSearchDialog1: TwwSearchDialog;
    procedure ScrollBoxEnter(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fosebje: Tfosebje;

implementation

uses UDATAROSGLOB;

{$R *.DFM}

procedure Tfosebje.ScrollBoxEnter(Sender: TObject);
begin
   wwlistaosebje.execute;
end;

procedure Tfosebje.SpeedButton2Click(Sender: TObject);
var
pom:string;
begin
 wwlocateosebje.execute;
if wwLocateosebje.FindNext then
   MessageDlg('(True) Located next match.',
      mtInformation, [mbOk], 0)
else
   MessageDlg('(False) No more matches found.',
      mtInformation, [mbOk], 0);

               {
    pom:=datarosglob.osebjenaziv.asstring;
    wwlocateosebje.Searchfield:=pom;
    wwlocateosebje.execute; }
end;

procedure Tfosebje.SpeedButton1Click(Sender: TObject);
begin
     wwlistaosebje.execute;
end;

end.
