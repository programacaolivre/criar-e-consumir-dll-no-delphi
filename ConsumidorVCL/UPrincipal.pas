unit UPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Winapi.ShellAPI;

type

  // Moldes das funções que estão dentro da DLL:
  TCalcularDescontoFunc = function(const AValorBruto: Double;
                                   const APercentual: Double): Double; stdcall;
  TGerarMensagemReciboFunc = function(const ANomeCliente: PWideChar;
                                      const AValorFinal: Double;
                                      ABufferSaida: PWideChar;
                                      const ATamanhoMaximo: Integer): Boolean; stdcall;

  TForm1 = class(TForm)
    PnContainer: TPanel;
    PnTitulo: TPanel;
    PnControles: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EdtNome: TEdit;
    EdtValor: TEdit;
    EdtDesconto: TEdit;
    btnCalcular: TButton;
    memSaida: TMemo;
    LinkLabel1: TLinkLabel;
    procedure btnCalcularClick(Sender: TObject);
    procedure LinkLabel1LinkClick(Sender: TObject; const Link: string;
      LinkType: TSysLinkType);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnCalcularClick(Sender: TObject);
var
  lCaminhoDLL    : String;
  lHandleDLL     : HModule;
  lFnCalcular    : TCalcularDescontoFunc;
  lFnGerarRecibo : TGerarMensagemReciboFunc;
  lValorFinal    : Double;
  lBufferTexto   : Array[0..255] of Widechar;
begin

  lCaminhoDLL := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'BibliotecaCalculo.dll';

  // 1- Carrega a DLL na memória
  lHandleDLL := LoadLibrary(PChar(lCaminhoDll));

  if(lHandleDLL = 0)then
  Begin
    MemSaida.Text := 'Não foi possivel encontrar ou abrir a DLL';
    Exit;
  End;

  Try

    // 2. Localiza as funções dentro da DLL pelo nome exato do exports
    @lFnCalcular := GetProcAddress(lHandleDLL, 'CalcularDesconto');
    @lFnGerarRecibo := GetProcAddress(lHandleDLL,'GerarMensagemRecibo');

    if not Assigned(lFnCalcular) or not Assigned(lFnGerarRecibo) then
    Begin
      MemSaida.Text := 'Erro função não foi encontrada dentro da DLL';
      Exit;
    End;

    // 3. Executa o cálculo númerico
    lValorFinal := lFnCalcular(StrToFloatDef(edtValor.Text,0),
                               StrToFloatDef(EdtDesconto.Text, 0));

    // 4. Limpa o espaço na memória, preenche o texto da DLL e exibe na tela
    ZeroMemory(@lBufferTexto, SizeOf(lBufferTexto));

    if(lFnGerarRecibo(PWideChar(edtNome.Text), lValorFinal, @lBufferTexto, Length(lBufferTexto)))then
    Begin
      MemSaida.Lines.Add(String(lBufferTexto));
    End;

  Finally
    // 5. Sempre descarregar a DLL da memória ao terminar
    FreeLibrary(lHandleDLL);
  End;

end;

procedure TForm1.LinkLabel1LinkClick(Sender: TObject; const Link: string;
  LinkType: TSysLinkType);
begin
  ShellExecute(Handle, 'open', PChar(Link), nil, nil, SW_SHOWNORMAL);
end;

end.
