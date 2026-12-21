unit DataAIRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DataAIOsnova, DB;

type
  TdmAIRezervacije = class(TdmAIOsnova)
    procedure dmAICreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmAIRezervacije: TdmAIRezervacije;
  UporabiDrugoTabeloZaAI : Boolean; { za AI se uporablja druga tabela }
  
implementation

uses
  AppGlob, IniFiles;

{$R *.DFM}

procedure TdmAIRezervacije.dmAICreate(Sender: TObject);
var
  IniFile : TIniFile;
begin
  tblAI.Active := False;
  { preverimo ali je potrebno preusmeriti na drugo tabelo }
  if IniFileName<>'' then
    begin
      IniFile := TIniFile.Create(IniFileName);
      try
        UporabiDrugoTabeloZaAI := IniFile.ReadBool('PARAMETRI','DrugaTabelaZaRezervacije',False);
        if UporabiDrugoTabeloZaAI then
          begin
            {tblAI.ConnectionName := tblAI.ConnectionName+'1';}
            tblAI.TableName := tblAI.TableName+'1';
          end;
      finally
        IniFile.Free;
      end;
    end;
  inherited;
end;

end.
