unit DialogTecajiSql;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DialogPrazen, StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, Db;

type
  TdlgTecajiSql = class(TdlgPrazen)
    Label1: TLabel;
    DBValuta: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    edValuta: TEdit;
    procedure FormShow(Sender: TObject);
    procedure DBValutaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure DBValutaExit(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure DBEdit4Enter(Sender: TObject);
    procedure DBEdit5Enter(Sender: TObject);
    procedure DBEdit6Enter(Sender: TObject);
    procedure DBEdit7Enter(Sender: TObject);
  private
    { Private declarations }
    TTecaj:Double;
  public
    { Public declarations }
  end;

var
  dlgTecajiSql: TdlgTecajiSql;

implementation

uses
  DataTecajiSQL, DataSQL;

{$R *.DFM}

procedure TdlgTecajiSql.FormShow(Sender: TObject);
begin
  inherited;
  ActiveControl:=dbValuta;
  if not dmTecajisql.sqlValuta.active then dmTecajisql.Data(dmTecajisql.sqlValuta,6);
  if dmTecajisql.sqlTecaji.State <> dsInsert then Begin
    if not dmTecajisql.sqlValuta.active then dmTecajisql.Data(dmTecajisql.sqlValuta,6);
    edValuta.Text:=dmTecajisql.sqlValuta.Lookup('VALUTA_ID',dmTecajisql.sqlTecajiVALUTA_ID.AsInteger,'NAZIV');
  end;  
end;

procedure TdlgTecajiSql.DBValutaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key=VK_F2 then Begin
     key:=0;
     if not dmTecajisql.sqlValuta.active then dmTecajisql.Data(dmTecajisql.sqlValuta,6);
       if dmTecajisql.IsciValuto.Execute then Begin
        dmTecajisql.sqlTecajiValuta_id.AsInteger:=dmTecajisql.sqlValuta.FieldByName('VALUTA_ID').AsInteger;
        dmTecajisql.sqlTecajiEM.Value:=dmTecajisql.sqlValuta.FieldByName('EM').Value;
        edValuta.text:=dmTecajisql.sqlValuta.FieldByName('NAZIV').AsString;
      end;
  end;
end;

procedure TdlgTecajiSql.btnOkClick(Sender: TObject);
begin
  inherited;
  try
     dmTecajiSql.Data(dmTecajiSql.sqlTecaji,4);
  except
    ShowMessage('Teèaj za valuto že obstaja !');
  end;
end;

procedure TdlgTecajiSql.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTecajiSql.Data(dmTecajiSql.sqlTecaji,5);
end;

procedure TdlgTecajiSql.DBValutaExit(Sender: TObject);
VAR ST:Integer;
begin
  inherited;
  if dmTecajiSQL.sqlTecaji.State = dsInsert then Begin
     st:=dmSQL.LookUp('SELECT VALUTA_ID FROM TECAJ WHERE TECAJNICA_ID='+IntToStr(dmTecajisql.sqlTecajiTECAJNICA_ID.AsInteger)+
     ' AND VALUTA_ID='+IntToStr(dmTecajisql.sqlTecajiVALUTA_ID.AsInteger),'DBRECEPC');
     if st=dmTecajisql.sqlTecajiVALUTA_ID.AsInteger then Begin
        ShowMessage('Valuta '+IntToStr(dmTecajisql.sqlTecajiVALUTA_ID.AsInteger)+' že obstaja !');
        ActiveControl:=dbValuta;
        exit;
     end;
  END;   
  edValuta.Text:=dmTecajisql.sqlValuta.Lookup('VALUTA_ID',dmTecajisql.sqlTecajiVALUTA_ID.AsInteger,'NAZIV');
  dmTecajiSQL.sqlTecajiEM.AsInteger:=StrToInt(dmTecajisql.sqlValuta.Lookup('VALUTA_ID',dmTecajisql.sqlTecajiVALUTA_ID.AsInteger,'EM'));
end;

procedure TdlgTecajiSql.DBEdit3Exit(Sender: TObject);
begin
  inherited;
  TTecaj:=dmTecajiSQL.sqlTecajiNAK_TEC_EFE.Value;
end;

procedure TdlgTecajiSql.DBEdit4Enter(Sender: TObject);
begin
  inherited;
  if dmTecajiSQL.sqlTecajiNAK_TEC_CEK.Value = 0 then
     dmTecajiSQL.sqlTecajiNAK_TEC_CEK.Value:=TTecaj;
end;

procedure TdlgTecajiSql.DBEdit5Enter(Sender: TObject);
begin
  inherited;
  if dmTecajiSQL.sqlTecajiSRE_TEC.Value = 0 then
     dmTecajiSQL.sqlTecajiSRE_TEC.Value:=TTecaj;

end;

procedure TdlgTecajiSql.DBEdit6Enter(Sender: TObject);
begin
  inherited;
  if dmTecajiSQL.sqlTecajiPRO_TEC_EFE.Value = 0 then
     dmTecajiSQL.sqlTecajiPRO_TEC_EFE.Value:=TTecaj;

end;

procedure TdlgTecajiSql.DBEdit7Enter(Sender: TObject);
begin
  inherited;
  if dmTecajiSQL.sqlTecajiPRO_TEC_CEK.Value = 0 then
     dmTecajiSQL.sqlTecajiPRO_TEC_CEK.Value:=TTecaj;

end;

end.
