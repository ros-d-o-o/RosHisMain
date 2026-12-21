unit DialogPrioritete_Sifrant;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  Grids, DBGrids, DBClient, Provider, BdeProv, ExtCtrls, wwclient, Wwdatsrc, 
  Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TPrioritete = class(TForm)
    sqlPozicija: TFDQuery;
    ProviderPozicija: TProvider;
    wwDBGrid1: TwwDBGrid;
    DSPOzicija: TwwDataSource;
    CDSPozicija: TwwClientDataSet;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
    Function Iz_Grida(Projekt:Integer;St:String):String;
  end;

var
  Prioritete: TPrioritete;

implementation

uses
  FormPrioritete_Sifrant;

{$R *.DFM}


 Function TPrioritete.Iz_Grida(Projekt:Integer;St:String):String;
  Begin
   Try
    CDSPozicija.Close;
   Except
   End;

   Try
    sqlPozicija.Close;
   Except
   End;
    sqlPozicija.ParamByName('Projekt_ID').AsInteger := Projekt;

   CDSPozicija.Open;

   CDSPozicija.First;
   While Not CDSPozicija.EOF Do
    Begin
     CDSPozicija.Edit;
     If UpperCase(St[CDSPozicija.FieldByName('POZICIJA_ID').AsInteger])='X'
        Then CDSPozicija.FieldByName('STATUS').AsInteger := 1
        Else CDSPozicija.FieldByName('STATUS').AsInteger := 0;
     CDSPozicija.Post;
     CDSPozicija.Next;
    End;

   CDSPozicija.First;

   ShowModal;
   If ModalREsult = MROk Then
    Begin
     CDSPozicija.First;
     While Not CDSPozicija.EOF Do
      Begin
       If CDSPozicija.FieldByName('STATUS').AsInteger = 1
       Then St[CDSPozicija.FieldByName('POZICIJA_ID').AsInteger] :='X'
       Else St[CDSPozicija.FieldByName('POZICIJA_ID').AsInteger]:='o';
       CDSPozicija.Next;
       Result := St;
      End;
    End Else Result := St;
  End;


end.
