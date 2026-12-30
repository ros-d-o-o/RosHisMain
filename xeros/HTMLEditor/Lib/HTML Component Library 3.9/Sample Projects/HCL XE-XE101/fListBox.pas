unit fListBox;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, StdCtrls, htmlcomp,
  ExtCtrls, GIFImg, ImgList;

type
  TListBoxFrame = class(TFrame)
    StartPanel: THtPanel;
    Image1: TImage;
    ImageList1: TImageList;
    ImageList2: TImageList;
    Panel1: TPanel;
    HtListBox1: THtListBox;
    HtListBox2: THtListBox;
  private
    { Private declarations }
  public
    constructor Create(AOwner: TComponent); override;
  end;

implementation

{$R *.dfm}

uses unitMain;

{ TFrame1 }

constructor TListBoxFrame.Create(AOwner: TComponent);
var i: integer; t: TDateTime;
begin
  inherited;
  HtListBox2.Items.BeginUpdate;
  t := Now - 10;
  for i := 1 to 1000 do begin
   HtListBox2.Items.Add(Format('<c:gray>%s<c:navy> Item <i>%s</i> of <c:green>1000',
     [FormatDateTime('dd.mm.yyyy hh:nn:ss', t), inttostr(random(1000))]));
   t := t + random(100) / 10000;
  end;
  HtListBox2.Items.EndUpdate;
end;

initialization

  RegisterDemoFrame(TListBoxFrame, 'Listbox', 8);

end.
