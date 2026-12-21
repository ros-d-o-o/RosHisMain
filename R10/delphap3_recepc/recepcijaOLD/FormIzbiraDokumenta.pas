unit FormIzbiraDokumenta;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls;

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
    procedure lbDokumentiDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function Izbira(const Predpona,Pripona,Pot:string;var Izbrano:string):Boolean;
  end;

var
  frmIzbiraDokumenta: TfrmIzbiraDokumenta;

function IzbiraDokumenta(const Predpona,Pripona,Pot:string;var Izbrano:string):Boolean;

implementation

uses AppGlob;

{$R *.DFM}

function IzbiraDokumenta(const Predpona,Pripona,Pot:string;var Izbrano:string):Boolean;
begin
  Result := False;
  try
    frmIzbiraDokumenta := TfrmIzbiraDokumenta.Create(nil);
    Result := frmIzbiraDokumenta.Izbira(Predpona,Pripona,Pot,Izbrano);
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

function TfrmIzbiraDokumenta.Izbira(const Predpona,Pripona,Pot:string;var Izbrano:string):Boolean;
var
  Seznam : TStringList;
begin
  Result := False;
  Seznam := VrniDir(Predpona,Pripona,Pot);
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
