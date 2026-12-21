unit FormPrioritete_Sifrant;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  ExtCtrls, Grids, DBGrids, StdCtrls, Buttons, Spin, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmPrioritete_Sifrant = class(TForm)
    PnlIzbira: TPanel;
    PnlOK: TPanel;
    PnlSredina: TPanel;
    sqlPrioritete_Osebja: TFDQuery;
    sqlPrioritete_OsebjaPROJEKT_ID: TFloatField;
    sqlPrioritete_OsebjaOSEBA_ID: TFloatField;
    sqlPrioritete_OsebjaPRIVILEGIJ_STRING: TMemoField;
    sqlPrioritete_OsebjaSTR_MESTO_ID: TFloatField;
    sqlPrioritete_OsebjaSTATUS: TFloatField;
    DSPrioritete_OSebja: TDataSource;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    SpinEdit1: TSpinEdit;
    Label1: TLabel;
    sqlOsebje: TFDQuery;
    sqlOsebjeOSEBA_ID: TFloatField;
    sqlOsebjeNAZIV: TStringField;
    sqlPrioritete_Osebjanaziv: TStringField;
    procedure sqlPrioritete_OsebjaNewRecord(DataSet: TDataSet);
    procedure SpinEdit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure sqlPrioritete_OsebjaAfterPost(DataSet: TDataSet);
    procedure sqlPrioritete_OsebjaBeforePost(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure sqlPrioritete_OsebjaBeforeOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    FProjekt_ID : Integer;
    FOseba_ID   : Integer;
  end;

var
  FrmPrioritete_Sifrant: TFrmPrioritete_Sifrant;

implementation

uses
  DialogPrioritete_Sifrant, FormSQL, DataSQL, BazeROS, StrFunc, AppGlob;

{$R *.DFM}
Function ListaOsebje(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Oseba','Oseba;Naziv','DBRECEPC',
           ['Naziv=SELECT OSEBA_ID Oseba, NAZIV Naziv FROM OSEBJE;ORDER BY NAZIV;WHERE NAZIV LIKE ''$%'' ORDER BY NAZIV',
            'Tekst=SELECT OSEBA_ID Oseba, NAZIV Naziv FROM OSEBJE;ORDER BY NAZIV;WHERE NAZIV LIKE ''%$%'' ORDER BY NAZIV',
            'Oseba=SELECT OSEBA_ID Oseba, NAZIV Naziv FROM OSEBJE;ORDER BY OSEBA_ID;WHERE OSEBA_ID>=$ ORDER BY OSEBA_ID'],
            Rezultat) then begin
    sifra:=Rezultat[0];
    naziv:=Rezultat[1];
    Result:=True;
  end else begin
    sifra:=0;
    naziv:='';
    Result:=False;
  end;
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaNewRecord(
  DataSet: TDataSet);
 Var  Sifra : Integer;
      Naziv : String;
begin
 DataSet.FieldByName('PROJEKT_ID').AsInteger := FProjekt_ID;
 If ListaOsebje(Sifra,Naziv)
    Then
     Begin
      dmSQL.Query('SELECT * FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(Sifra),'DBRECEPC');
      If dmSQL.SQL.EOF AND dmSQL.SQL.BOF
         Then DataSet.FieldByName('OSEBA_ID').AsInteger := Sifra
         Else DataSet.Cancel;

     End Else DataSet.Cancel;
end;

procedure TFrmPrioritete_Sifrant.SpinEdit1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
 If KEy=VK_Return Then
  Begin
    Key := 0;
    FProjekt_ID := SpinEdit1.Value;
    Try
     sqlPrioritete_Osebja.Close;
    Except
    End;
    sqlPrioritete_Osebja.ParamByName('Projekt_ID').AsInteger := FProjekt_ID;
    sqlPrioritete_Osebja.Open;
    DBGrid1.SetFocus;
  End;
end;

procedure TFrmPrioritete_Sifrant.DBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
  Var St : STring;
begin
  If Key =VK_REturn Then
   Begin
     Key := 0;
    If sqlPrioritete_Osebja.EOF And sqlPrioritete_Osebja.BOF
       Then Key := vk_Insert
       Else
       Begin
        Try
         sqlPrioritete_Osebja.Edit;
         sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := Prioritete.Iz_Grida(FProjekt_ID,sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString);
         sqlPrioritete_Osebja.Post;
        Except
        End;
       End;
   End;

 If Key= VK_Insert Then
  Begin
   Key := 0;
   Try
    sqlPrioritete_Osebja.Insert;
    sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := LeftPadChr('',500,'o');
    sqlPrioritete_Osebja.Post;
   Except
   End;
  End;

 If Key= VK_Delete Then
  Begin
   Key := 0;
   Try
    sqlPrioritete_Osebja.Delete;
   Except
   End;
  End;

 If Key= VK_Home Then
  Begin
   Key := 0;
   Try
    St := sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString;
    sqlPrioritete_Osebja.Insert;
    sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := St;
    sqlPrioritete_Osebja.Post;
   Except
   End;
  End;



end;

procedure TFrmPrioritete_Sifrant.FormShow(Sender: TObject);
Var Key : Word;
begin
 Key := vk_Return;
 SpinEdit1.Value := FProjekt_ID;
 SpinEdit1KeyDown(Sender,Key,[]);
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaAfterPost(
  DataSet: TDataSet);
 Var Oseba_ID : Integer;
begin
 Oseba_ID := DataSet.FieldByName('OSEBA_ID').AsInteger;
 DataSet.Close;
 DataSet.Open;
 DataSet.Locate('OSEBA_ID',Oseba_ID,[]);
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaBeforePost(
  DataSet: TDataSet);
begin
// dmSQL.Query('SELECT * FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(DataSet.FieldByName('PROJEKT_ID').AsInteger)+' AND OSEBA_ID='+IntToStr(DataSet.FieldByName('OSEBA_ID').AsInteger),'DBRECEPC');
// If Not(DmSQL.SQL.EOF AND DmSQL.SQL.BOF) Then
//  DataSet.
end;

procedure TFrmPrioritete_Sifrant.DBGrid1DblClick(Sender: TObject);
Var Key : Word;
begin
 Key := VK_Return;
 DBGrid1KeyDown(Sender,Key,[]);
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaBeforeOpen(
  DataSet: TDataSet);
begin
 Try
  SqlOsebje.Open;
 Except
 End; 
end;

end.
