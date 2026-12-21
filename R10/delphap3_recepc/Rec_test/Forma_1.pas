unit Forma_1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  wwidlg, Db, Wwtable, StdCtrls, Wwdatsrc, Grids, Wwdbigrd, Wwdbgrid;

type
  TForm1 = class(TForm)
    tblGosti: TwwTable;
    wwLookupDialog1: TwwLookupDialog;
    tblPartner: TwwTable;
    wwLookupDialog2: TwwLookupDialog;
    wwDBGrid1: TwwDBGrid;
    wwDataSource1: TwwDataSource;
    Button1: TButton;
    Button2: TButton;
    procedure FormShow(Sender: TObject);
    procedure wwLookupDialog1UserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.FormShow(Sender: TObject);
begin
  wwLookupDialog1.Execute;
end;

procedure TForm1.wwLookupDialog1UserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
begin
  wwLookupDialog1.LookupTable := tblPartner;
  wwLookupDialog1.SearchTable := tblPartner;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  wwDataSource1.DataSet := tblPartner;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  wwDataSource1.DataSet := tblGosti;
end;

end.
