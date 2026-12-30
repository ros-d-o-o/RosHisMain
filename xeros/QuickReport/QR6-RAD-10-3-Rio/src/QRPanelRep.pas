unit QRPanelRep;

interface
uses quickrpt, qrsidepanel, qrctrls, qrprntr, classes, vcl.controls;

type
 TPanelQuickrep = class(TQuickrep)
  private
    FPLeftMargin : double;
    FPRightMargin : double;
    FLPanelWidth : double;
    FRPanelWidth : double;
    FhasLeftPanel : boolean;
    FhasRightPanel : boolean;

    FLeftPanel : TQRPanel;
    FRightPanel : TQRPanel;

    procedure setLeftPanel( value : boolean );
    procedure setRightPanel( value : boolean );
    procedure setPLeftMargin( value : double );
    procedure setPRightMargin( value : double );
    procedure setLPanelWidth( value : double );
    procedure setRPanelWidth( value : double );

    procedure Paint; override;
    procedure paintLeftPanel;
    procedure paintRightPanel;


 public
   constructor CreateNew(AOwner : TComponent; Dummy: Integer); override;
   destructor Destroy; override;

 published
   property hasLeftPanel : boolean read FhasLeftPanel write setLeftPanel;
   property hasRightPanel : boolean read FhasRightPanel write setRightPanel;
   property PLeftMargin : double read FPLeftMargin write setPLeftMargin;
   property PRightMargin : double read FPRightMargin write setPRightMargin;

   property LPanelWidth : double read FLPanelWidth write setLPanelWidth;
   property RPanelWidth : double read FRPanelWidth write setRPanelWidth;

   property Frame;


end;
implementation

constructor TPanelQuickrep.CreateNew(AOwner : TComponent; Dummy: Integer);
begin
    inherited Createnew( AOwner );
end;

destructor TPanelQuickrep.Destroy;
begin
     inherited destroy;
end;

procedure TPanelQuickrep.Paint;
begin
     inherited Paint;
     if FhasLeftPanel then
       paintLeftPanel;
     if FhasRightPanel then
       paintRightPanel;
end;

procedure TPanelQuickrep.paintLeftPanel;
begin

end;

procedure TPanelQuickrep.paintRightPanel;
begin

end;

procedure FixReportMargins;
begin

end;

// setters
procedure TPanelQuickrep.setLeftPanel( value : boolean );
begin
      FhasLeftPanel := value;
      FixReportMargins;
end;

procedure TPanelQuickrep.setRightPanel( value : boolean );
begin
      FhasRightPanel := value;
      FixReportMargins;
end;

procedure TPanelQuickrep.setPLeftMargin( value : double );
begin
      FPLeftMargin := value;
      FixReportMargins;
end;

procedure TPanelQuickrep.setPRightMargin( value : double );
begin
      FPRightMargin := value;
      FixReportMargins;
end;

procedure TPanelQuickrep.setLPanelWidth( value : double );
begin
      FLPanelWidth := value;
      FixReportMargins;
end;

procedure TPanelQuickrep.setRPanelWidth( value : double );
begin
      FRPanelWidth := value;
      FixReportMargins;
end;




end.
