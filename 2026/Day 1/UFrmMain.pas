unit UFrmMain;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  System.Generics.Defaults,
  System.Generics.Collections;

type
  TCaisse = record
    NoCaisse: Integer;
    NbPiece: Integer;
  end;

  TFrmMain = class( TForm )
    Edt1: TEdit;
    BtnExercice1: TButton;
    Edt2: TEdit;
    BtnExercice2: TButton;
    ChkTests: TCheckBox;
    MmoLogs: TMemo;

    procedure BtnExercice1Click( Sender: TObject );
    procedure BtnExercice2Click( Sender: TObject );
  private
    { Déclarations privées }
    FFile: TArray<string>;

    function GetInputFileName: string;

    procedure Exercice1;
    procedure Exercice2;
    procedure LoadFile;
  public
    { Déclarations publiques }
  end;

var
  FrmMain: TFrmMain;

implementation

uses
  System.IOUtils,
  System.StrUtils,
  System.Math,
  Communs.Helpers;

const
  FILENAME: string = '.\input.txt';
  TESTS_FILENAME: string = '.\input_Tests.txt';

{$R *.dfm}

  { TFrmMain }

procedure TFrmMain.BtnExercice1Click( Sender: TObject );
begin
  Exercice1;
end;

procedure TFrmMain.BtnExercice2Click( Sender: TObject );
begin
  Exercice2;
end;

procedure TFrmMain.Exercice1;
var
  LTab: array[ 0..999 ] of TCaisse;
begin
  LoadFile;

  for var I := 0 to 999 do
  begin
    LTab[ I ].NoCaisse := I;
    LTab[ I ].NbPiece := 0;
  end;

  for var LLine in FFile do
  begin
    LTab[ LLine.ToInteger ].NbPiece := LTab[ LLine.ToInteger ].NbPiece + 1;
  end;

  TArray.Sort<TCaisse>( LTab, TComparer<TCaisse>.Construct(
      function( const Gauche, Droite: TCaisse ): Integer
      begin
        Result := Droite.NbPiece - Gauche.NbPiece;
      end ) );

  var LResult := 1;
  for var i := 0 to 2 do
  begin
    LResult := LResult * LTab[ i ].NoCaisse;
  end;

  Edt1.Text := LResult.ToString;
  Edt1.CopyToClipboard;
end;

procedure TFrmMain.Exercice2;
var
  LTab: array[ 0..999 ] of TCaisse;
begin
  LoadFile;

  for var I := 0 to 999 do
  begin
    LTab[ I ].NoCaisse := I;
    LTab[ I ].NbPiece := 0;
  end;

  for var LLine in FFile do
  begin
    LTab[ LLine.ToInteger ].NbPiece := LTab[ LLine.ToInteger ].NbPiece + 1;
  end;

  TArray.Sort<TCaisse>( LTab, TComparer<TCaisse>.Construct(
      function( const Gauche, Droite: TCaisse ): Integer
      begin
        Result := Gauche.NbPiece - Droite.NbPiece;
      end ) );

  var LResult := 1;
  var i := 0;
  var LNb := 0;

  while ( i <= High( LTab ) ) and ( LNb <= 2 ) do
  begin
    if ( LTab[ i ].NbPiece <> 0 ) then
    begin
      LResult := LResult * LTab[ i ].NoCaisse;

      Inc( LNb );
    end;

    Inc( i );
  end;

  Edt2.Text := LResult.ToString;
  Edt2.CopyToClipboard;
end;

function TFrmMain.GetInputFileName: string;
begin
  if ChkTests.Checked then
  begin
    Result := TESTS_FILENAME;
  end
  else
  begin
    Result := FILENAME;
  end;
end;

procedure TFrmMain.LoadFile;
begin
  FFile := TFile.ReadAllLines( GetInputFileName );
end;

end.

