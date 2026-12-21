unit FormPrijavaTipi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, checklst, Buttons, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrijavaTipi = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    ScrollBox1: TScrollBox;
    clbTipi: TCheckListBox;
    sqlTG_TG: TFDQuery;
    sqlTG_TGPTIP_GOST_ID: TFloatField;
    sqlTG_TGNAZIV: TStringField;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    TekociTip : Integer;
    JeNovi : boolean;
    procedure NapolniSeznam;
  public
    { Public declarations }
    function ObdelajTipeGostov(Tip : Integer; Naziv : string; Novi : boolean) : boolean;
    procedure ZapisiPrijaviTipeGostov(Novi : boolean);
  end;

var
  frmPrijavaTipi: TfrmPrijavaTipi;

implementation

uses
  DataSQL, Globals;

{$R *.DFM}

function TfrmPrijavaTipi.ObdelajTipeGostov(Tip : Integer; Naziv : string; Novi : boolean) : boolean;
begin
  TekociTip := Tip;
  JeNovi := Novi;
  Panel1.Caption := Naziv;

  NapolniSeznam;

  ActiveControl := clbTipi;

  Result := ShowModal = mrOk;
end;

procedure TfrmPrijavaTipi.ZapisiPrijaviTipeGostov(Novi : boolean);
var
  I : Integer;

  procedure PobrisiTipeGostov;
  begin
    dmsql.Exec('delete from PRIJAVA_TIPGOST '+
                'where PRIJAVA_ID = '+ IntToStr(TekocaPrijava),'dbRecepc');
  end;

  procedure ZapisiTipGosta(Tip : Integer);
  begin
    dmsql.Exec('insert into PRIJAVA_TIPGOST (PRIJAVA_ID, TIP_GOST_ID) '+
               'values ('+IntToStr(TekocaPrijava)+','+
                          IntToStr(Tip)+')', 'dbRecepc');

  end;
begin
  I := 0;

  {if not Novi then}
    PobrisiTipeGostov;

  sqlTG_TG.First;
  while (not sqlTG_TG.EOF) do begin

    if clbTipi.Checked[I] then
      ZapisiTipGosta(sqlTG_TGPTIP_GOST_ID.AsInteger);

    Inc(I);
    sqlTG_TG.next;
  end;
end;

procedure TfrmPrijavaTipi.NapolniSeznam;

  procedure NapolniPrazniSeznam;
  var
    I : integer;
  begin
    I := 0;

    while (not sqlTG_TG.EOF) do begin

      clbTipi.Items.Add(sqlTG_TGNAZIV.AsString);

      if sqlTG_TGPTIP_GOST_ID.AsInteger = TekociTip then
        clbTipi.Checked[I] := true;

      Inc(I);
      sqlTG_TG.next;
    end;
  end;

  function JeTipOznacen(Tip : Integer) : boolean;
  begin
    dmsql.query('select TIP_GOST_ID '+
                'from PRIJAVA_TIPGOST '+
                'where PRIJAVA_ID = '+ IntToStr(TekocaPrijava) +
                 ' and TIP_GOST_ID = '+ IntToStr(Tip),'dbRecepc');

    Result := not dmSQL.Prazno;
  end;

  procedure NapolniInOznaciSeznam;
  var
    I : integer;
  begin
    I := 0;

    while (not sqlTG_TG.EOF) do begin

      clbTipi.Items.Add(sqlTG_TGNAZIV.AsString);

      if JeTipOznacen(sqlTG_TGPTIP_GOST_ID.AsInteger) then
        clbTipi.Checked[I] := true;

      Inc(I);
      sqlTG_TG.next;
    end;
  end;

begin
  clbTipi.Clear;

  sqlTG_TG.Close;
  sqlTG_TG.paramByName('Tip').AsInteger:=TekociTip;
  sqlTG_TG.Open;


  if JeNovi then
    NapolniPrazniSeznam
  else
    NapolniInOznaciSeznam;

  clbTipi.Height := 20 * clbTipi.Items.Count;
end;

procedure TfrmPrijavaTipi.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
