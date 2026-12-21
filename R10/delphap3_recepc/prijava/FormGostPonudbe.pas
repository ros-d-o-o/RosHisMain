unit FormGostPonudbe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, checklst, Buttons, ComCtrls, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGostPonudbe = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    BitBtn2: TButton;
    BitBtn1: TButton;
    ScrollBox1: TScrollBox;
    clbTipi: TCheckListBox;
    sqlPonudbe: TFDQuery;
    sqlPonudbePONUDBA_ID: TFloatField;
    sqlPonudbeNAZIV: TStringField;
    sqlPonudbeOPIS: TStringField;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    TekociG_id : Double;
    JeNovi : boolean;
    procedure NapolniSeznam;
  public
    { Public declarations }
    function ObdelajGostPonudbe(G_id : Double; Naziv : string; Novi : boolean) : boolean;
    procedure ZapisiGostPonudbe(Novi : boolean);
  end;

var
  frmGostPonudbe: TfrmGostPonudbe;

implementation

uses
  DataSQL, Globals, FormStylesRcp;

{$R *.DFM}

function TfrmGostPonudbe.ObdelajGostPonudbe(G_id : Double; Naziv : string; Novi : boolean) : boolean;
begin
  TekociG_id := G_id;
  JeNovi := Novi;
  frmGostPonudbe.Caption := Naziv;
  Panel1.Caption := Naziv;

  NapolniSeznam;

  ActiveControl := clbTipi;

  Result := ShowModal = mrOk;
end;

procedure TfrmGostPonudbe.ZapisiGostPonudbe(Novi : boolean);
var
  I : Integer;

  procedure PobrisiTipeGostov;
  begin
    dmsql.Exec('delete from GOST_PONUDBE '+
                'where GOST_ID = '+ FloatToStr(TekociG_id),'dbRecepc');
  end;

  procedure ZapisiTipGosta(P_id : Integer);
  begin
    dmsql.Exec('insert into GOST_PONUDBE (GOST_ID, PONUDBA_ID) '+
               'values ('+FloatToStr(TekociG_id)+','+
                          IntToStr(P_id)+')', 'dbRecepc');

  end;

begin
  I := 0;

  {if not Novi then}
    PobrisiTipeGostov;

  sqlPonudbe.First;
  while (not sqlPonudbe.EOF) do begin

    if clbTipi.Checked[I] then
      ZapisiTipGosta(sqlPonudbePONUDBA_ID.AsInteger);

    Inc(I);
    sqlPonudbe.next;
  end;
end;

procedure TfrmGostPonudbe.NapolniSeznam;

  procedure NapolniPrazniSeznam;
  var
    I : integer;
  begin
    I := 0;

    while (not sqlPonudbe.EOF) do begin

      clbTipi.Items.Add(sqlPonudbeNAZIV.AsString);

      Inc(I);
      sqlPonudbe.next;
    end;
  end;

  function JeOznacen(P_id : Integer) : boolean;
  begin
    dmsql.query('select PONUDBA_ID '+
                'from GOST_PONUDBE '+
                'where GOST_ID = '+ FloatToStr(TekociG_id) +
                 ' and PONUDBA_ID = '+ IntToStr(P_id),'dbRecepc');

    Result := not dmSQL.Prazno;
  end;

  procedure NapolniInOznaciSeznam;
  var
    I : integer;
  begin
    I := 0;

    while (not sqlPonudbe.EOF) do begin

      clbTipi.Items.Add(sqlPonudbeNAZIV.AsString);

      if JeOznacen(sqlPonudbePONUDBA_ID.AsInteger) then
        clbTipi.Checked[I] := true;

      Inc(I);
      sqlPonudbe.next;
    end;
  end;

begin
  clbTipi.Clear;

  sqlPonudbe.Close;
  sqlPonudbe.Open;


  if JeNovi then
    NapolniPrazniSeznam
  else
    NapolniInOznaciSeznam;

  clbTipi.Height := 20 * clbTipi.Items.Count;
  frmGostPonudbe.Height := Panel1.Height + Panel2.Height + StatusBar1.Height + clbTipi.Height + 50;
end;

procedure TfrmGostPonudbe.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmGostPonudbe.BitBtn1Click(Sender: TObject);
begin
  ZapisiGostPonudbe(true);
end;

end.
