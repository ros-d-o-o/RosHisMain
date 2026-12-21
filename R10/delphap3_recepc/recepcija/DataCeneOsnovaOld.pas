unit DataCeneOsnova;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TTransformProc = procedure(var Cena:Double) of object;

  TdmCeneOsnova = class(TDataModule)
    tblCene: TFDTable;
  private
    { Private declarations }
    FImeKljuca : string;
  published
    procedure NoTransform(var Cena:Double);
  public
    { Public declarations }
    procedure PobrisiVseCene(Povezava:Integer);
    procedure PobrisiCeneEneValute(Povezava,Valuta:Integer);

    { delo s cenami v isti tabeli }
    procedure KopirajTekocoCeno(NPovezava,NValuta:Integer;Transform:TTransformProc);
    procedure KopirajVseCene(Povezava,NPovezava:Integer;Transform:TTransformProc);
    procedure KopirajCeneEneValute(Povezava,Valuta,NPovezava,NValuta:Integer;Transform:TTransformProc);

    { delo s cenami v razlicnih tabelah }
    procedure KopirajTekocoCenoTabela(Tabela:TFDTable;NPovezava,NValuta:Integer;Transform:TTransformProc);
    procedure KopirajVseCeneTabela(Tabela:TFDTable;Povezava,NPovezava:Integer;Transform:TTransformProc);
    procedure KopirajCeneEneValuteTabela(Tabela:TFDTable;Povezava,Valuta,NPovezava,NValuta:Integer;Transform:TTransformProc);
  end;

var
  dmCeneOsnova: TdmCeneOsnova;

implementation

{$R *.DFM}

procedure TdmCeneOsnova.PobrisiVseCene(Povezava:Integer);
begin
  tblCene.SetRange([Povezava],[Povezava]);
  tblCene.First;
  while not tblCene.EOF do
    tblCene.Delete;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.PobrisiCeneEneValute(Povezava,Valuta:Integer);
begin
  tblCene.SetRange([Povezava,Valuta],[Povezava,Valuta]);
  tblCene.First;
  while not tblCene.EOF do
    tblCene.Delete;
  tblCene.CancelRange;
end;

procedure TdmCeneOsnova.KopirajTekocoCeno(NPovezava,NValuta:Integer;
                                          Transform:TTransformProc);
begin
  KopirajTekocoCenoTabela(tblCene,NPovezava,NValuta,Transform:TTransformProc);
end;

procedure TdmCeneOsnova.KopirajVseCene(Povezava,NPovezava:Integer;
                                       Transform:TTransformProc);
begin
  KopirajVseCeneTabela(tblCene,Povezava,NPovezava,Transform);
end;

procedure TdmCeneOsnova.KopirajCeneEneValute(Povezava,Valuta,
                                             NPovezava,NValuta:Integer;
                                             Transform:TTransformProc);
begin
  KopirajCeneEneValuteTabela(tblCene,Povezava,Valuta,NPovezava,NValuta,Transform);
end;

{ delo s cenami v razlicnih tabelah }

procedure TdmCeneOsnova.KopirajTekocoCenoTabela(Tabela:TFDTable;
                                                NPovezava,NValuta:Integer;
                                                Transform:TTransformProc);
var
  CurRec : array[0..100] of Char;
  Cena : Double;
begin
  Tabela.GetCurrentRecord(CurRec);
  Cena := Tabela['CENA'];
  Transform(Cena);
  tblCene.Append;
  Move(CurRec,tblCene.ActiveBuffer[0],tblCene.RecordSize);
  tblCene[FImeKljuca]  := NPovezava;
  tblCene['VALUTA_ID'] := NValuta;
  tblCene['CENA']      := Cena;
  tblCene.Post;
end;

procedure TdmCeneOsnova.KopirajVseCeneTabela(Tabela:TFDTable;
                                             Povezava,NPovezava:Integer;
                                             Transform:TTransformProc);
var
  Bookmark : TBookmarkStr;
begin
  Tabela.SetRange([Povezava],[Povezava]);
  Tabela.First;
  while not Tabela.EOF do
    begin
      Bookmark := Tabela.Bookmark;
      KopirajTekocoCenoTabela(Tabela,NPovezava,Tabela['VALUTA_ID'],Transform);
      Tabela.Bookmark := Bookmark;
      Tabela.Next;
    end;
end;

procedure TdmCeneOsnova.KopirajCeneEneValuteTabela(Tabela:TFDTable;
                                                   Povezava,Valuta,
                                                   NPovezava,NValuta:Integer;
                                                   Transform:TTransformProc);
var
  Bookmark : TBookmarkStr;
begin
  Tabela.SetRange([Povezava,Valuta],[Povezava,Valuta]);
  Tabela.First;
  while not Tabela.EOF do
    begin
      Bookmark := Tabela.Bookmark;
      KopirajTekocoCenoTabela(Tabela,NPovezava,NValuta,Transform);
      Tabela.Bookmark := Bookmark;
      Tabela.Next;
    end;
end;

procedure TdmCeneOsnova.NoTransform(var Cena:Double);
begin
  { nic }
end;

end.
