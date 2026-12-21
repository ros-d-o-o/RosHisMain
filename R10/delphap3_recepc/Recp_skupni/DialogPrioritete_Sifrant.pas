unit DialogPrioritete_Sifrant;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Grids, DBGrids, DBClient, Provider, ExtCtrls, wwclient,
  Wwdatsrc, Wwdbigrd, Wwdbgrid, StdCtrls, Buttons, ComCtrls, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TPrioritete = class(TForm)
    sqlPozicija: TFDQuery;
    wwDBGrid1: TwwDBGrid;
    DSPOzicija: TwwDataSource;
    CDSPozicija: TClientDataSet;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    TreeView1: TTreeView;
    Splitter1: TSplitter;
    Panel2: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    sbSort: TSpeedButton;
    SBIzMenija: TSpeedButton;
    ProviderPozicija: TDataSetProvider;
    procedure TreeView1Click(Sender: TObject);
    procedure sbSortClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure wwDBGrid1CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure wwDBGrid1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SBIzMenijaClick(Sender: TObject);
  private
   Vrstni_Red_Changed : Boolean;
   Function Decode1(if1:boolean;then1:string;else2:string):string;
    { Private declarations }
  public
    { Public declarations }
    Fltr : String;
    Function Iz_Grida(Projekt:Integer;St:String;Je_Domaci:Boolean):String;
  end;

var
  Prioritete: TPrioritete;

implementation

uses
  FormPrioritete_Sifrant, DataSQL, StrFunc, AppGlob, UnitPrivilegiji;

{$R *.DFM}

Function TPrioritete.Decode1(if1:boolean;then1:string;else2:string):string;
begin
  if if1 then result := then1 else result := else2;
end;

 Function TPrioritete.Iz_Grida(Projekt:Integer;St:String;Je_Domaci:Boolean):String;
Var T1 : String;
    TSL : TStringList;
    Procedure Dodaj_v_TXT(Zamik:Integer;St:String;Oce:TTreeNode);
    Var Old:String;
         I : Integer;
         TT:TTreeNode;
         Je_Ze: Boolean;
     Begin //prièakujemo string v obliki: _Aplikacija_test1_testing ALI Menu->podmenu
(*      If Pos('->',St)>0 Then
       Begin
            Old := St;
            St := LEftStr(St,Pos('_',St)-1); //Menu
       end Else
       Begin*)
            Old := St;
            St := RightStr(St,Length(St)-1); //odrežemo prvi podèrtaj // Aplikacija_test1_testing
            St := LEftStr(St,Pos('_',St)-1); //Aplikacija
            If St <> '' Then
             Begin
              Old := RightStr(Old,Length(Old)-(Length(St)+1));
      (*        For I := 1 To Zamik Do St := Chr(9)+St;
              If TSL.IndexOf(St) = -1 Then
               Begin
                TSL.Add(St);
      //          TT.Create(TreeView1.Items);
      //          TT.Level := Zamik;
                Replace(St,Chr(9),'',False);
      //          TT.Text := St;
                Try
                 TT := TreeView1.Items.AddChild(Oce,St)
                Except
                End;
               End Else
               Begin //èe je že v listi
                TT := Oce;
               End;
      *)      Je_Ze := False;
              For I := 0 To TreeView1.Items.Count-1 Do
               Begin
                If (TreeView1.Items.Item[I].Parent = Oce) And (TreeView1.Items.Item[I].Text=St) Then
                 Begin
                  Je_Ze := True;
                  TT := TreeView1.Items.Item[I];
                 End;
               End;
              If Not(JE_Ze)
               Then TT := TreeView1.Items.AddChild(Oce,St);
              Dodaj_V_Txt(Zamik+1,Old,TT);
             End Else
             Begin
              Old :=RightStr(Old,Length(Old)-1);
              If Old = '' Then Exit;

      (*        For I := 1 To Zamik Do Old := Chr(9)+Old;
              If TSL.IndexOf(Old) = -1 Then
               Begin
                TSL.Add(Old);
      //          TT.Create(TreeView1.Items);
      //          TT.Parent := Oce;
                Replace(Old,Chr(9),'',False);
      //          TT.Text := Old;
                Try
                 TT := TreeView1.Items.AddChild(Oce,Old)
                Except
                End;
               End;*)
              Je_Ze := False;
              For I := 0 To TreeView1.Items.Count-1 Do
               Begin
                If (TreeView1.Items.Item[I].Parent = Oce) And (TreeView1.Items.Item[I].Text=Old) Then
                 Begin
                  Je_Ze := True;
                  TT := TreeView1.Items.Item[I];
                 End;
               End;
              If Not(JE_Ze)
               Then TT := TreeView1.Items.AddChild(Oce,Old);
             End;
//         End;
     End;

  Begin
  SBIzMenija.Visible := Je_Domaci;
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
   CDSPozicija.Filter := '';
   CDSPozicija.Filtered := False;

   CDSPozicija.IndexFieldNames := 'VRSTNI_RED;CAPTION';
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

   dmSQL.Query('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(Projekt)+' '+
               'AND SUBSTR'+Decode1(Oracle,'','ING')+'(CAPTION,1,1)= ''_'' '+
               'ORDER BY CAPTION','DBRECEPC');
   TreeView1.Items.Clear;
   Dodaj_v_TXT(0,'_Aplikacija_',Nil);
   TSL := TStringList.Create;
   While Not dmSQL.SQL.EOF Do
    Begin
     T1 := dmSQL.SQL.FieldByName('CAPTION').AsString;
     T1 := LeftStr(T1,Pos('.',T1)-1); //odrežemo za piko vse
     Dodaj_v_TXT(0,T1,Nil);
     dmSQL.SQL.Next;
    End;
//   dmSQL.Query('SELECT * FROM PRIORITETE_PROJEKTOV WHERE PROJEKT_ID='+IntToStr(Projekt)+' '+
//               'AND CAPTION LIKE ''%->%'' '+
//               'ORDER BY CAPTION','DBRECEPC');
//   If Not dmSQL.SQL.Eof And dmSQL.SQL.Bof
//    Then Dodaj_v_TXT(0,'_Meniji_',Nil);



//  TSL.SaveToFile('Prioritete.txt');
//  MyStream.Write(T2,Length(TSL.Text));
//  TreeView1.LoadFromFile('Prioritete.txt');
  TSL.Free;
   If TreeView1.Items.Count>0 Then
    Begin
    {$Define delphi3}

    {$IfDef delphi3}
     CDSPozicija.Filter:='NOT(CAPTION = ''*.*'')';
    {$Else}
     CDSPozicija.Filter:='NOT(CAPTION LIKE ''%.%'')';
    {$EndIf}
     CDSPozicija.Filtered := True;
     CDSPozicija.First;
    End Else
    Begin
     TreeView1.Visible := False;
     CDSPozicija.Filtered := False;
     CDSPozicija.First;
    End;

   Vrstni_Red_Changed := False;

   ShowModal;
   If ModalREsult = MROk Then
    Begin
     CDSPozicija.Filtered := False;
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
(*   Try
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
    End Else Result := St;    *)
  End;


procedure TPrioritete.TreeView1Click(Sender: TObject);
Function TreeString(Node:TTreeNode):String;
 Begin
  If Node = Nil Then
   Begin
    Result := '';
    Exit;
   End;
  If Node.Parent = Nil
   Then Result := '_'+Node.Text
   Else Result := TreeString(Node.Parent)+'_'+Node.Text;
 End;
begin
 Fltr := TreeString(TreeView1.Selected);
    {$IfDef delphi3}
      If Fltr = '_Aplikacija'
       Then CDSPozicija.Filter:='NOT(CAPTION = ''*.*'') AND NOT(CAPTION = ''*->*'')'
      Else If Fltr = '_Meniji'
       Then CDSPozicija.Filter:='CAPTION = ''*->*'''
       Else CDSPozicija.Filter := '(CAPTION = '''+Fltr+'.*'')';
    {$Else}
      If Fltr = '_Aplikacija'
       Then CDSPozicija.Filter:='NOT(CAPTION LIKE ''%.%'') AND NOT(CAPTION LIKE ''%->%'')'
      Else If Fltr = '_Meniji'
       Then CDSPozicija.Filter:='(CAPTION LIKE ''%->%'')'
       Else CDSPozicija.Filter := '(CAPTION LIKE '''+Fltr+'.%'')';
    {$EndIf}
// ShowMessage(TreeString(TreeView1.Selected));
end;

procedure TPrioritete.sbSortClick(Sender: TObject);
begin
 SpeedButton1.Enabled := SBSort.Down;
 SpeedButton2.Enabled := SBSort.Down;
 SpeedButton3.Enabled := SBSort.Down;
 SpeedButton4.Enabled := SBSort.Down;
 SBIzMenija.Enabled := SBSort.Down;
 Try
  CDSPozicija.FieldByName('STATUS').ReadOnly := SBSort.Down;
 Except
 End;
end;

procedure TPrioritete.SpeedButton1Click(Sender: TObject);
Var I,J,P:Integer;
begin

 If Not(CDSPozicija.EOF And CDSPozicija.BOF) And (sbSort.Down) Then
  Begin
   CDSPozicija.DisableControls;
   Try
     I := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     P := CDSPozicija.FieldByName('POZICIJA_ID').AsInteger;
     CDSPozicija.Prior;
     J := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     If P<> CDSPozicija.FieldByName('POZICIJA_ID').AsInteger Then
      Begin
         CDSPozicija.Edit;
         CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := I;
         CDSPozicija.Post;
         CDSPozicija.Locate('POZICIJA_ID',P,[]);
         CDSPozicija.Edit;
         CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := J;
         CDSPozicija.Post;
         Vrstni_Red_Changed :=True;
      End;
    Except
    End;

   CDSPozicija.EnableControls;
  End;
end;

procedure TPrioritete.SpeedButton2Click(Sender: TObject);
Var I,J,P:Integer;
begin

 If Not(CDSPozicija.EOF And CDSPozicija.BOF) And (sbSort.Down) Then
  Begin
   CDSPozicija.DisableControls;
   Try
     I := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     P := CDSPozicija.FieldByName('POZICIJA_ID').AsInteger;
     CDSPozicija.Next;
     J := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     If P<> CDSPozicija.FieldByName('POZICIJA_ID').AsInteger Then
      Begin
         CDSPozicija.Edit;
         CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := I;
         CDSPozicija.Post;
         CDSPozicija.Locate('POZICIJA_ID',P,[]);
         CDSPozicija.Edit;
         CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := J;
         CDSPozicija.Post;
         Vrstni_Red_Changed :=True;
      End;
   Except
   End;
   CDSPozicija.EnableControls;
  End;
end;

procedure TPrioritete.SpeedButton3Click(Sender: TObject);
Var I,J,P:Integer;
begin

 If Not(CDSPozicija.EOF And CDSPozicija.BOF) And (sbSort.Down) Then
  Begin
   CDSPozicija.DisableControls;
   Try
     I := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     P := CDSPozicija.FieldByName('POZICIJA_ID').AsInteger;
       CDSPozicija.First;
         J := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
         If P<> CDSPozicija.FieldByName('POZICIJA_ID').AsInteger Then
          Begin
//             CDSPozicija.Edit;
//             CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := I;
//             CDSPozicija.Post;
             CDSPozicija.Locate('POZICIJA_ID',P,[]);
             CDSPozicija.Edit;
             CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := J-1;
             CDSPozicija.Post;
             Vrstni_Red_Changed :=True;

          End;
    Except
    End;

   CDSPozicija.EnableControls;
  End;
end;

procedure TPrioritete.SpeedButton4Click(Sender: TObject);
Var I,J,P:Integer;
begin

 If Not(CDSPozicija.EOF And CDSPozicija.BOF) And (sbSort.Down) Then
  Begin
   CDSPozicija.DisableControls;
   Try
     I := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
     P := CDSPozicija.FieldByName('POZICIJA_ID').AsInteger;
       CDSPozicija.Last;
       J := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger;
       If P<> CDSPozicija.FieldByName('POZICIJA_ID').AsInteger Then
        Begin
//           CDSPozicija.Edit;
//          CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := I;
//           CDSPozicija.Post;
           CDSPozicija.Locate('POZICIJA_ID',P,[]);
           CDSPozicija.Edit;
           CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := J+1;
           CDSPozicija.Post;
           Vrstni_Red_Changed :=True;

        End;
   Except
   End;
   CDSPozicija.EnableControls;
  End;
end;

procedure TPrioritete.wwDBGrid1CalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
 If Not Highlight Then
 If CDSPozicija.FieldByName('UPORABLJANO').AsInteger > 10 Then ABrush.Color := clYellow;
end;

procedure TPrioritete.wwDBGrid1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
(* If Not(CDSPozicija.EOF And CDSPozicija.BOF) And Not(sbSort.Down) Then
  Begin
   CDSPozicija.Edit;
   If  CDSPozicija.FieldByName('STATUS').AsInteger = 1
    Then CDSPozicija.FieldByName('STATUS').AsInteger := 0
    Else CDSPozicija.FieldByName('STATUS').AsInteger := 1;
   CDSPozicija.Post;
  End;*)
end;

procedure TPrioritete.BitBtn1Click(Sender: TObject);
begin
CDSPozicija.Filtered := False;
 CDSPozicija.First;
 If Vrstni_Red_Changed Then
  Begin
   Try
   CDSPozicija.DisableControls;
   While Not CDSPozicija.EOF Do
    Begin
      dmSQL.Exec('UPDATE PRIORITETE_PROJEKTOV SET VRSTNI_RED='+IntToSTr(CDSPozicija.FieldByName('VRSTNI_RED').AsInteger)+' '+
                 'WHERE POZICIJA_ID='+IntToStr(CDSPozicija.FieldByName('POZICIJA_ID').AsInteger)+' '+
                 'AND PROJEKT_ID='+IntToStr(sqlPozicija.ParamByName('Projekt_ID').AsInteger),'DBRECEPC');
      CDSPozicija.Next;
    end;
    Except
    End;
    CDSPozicija.EnableControls;
    CDSPozicija.First;
   End;
end;

procedure TPrioritete.FormShow(Sender: TObject);
begin
   SBSort.Down := False;
   SpeedButton1.Enabled := SBSort.Down;
   SpeedButton2.Enabled := SBSort.Down;
   SpeedButton3.Enabled := SBSort.Down;
   SpeedButton4.Enabled := SBSort.Down;
   SBIzMenija.Enabled := SBSort.Down;
   Try
    CDSPozicija.FieldByName('STATUS').ReadOnly := SBSort.Down;
   Except
   End;

   CDSPozicija.IndexFieldNames := 'VRSTNI_RED;CAPTION';
end;

procedure TPrioritete.SBIzMenijaClick(Sender: TObject);
Var I,J : Integer;
 P : Integer;
 Najden : Boolean;
 Nepovezani: String;
begin
 If MessageDlg('Samodejno sortiranje prioritet?',mtConfirmation, [  mbNo,mbOK], 0) <> mrOK Then Exit;
 Vrstni_Red_Changed := True;
 Nepovezani:= '';
// Privilegiji.FVrstniRedMenijev.SaveToFile('X:\sort.txt');
 If Privilegiji.FVrstniRedMenijev <> Nil Then
  Begin
   CDSPozicija.DisableControls;
   Try
    CDSPozicija.IndexFieldNames := 'POZICIJA_ID;CAPTION';
    CDSPozicija.First;
    While Not CDSPozicija.EOF Do
     Begin
      CDSPozicija.Edit;
      CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := CDSPozicija.FieldByName('VRSTNI_RED').AsInteger+ Privilegiji.FVrstniRedMenijev.Count+1;
      CDSPozicija.Post;
      CDSPozicija.Next;
     End;

     I := 1;
     CDSPozicija.First;
     While Not CDSPozicija.Eof Do
      Begin
       Najden := False;
       For J := 0 To Privilegiji.FVrstniRedMenijev.Count-1 Do
        Begin
         If (Privilegiji.FVrstniRedMenijev_2.Strings[J] = Trim(CDSPozicija.FieldByName('NAME').AsString)) Then
            Begin
             Najden := True;
             CDSPozicija.Edit;

             If (Privilegiji.FVrstniRedMenijev.Strings[J] <> Trim(CDSPozicija.FieldByName('CAPTION').AsString)) Then
              Begin
               If MessageDlg('Preimenujem "'+Trim(CDSPozicija.FieldByName('CAPTION').AsString)+'" v "'+Privilegiji.FVrstniRedMenijev.Strings[J]+'"',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes Then
                Begin
                 CDSPozicija.FieldByName('CAPTION').AsString := Privilegiji.FVrstniRedMenijev.Strings[J];
                 Try
                  dmSQL.Exec('UPDATE PRIORITETE_PROJEKTOV SET CAPTION='''+Privilegiji.FVrstniRedMenijev.Strings[J]+''' '+
                             'WHERE POZICIJA_ID='+IntToStr(CDSPozicija.FieldByName('POZICIJA_ID').AsInteger)+' '+
                             'AND PROJEKT_ID='+IntToStr(sqlPozicija.ParamByName('Projekt_ID').AsInteger),'DBRECEPC');
                 Except
                 End;
                End;
              End;
             CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := J+1;
             CDSPozicija.Post;
            End;
        End;

       If (Pos('->',CDSPozicija.FieldByName('CAPTION').AsString)>0) And Not(Najden) Then
        Begin
         Nepovezani:= Nepovezani+#13+#10+CDSPozicija.FieldByName('CAPTION').AsString;
        End;
       CDSPozicija.Next;
      End;

    I := 1;
    CDSPozicija.IndexFieldNames := 'VRSTNI_RED';
    CDSPozicija.First;
    While Not CDSPozicija.EOF Do
     Begin
      P := CDSPozicija.FieldByName('POZICIJA_ID').AsInteger;
      CDSPozicija.Edit;
      CDSPozicija.FieldByName('VRSTNI_RED').AsInteger := I;
      CDSPozicija.Post;
      CDSPozicija.Locate('POZICIJA_ID',P,[]);
      Inc(I);
      CDSPozicija.Next;
     End;

   Except
   End;
    CDSPozicija.IndexFieldNames := 'VRSTNI_RED';
    CDSPozicija.First;
    CDSPozicija.EnableControls;
    If Nepovezani <> '' Then
     ShowMessage('Prioritete, ki nimajo zapisa v menijih:'+#13+#10+Nepovezani);
  End;
end;

end.
