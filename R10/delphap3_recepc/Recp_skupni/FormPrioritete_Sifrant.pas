unit FormPrioritete_Sifrant;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, ExtCtrls, Grids, DBGrids, StdCtrls, Buttons, Spin, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmPrioritete_Sifrant = class(TForm)
    PnlIzbira: TPanel;
    PnlOK: TPanel;
    PnlSredina: TPanel;
    sqlPrioritete_Osebja: TFDQuery;
    DSPrioritete_OSebja: TDataSource;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    SpinEdit1: TSpinEdit;
    Label1: TLabel;
    sqlOsebje: TFDQuery;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Timer1: TTimer;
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
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure SpinEdit1Change(Sender: TObject);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure sqlPrioritete_OsebjaAfterDelete(DataSet: TDataSet);
  private
    { Private declarations }
    FDomaci_Projekt_ID : Integer;
  public
    { Public declarations }
    FProjekt_ID : Integer;
    FOseba_ID   : Integer;
  end;

var
  FrmPrioritete_Sifrant: TFrmPrioritete_Sifrant;
    SqlST : String;

implementation

uses
  DialogPrioritete_Sifrant, FormSQL, DataSQL, StrFunc, AppGlob, UnitPrivilegiji;

{$R *.DFM}
Function ListaOsebje(var sifra:integer;var naziv:string):boolean;
var Rezultat:Variant;
begin
  if izbira('Oseba','Oseba_id;Naziv','DBRECEPC',
           ['Naziv=SELECT OSEBJE.OSEBA_ID,  OSEBJE.NAZIV, OSEBJE.FUNKCIJA ID, OSEBJEFUNKCIJE.NAZIV FUNKCIJA, OSEBJE.FIRMA FID, DESTINACIJE.NAZIV DESTINACIJA FROM OSEBJE LEFT OUTER JOIN OSEBJEFUNKCIJE ON OSEBJE.FUNKCIJA = OSEBJEFUNKCIJE.FUNKCIJA_ID'+
            ' LEFT OUTER JOIN DESTINACIJE ON OSEBJE.FIRMA = DESTINACIJE.FIRMA'+
             ';ORDER BY OSEBJE.NAZIV;WHERE OSEBJE.NAZIV LIKE ''$%'' ORDER BY OSEBJE.NAZIV',
            'Text=SELECT OSEBJE.OSEBA_ID,  OSEBJE.NAZIV, OSEBJE.FUNKCIJA ID, OSEBJEFUNKCIJE.NAZIV FUNKCIJA, OSEBJE.FIRMA FID, DESTINACIJE.NAZIV DESTINACIJA FROM OSEBJE LEFT OUTER JOIN OSEBJEFUNKCIJE ON OSEBJE.FUNKCIJA = OSEBJEFUNKCIJE.FUNKCIJA_ID'+
            ' LEFT OUTER JOIN DESTINACIJE ON OSEBJE.FIRMA = DESTINACIJE.FIRMA'+
             ';ORDER BY OSEBJE.NAZIV;WHERE OSEBJE.NAZIV LIKE ''%$%'' ORDER BY OSEBJE.NAZIV',
            'Oseba=SELECT OSEBJE.OSEBA_ID,  OSEBJE.NAZIV, OSEBJE.FUNKCIJA ID, OSEBJEFUNKCIJE.NAZIV FUNKCIJA, OSEBJE.FIRMA FID, DESTINACIJE.NAZIV DESTINACIJA  FROM OSEBJE LEFT OUTER JOIN OSEBJEFUNKCIJE ON OSEBJE.FUNKCIJA = OSEBJEFUNKCIJE.FUNKCIJA_ID'+
            ' LEFT OUTER JOIN DESTINACIJE ON OSEBJE.FIRMA = DESTINACIJE.FIRMA'+
            ';ORDER BY OSEBJE.OSEBA_ID;WHERE OSEBJE.OSEBA_ID>=$ ORDER BY OSEBJE.OSEBA_ID'],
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
      UN : STring;
begin
(* DataSet.FieldByName('PROJEKT_ID').AsInteger := FProjekt_ID;
 If ListaOsebje(Sifra,Naziv)
    Then
     Begin
      dmSQL.Query('SELECT * FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(Sifra),'DBRECEPC');
      If dmSQL.SQL.EOF AND dmSQL.SQL.BOF
         Then DataSet.FieldByName('OSEBA_ID').AsInteger := Sifra
         Else DataSet.Cancel;

     End Else DataSet.Cancel;*)
 dmSQL.Query('SELECT UPORABNISKO_IME FROM OSEBJE WHERE OSEBA_ID='+IntToStr(Privilegiji.POseba_ID),'DBRECEPC');
 UN := dmSQL.Sql.FieldByName('UPORABNISKO_IME').AsString;

 DataSet.FieldByName('PROJEKT_ID').AsInteger := FProjekt_ID;
 If ListaOsebje(Sifra,Naziv)
    Then
     Begin
      dmSQL.Query('SELECT * FROM PRIORITETE_OSEBJA WHERE PROJEKT_ID='+IntToStr(FProjekt_ID)+' AND OSEBA_ID='+IntToStr(Sifra),'DBRECEPC');
      If dmSQL.SQL.EOF AND dmSQL.SQL.BOF
         Then
          Begin
           DataSet.FieldByName('OSEBA_ID').AsInteger := Sifra;
           DataSet.FieldByName('OPERATER').AsString := UN;
          End Else
          Begin
           If MessageDlg('Prioritete za '+Naziv+' že obstajajo. Jih prepišem?',mtConfirmation, [ mbNo,mbOK], 0) <> mrOK
            Then DataSet.Cancel
            Else
             Begin
               DataSet.Cancel;
               DataSet.Locate('OSEBA_ID',Sifra,[]);
               If DataSet.FieldByName('OSEBA_ID').AsInteger = Sifra Then
                Begin
                 DataSet.Edit;
                 DataSet.FieldByName('OPERATER').AsString := UN;
                End;
             end;


          End;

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
  StName : String;
begin
  sqlPrioritete_Osebja.Locate('OSEBA_ID',sqlOsebje.FieldByName('OSEBA_ID').AsInteger,[]);

  If Key =VK_REturn Then
   Begin
     Key := 0;
    If sqlOsebje.EOF And sqlOsebje.BOF
       Then Key := vk_Insert
       Else
       Begin
        Try
         sqlPrioritete_Osebja.Edit;

         St := PadChr(sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'o');
         sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := Prioritete.Iz_Grida(FProjekt_ID,PadChr(sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'o'),FProjekt_ID=FDomaci_Projekt_ID);
         If St = PadChr(sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString,1500,'o')
          Then sqlPrioritete_Osebja.Cancel
          Else sqlPrioritete_Osebja.Post;

//         sqlPrioritete_Osebja.Post;
        Except
        End;
       End;
   End;

 If Key= VK_Insert Then
  Begin
   Key := 0;
   Try
    sqlPrioritete_Osebja.Insert;
    sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := LeftPadChr('',1500,'o');
    sqlPrioritete_Osebja.Post;
   Except
   End;
  End;

 If Key= VK_Delete Then
  Begin
   Key := 0;
   If MessageDlg('Izbrišem osebi vse prioritete v projektu št. '+IntToStr(FProjekt_ID)+'?',mtConfirmation, [ mbNo,mbOK], 0) <> mrOK Then Exit;
   Try
    If sqlPrioritete_Osebja.Locate('OSEBA_ID',sqlOsebje.FieldByName('OSEBA_ID').AsInteger,[]) Then
    sqlPrioritete_Osebja.Delete;
   Except
   End;
  End;

 If Key= VK_Home Then
  Begin
   Key := 0;
   Try
    If sqlPrioritete_Osebja.Locate('OSEBA_ID',sqlOsebje.FieldByName('OSEBA_ID').AsInteger,[]) Then
     Begin
      StName := sqlOsebje.FieldByName('NAZIV').AsString;
      St := sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString;
      sqlPrioritete_Osebja.Insert;
      sqlPrioritete_Osebja.FieldByName('PRIVILEGIJ_STRING').AsString := St;
      sqlPrioritete_Osebja.FieldByName('IZVOR').AsString := StName;
      sqlPrioritete_Osebja.Post;
     End;
   Except
   End;
  End;



end;

procedure TFrmPrioritete_Sifrant.FormShow(Sender: TObject);
Var Key : Word;
begin
 SpinEdit1.Value := FProjekt_ID;
 FDomaci_Projekt_ID := FProjekt_ID;
 Timer1.Enabled := True;
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaAfterPost(
  DataSet: TDataSet);
 Var Oseba_ID : Integer;
begin
 Oseba_ID := DataSet.FieldByName('OSEBA_ID').AsInteger;
 DataSet.Close;
 DataSet.Open;
 DataSet.Locate('OSEBA_ID',Oseba_ID,[]);
 sqlOsebje.Close;
 sqlOsebje.Open;
 sqlOsebje.Locate('OSEBA_ID',Oseba_ID,[]);
end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaBeforePost(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('DATUM_URA').AsDateTime :=  now;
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
  //SqlOsebje.Open;
 Except
 End; 
end;

procedure TFrmPrioritete_Sifrant.SpeedButton4Click(Sender: TObject);
Var Key : Word;
begin
 Key := VK_Return;
 DBGrid1KeyDown(Sender,Key,[]);
end;

procedure TFrmPrioritete_Sifrant.SpeedButton1Click(Sender: TObject);
Var Key : Word;
begin
 Key := VK_insert;
 DBGrid1KeyDown(Sender,Key,[]);

end;

procedure TFrmPrioritete_Sifrant.SpeedButton2Click(Sender: TObject);
Var Key : Word;
begin
 Key := VK_Home;
 DBGrid1KeyDown(Sender,Key,[]);

end;

procedure TFrmPrioritete_Sifrant.SpeedButton3Click(Sender: TObject);
Var Key : Word;
begin
 Key := VK_Delete;
 DBGrid1KeyDown(Sender,Key,[]);

end;

procedure TFrmPrioritete_Sifrant.Timer1Timer(Sender: TObject);
begin
   Timer1.Enabled := False;
    FProjekt_ID := SpinEdit1.Value;
    Try
     sqlPrioritete_Osebja.Close;
     sqlOsebje.Close;

    Except
    End;
    sqlPrioritete_Osebja.ParamByName('Projekt_ID').AsInteger := FProjekt_ID;
    sqlPrioritete_Osebja.Open;
    sqlOsebje.ParamByName('Projekt_ID').AsInteger := FProjekt_ID;
    sqlOsebje.Open;
    DBGrid1.SetFocus;
end;

procedure TFrmPrioritete_Sifrant.SpinEdit1Change(Sender: TObject);
begin
 Timer1.Enabled := False;
 Timer1.Enabled := True;
end;

procedure TFrmPrioritete_Sifrant.DBGrid1TitleClick(Column: TColumn);
Var O_ID:Integer;
Param : TFDParam;
PID : Integer;
CN : String;
OldSt : String;
begin
 PID := sqlOsebje.ParamByName('Projekt_id').AsInteger;
 CN :=Column.DisplayName;
 sqlOsebje.Active := False;
 OldSt := sqlOsebje.SQL.Text;
 sqlOsebje.SQL.Clear;
 If CN ='OPERATER' Then
  sqlOsebje.SQL.Add(SqlSt+'PRIORITETE_OSEBJA.OPERATER')
 Else
 If CN ='FID' Then
  sqlOsebje.SQL.Add(SqlSt+'OSEBJE.FIRMA')
 Else
 If CN ='DATUM_URA' Then
  sqlOsebje.SQL.Add(SqlSt+'PRIORITETE_OSEBJA.DATUM_URA')
 Else
 If CN ='IZVOR' Then
  sqlOsebje.SQL.Add(SqlSt+'PRIORITETE_OSEBJA.IZVOR')
 Else
 If CN ='DESTINACIJA' Then
  sqlOsebje.SQL.Add(SqlSt+'DESTINACIJE.NAZIV')
 Else
 If CN ='OSEBA_ID' Then
  sqlOsebje.SQL.Add(SqlSt+'OSEBJE.OSEBA_ID')
 Else
 If CN ='NAZIV' Then
  sqlOsebje.SQL.Add(SqlSt+'OSEBJE.NAZIV')
 Else
 If CN ='ID' Then
  sqlOsebje.SQL.Add(SqlSt+'OSEBJE.FUNKCIJA')
 Else
 If CN ='FUNKCIJA' Then
  sqlOsebje.SQL.Add(SqlSt+'OSEBJEFUNKCIJE.NAZIV')
 Else
  sqlOsebje.SQL.Add(SqlSt+'OSEBJE.OSEBA_ID');

 If OldSt = sqlOsebje.SQL.Text Then sqlOsebje.SQL.Add(' DESC');

  sqlOsebje.Prepare;
  sqlOsebje.Params[0].Name :='Projekt_id';
  sqlOsebje.Params[0].ParamType := ptInput;
  sqlOsebje.Params[0].DataType := ftInteger;


  sqlOsebje.ParamByName('Projekt_id').AsInteger := PID;
//  Param := sqlOsebje.Params.CreateParam(ftInteger,'Projekt_id',ptInput);
//  Param.Value := PID;
  sqlOsebje.Active := True;

  (*SELECT OSEBJE.OSEBA_ID, PRIORITETE_OSEBJA.OSEBA_ID OID, OSEBJE.NAZIV, OSEBJE.FUNKCIJA ID, OSEBJEFUNKCIJE.NAZIV FUNKCIJA FROM OSEBJE LEFT OUTER JOIN OSEBJEFUNKCIJE ON OSEBJE.FUNKCIJA = OSEBJEFUNKCIJE.FUNKCIJA_ID, PRIORITETE_OSEBJA '+
          ' WHERE PRIORITETE_OSEBJA.OSEBA_ID=OSEBJE.OSEBA_ID '+
          ' AND PRIORITETE_OSEBJA.PROJEKT_ID=:Projekt_id '+
          ' ORDER BY ';*)
end;

procedure TFrmPrioritete_Sifrant.FormCreate(Sender: TObject);
begin
 SqlSt := 'SELECT OSEBJE.OSEBA_ID, PRIORITETE_OSEBJA.OSEBA_ID OID, PRIORITETE_OSEBJA.OPERATER, OSEBJE.NAZIV, OSEBJE.FUNKCIJA ID, OSEBJEFUNKCIJE.NAZIV FUNKCIJA, OSEBJE.FIRMA FID, DESTINACIJE.NAZIV DESTINACIJA, PRIORITETE_OSEBJA.IZVOR, PRIORITETE_OSEBJA.DATUM_URA '+
          'FROM OSEBJE '+
          'LEFT OUTER JOIN OSEBJEFUNKCIJE ON OSEBJE.FUNKCIJA = OSEBJEFUNKCIJE.FUNKCIJA_ID '+
          'LEFT OUTER JOIN DESTINACIJE ON OSEBJE.FIRMA = DESTINACIJE.FIRMA, '+
          'PRIORITETE_OSEBJA '+
          'WHERE PRIORITETE_OSEBJA.OSEBA_ID=OSEBJE.OSEBA_ID '+
          'AND PRIORITETE_OSEBJA.PROJEKT_ID= :Projekt_id '+
          ' ORDER BY ';

end;

procedure TFrmPrioritete_Sifrant.sqlPrioritete_OsebjaAfterDelete(
  DataSet: TDataSet);
 Var Oseba_ID : Integer;
begin
 Oseba_ID := DataSet.FieldByName('OSEBA_ID').AsInteger;
 sqlOsebje.Close;
 sqlOsebje.Open;
 sqlOsebje.Locate('OSEBA_ID',Oseba_ID,[]);

end;

end.
