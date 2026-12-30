unit fMetroFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, htmlcomp, ImgList, htmldraw,
  ExtCtrls;

type
  TMetroFrame = class(TFrame)
    StartPanel: THtPanel;
    metro: TImageList;
    HtMetroPanel: THtMetroPanel;
    procedure HtMetroPanelUrlClick(Sender: TElement);
  private
    procedure FillMetro;
    { Private declarations }
  protected
    procedure Loaded; override;
  public

  end;

implementation

{$R *.dfm}

uses unitMain;

procedure TMetroFrame.FillMetro;
begin
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('0',
    'Accounts',
    'Search for accouns, edit account information, create and delete accounts',
    '23', 1));
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('1', 'Mail ',
    'View users emails, send and receive emails', '146', 2));
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('2', 'Bills',
    'View and print bills', '', 3));
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('3', 'Docs',
    'View, print, create and delete documents', '', 4));
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('4', 'Payments',
    'View payment history. Transfer payments between accounts', '', 5));
  HtMetroPanel.Items.AddItem(THtMetroItem.Create('5', 'Settings',
    'Manage system settings', '', 6));
  HtMetroPanel.Render;
end;


procedure TMetroFrame.HtMetroPanelUrlClick(Sender: TElement);
begin
  ShowMessage(Sender.Id);
end;

procedure TMetroFrame.Loaded;
begin
  inherited;
  FillMetro;
end;

initialization

  RegisterDemoFrame(TMetroFrame, 'Metro', 9);


end.
