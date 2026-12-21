unit FormCNS;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TfrmCNS = class(TForm)
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
    BitBtn2: TBitBtn;
    ScrollBox1: TScrollBox;
    edAKT_temp1: TEdit;
    edSP_temp1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    rgKonvertor1: TRadioGroup;
    Label4: TLabel;
    rgBalkon1: TRadioGroup;
    edAKT_temp2: TEdit;
    edSP_temp2: TEdit;
    rgKonvertor2: TRadioGroup;
    rgBalkon2: TRadioGroup;
    edAKT_temp3: TEdit;
    edSP_temp3: TEdit;
    rgKonvertor3: TRadioGroup;
    rgBalkon3: TRadioGroup;
    procedure rgKonvertor1Click(Sender: TObject);
    procedure rgBalkon1Click(Sender: TObject);
    procedure rgKonvertor2Click(Sender: TObject);
    procedure rgBalkon2Click(Sender: TObject);
    procedure rgKonvertor3Click(Sender: TObject);
    procedure rgBalkon3Click(Sender: TObject);
  private
    { Private declarations }
    Konv1,Balk1,
    Konv2,Balk2,
    Konv3,Balk3 : integer;
  public
    { Public declarations }
    procedure PrikaziVrednostiCNS(Soba,Obrat : Integer);
  end;

var
  frmCNS: TfrmCNS;

implementation

uses DataAITelPrij,DataSQL, Global_params, DataCheckPTT;
{$R *.DFM}

procedure TfrmCNS.PrikaziVrednostiCNS(Soba,Obrat : Integer);
var
  Iti : byte;

  procedure NapolniPodatke(ID : byte);
  begin
    case ID of
      1 : begin
            edAKT_temp1.Text := dmSQL.SQL.FieldByName('AKTTEMP').AsString;
            edSP_temp1.Text := dmSQL.SQL.FieldByName('SPTEMP').AsString;
            Konv1 := dmSQL.SQL.FieldByName('KONVEKTOR').AsInteger;
            Balk1 := dmSQL.SQL.FieldByName('BALKON').AsInteger;
            rgKonvertor1.ItemIndex := Konv1;
            rgBalkon1.ItemIndex := Balk1;
          end;
      2 : begin
            edAKT_temp2.Text := dmSQL.SQL.FieldByName('AKTTEMP').AsString;
            edSP_temp2.Text := dmSQL.SQL.FieldByName('SPTEMP').AsString;
            Konv2 := dmSQL.SQL.FieldByName('KONVEKTOR').AsInteger;
            Balk2 := dmSQL.SQL.FieldByName('BALKON').AsInteger;
            rgKonvertor2.ItemIndex := Konv2;
            rgBalkon2.ItemIndex := Balk2;
            edAKT_temp2.Visible := true;
            edSP_temp2.Visible := true;
            rgKonvertor2.Visible := true;
            rgBalkon2.Visible := true;
          end;
      3 : begin
            edAKT_temp3.Text := dmSQL.SQL.FieldByName('AKTTEMP').AsString;
            edSP_temp3.Text := dmSQL.SQL.FieldByName('SPTEMP').AsString;
            Konv3 := dmSQL.SQL.FieldByName('KONVEKTOR').AsInteger;
            Balk3 := dmSQL.SQL.FieldByName('BALKON').AsInteger;
            rgKonvertor3.ItemIndex := Konv3;
            rgBalkon3.ItemIndex := Balk3;
            edAKT_temp3.Visible := true;
            edSP_temp3.Visible := true;
            rgKonvertor3.Visible := true;
            rgBalkon3.Visible := true;
          end;
    end;
  end;

begin
  edAKT_temp1.Text := '';
  edSP_temp1.Text := '';
  edAKT_temp2.Text := '';
  edSP_temp2.Text := '';
  edAKT_temp3.Text := '';
  edSP_temp3.Text := '';

  Iti := 0;

  Konv1 := 0;
  Balk1 := 0;
  Konv2 := 0;
  Balk2 := 0;
  Konv3 := 0;
  Balk3 := 0;
  rgKonvertor1.ItemIndex := Konv1;
  rgBalkon1.ItemIndex := Balk1;
  rgKonvertor2.ItemIndex := Konv2;
  rgBalkon2.ItemIndex := Balk2;
  rgKonvertor3.ItemIndex := Konv3;
  rgBalkon3.ItemIndex := Balk3;

  try
    dmSQL.Query('select * from ROS_CNSHR '+
                ' where SOBA_ID='+IntToStr(Soba)+
                  ' and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');

    if (not dmSQL.Prazno) then
      NapolniPodatke(1)
    else begin
      dmSQL.Query('select * from ROS_CNSHR '+
                  ' where SOBA_ID BETWEEN '+IntToStr(Soba*10+1)+ ' AND '+IntToStr(Soba*10+9)+
                    ' and OBRAT_ID='+IntToStr(Obrat), 'dbRecepc');

      if (not dmSQL.Prazno) then
        while not dmSQL.SQL.EOF do begin
          Inc(Iti);
          NapolniPodatke(Iti);
          dmSQL.SQL.Next;
        end;
    end;
  except
  end;

  ShowModal;
end;

procedure TfrmCNS.rgKonvertor1Click(Sender: TObject);
begin
  rgKonvertor1.ItemIndex := Konv1;
end;

procedure TfrmCNS.rgBalkon1Click(Sender: TObject);
begin
  rgBalkon1.ItemIndex := Balk1;
end;

procedure TfrmCNS.rgKonvertor2Click(Sender: TObject);
begin
  rgKonvertor2.ItemIndex := Konv2;
end;

procedure TfrmCNS.rgBalkon2Click(Sender: TObject);
begin
  rgBalkon2.ItemIndex := Balk2;
end;

procedure TfrmCNS.rgKonvertor3Click(Sender: TObject);
begin
  rgKonvertor3.ItemIndex := Konv3;
end;

procedure TfrmCNS.rgBalkon3Click(Sender: TObject);
begin
  rgBalkon3.ItemIndex := Balk3;
end;

end.
