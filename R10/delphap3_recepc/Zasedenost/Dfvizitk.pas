unit DfVizitk;

interface

uses Windows, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, SysUtils;

type
  TfrmVizitka = class(TForm)
    Panel1: TPanel;
    OKButton: TButton;
    IkonaPrograma: TImage;
    Bevel1: TBevel;
    lblNalaganje: TLabel;
    Label2: TLabel;
    Image1: TImage;
    lblVerzija: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Vizitka : TfrmVizitka;

implementation

{$R *.DFM}


procedure TfrmVizitka.FormShow(Sender: TObject);
var
  SearchRec: TSearchRec;
begin
  try
    if FindFirst('ZASEDENOST.EXE', faAnyFile, SearchRec)=0 then
      lblVerzija.Caption:='ver.('+DateToStr(FileDateToDateTime(SearchRec.Time))+')';
  except
    lblVerzija.Caption:='';
  end;
end;

end.

