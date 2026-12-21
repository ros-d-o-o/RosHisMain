unit FormIzbiraSpremebeCene;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Buttons, ExtCtrls, ComCtrls;

type
  TfrmIzbiraSpremembeCene = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    edStaraCena: TMaskEdit;
    edNovaCena: TMaskEdit;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    function IzbiraSpremebeCene(StaraCena:Double;Valuta:Integer;var Faktor:Double):Boolean;
  end;

var
  frmIzbiraSpremembeCene: TfrmIzbiraSpremembeCene;

implementation

uses AppGlob;

{$R *.DFM}

function TfrmIzbiraSpremembeCene.IzbiraSpremebeCene(StaraCena:Double;Valuta:Integer;var Faktor:Double):Boolean;
var
  NovaCena : Double;
begin
  edStaraCena.Text := FormatFloat('#######0.00',StaraCena);
  edNovaCena.Text := FormatFloat('#######0.00',StaraCena);
  ActiveControl := edNovaCena;
  edNovaCena.SelectAll;
  Result := ShowModal=mrOk;
  if Result then
    begin
      NovaCena := StrToFloat(Trim(edNovaCena.Text));
      Faktor := NovaCena/StaraCena;
    end;
end;

procedure TfrmIzbiraSpremembeCene.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  Vrednost : Double;
begin
  if ModalResult=mrOk then
    begin
      try
        Vrednost := StrToFloat(Trim(edNovaCena.Text));
      except
        SplosnaNapaka('Napaèen znesek !');
        ActiveControl := edNovaCena;
        edNovaCena.SelectAll;
        CanClose := False;
      end;
    end;
end;

end.
