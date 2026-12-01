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
  System.Generics.Collections,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  Data.DB,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TGroupe = class
  private
    FMembres: TArray<integer>;
    procedure SetMembres( const Value: TArray<integer> );
  public
    function IsInGroup( aPoint: Integer ): Boolean;

    procedure AddMembre( aMembre: Integer );

    property Membres: TArray<integer> read FMembres write SetMembres;
  end;

  TGroupes = class
  private
    FListeOfGroupes: TArray<TGroupe>;
    procedure SetListeOfGroupes( const Value: TArray<TGroupe> );
  public
    constructor Create;
    destructor Destroy; override;

    function IsInAGroup( aPoint: Integer; out aGroupe: TGroupe ): Boolean;

    procedure CreateGroup( aPoint1, aPoint2: Integer );
    procedure SortGroupes;

    property ListeOfGroupes: TArray<TGroupe> read FListeOfGroupes write SetListeOfGroupes;
  end;

  TFrmMain = class( TForm )
    Edt1: TEdit;
    BtnExercice1: TButton;
    Edt2: TEdit;
    BtnExercice2: TButton;
    ChkTests: TCheckBox;
    MmoLogs: TMemo;
    MtDistances: TFDMemTable;
    MtDistancesPoint1: TIntegerField;
    MtDistancesPoint2: TIntegerField;
    MtDistancesDistance: TFloatField;
    procedure BtnExercice1Click( Sender: TObject );
    procedure BtnExercice2Click( Sender: TObject );
  private
    { Déclarations privées }
    FFile: TArray<string>;
    FMatrix: TArray<TArray<string>>;

    function GetInputFileName: string;
    function Distance( APoint1, APoint2: string ): Double;

    procedure Exercice1;
    procedure Exercice2;
    procedure LoadFile;
    procedure LoadMatrix;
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

function TFrmMain.Distance( APoint1, APoint2: string ): Double;
var
  LPointA, LPointB: TArray<string>;
begin
  LPointA := APoint1.Split( [ ',' ] );
  LPointB := APoint2.Split( [ ',' ] );

  Result := Sqrt( Sqr( LPointA[ 0 ].ToDouble - LPointB[ 0 ].ToDouble ) + Sqr( LPointA[ 1 ].ToDouble - LPointB[ 1 ].ToDouble ) +
    Sqr( LPointA[ 2 ].ToDouble - LPointB[ 2 ].ToDouble ) );
end;

procedure TFrmMain.Exercice1;
var
  LTotal: Int64;
  LGroupes: TGroupes;
  LGroupe: TGroupe;
begin
  LoadFile;

  MtDistances.Open;

  for var i := 0 to High( FFile ) - 1 do
  begin
    for var j := i + 1 to High( FFile ) do
    begin
      MtDistances.Append;
      MtDistancesPoint1.Value := i;
      MtDistancesPoint2.Value := j;
      MtDistancesDistance.Value := Distance( FFile[ i ], FFile[ j ] );
      MtDistances.Post;

      MtDistances.IndexFieldNames := 'Distance';
    end;
  end;

  LGroupes := TGroupes.Create;

  MtDistances.First;
  while not ( MtDistances.Eof ) do
  begin
    if ( not ( LGroupes.IsInAGroup( MtDistancesPoint1.Value, LGroupe ) ) and not ( LGroupes.IsInAGroup( MtDistancesPoint2.Value,
      LGroupe ) ) ) then
    begin
      LGroupes.CreateGroup( MtDistancesPoint1.Value, MtDistancesPoint2.Value );
    end
    else if not ( LGroupes.IsInAGroup( MtDistancesPoint1.Value, LGroupe ) ) then
    begin
      if LGroupes.IsInAGroup( MtDistancesPoint2.Value, LGroupe ) then
      begin
        LGroupe.AddMembre( MtDistancesPoint1.Value );
      end;
    end
    else if not ( LGroupes.IsInAGroup( MtDistancesPoint2.Value, LGroupe ) ) then
    begin
      if LGroupes.IsInAGroup( MtDistancesPoint1.Value, LGroupe ) then
      begin
        LGroupe.AddMembre( MtDistancesPoint1.Value );
      end;
    end
    else
    begin
      LGroupes.CreateGroup( MtDistancesPoint1.Value, MtDistancesPoint2.Value );
    end;

    MtDistances.Next;
  end;

  LGroupes.SortGroupes;

  Edt1.Text := LTotal.ToString;
  Edt1.CopyToClipboard;
end;

procedure TFrmMain.Exercice2;
var
  LTotal: Int64;
begin
  LoadFile;
  LoadMatrix;

  for var i := 0 to High( FMatrix ) do
  begin

  end;

  Edt2.Text := LTotal.ToString;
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

procedure TFrmMain.LoadMatrix;
begin
  SetLength( FMatrix, Length( FFile ), Length( FFile[ 0 ] ) );

  for var i := 0 to High( FFile ) do
  begin
    for var j := 1 to Length( FFile[ i ] ) do
    begin
      FMatrix[ i, j - 1 ] := FFile[ i, j ];
    end;
  end;
end;

{ TGroupe }

procedure TGroupe.AddMembre( aMembre: Integer );
begin
  TArray.Add<Integer>( FMembres, aMembre );
end;

function TGroupe.IsInGroup( aPoint: Integer ): Boolean;
begin
  Result := False;

  for var i := 0 to High( FMembres ) do
  begin
    if ( FMembres[ i ] = aPoint ) then
    begin
      Exit( True );
    end;
  end;
end;

procedure TGroupe.SetMembres( const Value: TArray<integer> );
begin
  FMembres := Value;
end;

{ TGroupes }

constructor TGroupes.Create;
begin
  SetLength( FListeOfGroupes, 0 );
end;

procedure TGroupes.CreateGroup( aPoint1, aPoint2: Integer );
var
  wGroupe: TGroupe;
begin
  wGroupe := TGroupe.Create;
  wGroupe.AddMembre( aPoint1 );
  wGroupe.AddMembre( aPoint2 );

  TArray.Add<TGroupe>( FListeOfGroupes, wGroupe );
end;

destructor TGroupes.Destroy;
begin
  for var i := 0 to High( FListeOfGroupes ) do
  begin
    FListeOfGroupes[ i ].Free;
  end;

  SetLength( FListeOfGroupes, 0 );

  inherited;
end;

function TGroupes.IsInAGroup( aPoint: Integer; out aGroupe: TGroupe ): Boolean;
begin
  Result := False;

  for var i := 0 to High( FListeOfGroupes ) do
  begin
    if ( FListeOfGroupes[ i ].IsInGroup( aPoint ) ) then
    begin
      aGroupe := FListeOfGroupes[ i ];

      Exit( True );
    end;
  end;
end;

procedure TGroupes.SetListeOfGroupes( const Value: TArray<TGroupe> );
begin
  FListeOfGroupes := Value;
end;

procedure TGroupes.SortGroupes;
begin
  TArray.Sort<TGroupe>( FListeOfGroupes, TComparer<TGroupe>.Construct(
    function( const Left, Right: TGroupe ): Integer
    begin
      Result := CompareValue( Length( Left.Membres ), Length( Right.Membres ) );
    end
    )
      );
end;

end.

