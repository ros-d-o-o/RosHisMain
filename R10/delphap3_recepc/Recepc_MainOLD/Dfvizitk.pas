unit DfVizitk;

interface

uses Windows,Variants, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  TfrmVizitka = class(TForm)
    Panel1: TPanel;
    OKButton: TButton;
    IkonaPrograma: TImage;
    Bevel1: TBevel;
    lblNalaganje: TLabel;
    Label2: TLabel;
    Image1: TImage;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Vizitka : TfrmVizitka;

implementation

{$R *.DFM}

end.

