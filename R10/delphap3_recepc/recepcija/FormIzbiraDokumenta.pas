unit FormIzbiraDokumenta;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, dxSkinsCore, dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmIzbiraDokumenta = class(TForm)
    lbDokumenti: TListBox;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    pnlVerzija: TPanel;
    cbVerzija: TcxComboBox;
    Label1: TLabel;
    procedure lbDokumentiDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function Izbira(Rez_id : integer; const Predpona,Pripona,Pot:string;var Izbrano,Verzija:string):Boolean;
  end;

var
  frmIzbiraDokumenta: TfrmIzbiraDokumenta;

function IzbiraDokumenta(Rez_id : integer; const Predpona,Pripona,Pot : string;var Izbrano, Verzija : string):Boolean;

implementation

uses AppGlob, DataSQL, Global_params;

{$R *.DFM}

function IzbiraDokumenta(Rez_id : integer; const Predpona,Pripona,Pot : string;var Izbrano, Verzija : string):Boolean;
begin
  Result := False;
  Verzija := '*';
  try
    frmIzbiraDokumenta := TfrmIzbiraDokumenta.Create(nil);
    Result := frmIzbiraDokumenta.Izbira(Rez_id, Predpona,Pripona,Pot, Izbrano,Verzija);
  finally
    frmIzbiraDokumenta.Free;
    frmIzbiraDokumenta := nil;
  end;
end;

function VrniDir(const Predpona,Pripona,Pot:string):TStringList;
var
  SearchRec : TSearchRec;
  Found     : Integer;
  Ime       : string;
  IL,L      : Integer;
  Ustreza   : Boolean;
begin
  Result := TStringList.Create;
  Found := FindFirst(Pot, faAnyFile, SearchRec);
  while Found = 0 do
  begin
    Ustreza := True;
    Ime := UpperCase(SearchRec.FindData.cFileName);
    IL  := Length(Ime);
    L := Length(Predpona);
    if (L>0) and (L<IL) then
      begin
        Ustreza := System.Copy(Ime,1,L)=Predpona;
        if Ustreza then
          Ime := System.Copy(Ime,L+1,999);
      end;
    IL  := Length(Ime);
    L := Length(Pripona);
    if Ustreza and (L>0) and (L<IL) then
      begin
        Ustreza := System.Copy(Ime,IL-L+1,L)=Pripona;
        if Ustreza then
          Ime := System.Copy(Ime,1,IL-L);
      end;
    if Ustreza then
      Result.Add(ExtractFileName(Ime));
    Found := FindNext(SearchRec);
  end;
  FindClose(SearchRec);
end;

function TfrmIzbiraDokumenta.Izbira(Rez_id : integer; const Predpona,Pripona,Pot:string;var Izbrano,Verzija:string):Boolean;
var
  Seznam : TStringList;

  procedure PodajNaborVerzij;

  begin
    cbVerzija.Properties.Items.Clear;
    cbVerzija.Properties.Items.Add('*');

    dmSQL.Query('select distinct VERZIJA from REZERV_DOLOCILA '+
                ' where REZERVACIJA_ID = '+IntToStr(Rez_id) +
                  ' and coalesce(VERZIJA,''*'') <> ''*'''+
                  ' order by 1', 'dbRecepc');
    if not dmSQL.Prazno then begin
      while not dmSQL.SQL.EOF do begin
        cbVerzija.Properties.Items.Add(dmSQL.SQL.FieldByName('VERZIJA').AsString);
        dmSQL.SQL.Next;
      end;
    end;

    cbVerzija.ItemIndex := 0;
  end;


begin
  Result := False;
  Seznam := VrniDir(Predpona,Pripona,Pot);

  pnlVerzija.Visible := VerzijaDok_prm and (Rez_id <> 0);
  if pnlVerzija.Visible then
    PodajNaborVerzij;

  try
    if Seznam.Count=0 then
      SplosnaNapaka('Ni nobenega primernega dokumenta !')
    else
      begin
        lbDokumenti.Items.Assign(Seznam);
        lbDokumenti.ItemIndex := 0;
        Result := ShowModal=mrOk;
        if Result then
          begin
            if lbDokumenti.ItemIndex<0 then
              Result := False
            else
              with lbDokumenti do
                Izbrano := Predpona+Items[ItemIndex]+Pripona;

            if cbVerzija.ItemIndex<0 then
              Result := false
            else
              Verzija := cbVerzija.Text;
          end;
      end;
  finally
    Seznam.Free;
  end;
end;

procedure TfrmIzbiraDokumenta.lbDokumentiDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

end.
