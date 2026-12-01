library BibliotecaCalculo;

uses
  System.SysUtils,
  System.Classes,
  Winapi.Windows; // <-- Única unit que você precisa adicionar manualmente

{$R *.res}

  // =========================================================================
  // FUNÇÃO 1: Cálculo Numérico (Recebe números e devolve um número)
  // =========================================================================
  function CalcularDesconto(const AValorBruto: Double;
    const APercentual: Double): Double; stdcall;
  begin
    Result := 0.0;
    try
      if (AValorBruto <= 0) or (APercentual < 0) or (APercentual > 100) then
        Exit;

      Result := AValorBruto - (AValorBruto * (APercentual / 100.0));
    except
      Result := 0.0; // Nunca deixe um erro escapar de dentro da DLL
    end;
  end;

  // =========================================================================
  // FUNÇÃO 2: Devolvendo Texto com Segurança (Sem usar "string")
  // =========================================================================
  function GerarMensagemRecibo(const ANomeCliente: PWideChar;
                               const AValorFinal: Double;
                               ABufferSaida: PWideChar;
                               const ATamanhoMaximo: Integer): Boolean; stdcall;
  var
    LNome, LMensagem: string;
    LQtdCaracteres: Integer;
  begin
    Result := False;
    try

      if (ABufferSaida = nil) or (ATamanhoMaximo <= 1) then
        Exit;

      LNome := Trim(string(ANomeCliente));

      if LNome = '' then
        LNome := 'Cliente';

      LMensagem := Format('Olá, %s! Valor final com desconto: R$ %.2f', [LNome, AValorFinal]);

      // Garante que o texto cabe no espaço enviado pelo executável (+1 para o fim #0)
      LQtdCaracteres := Length(LMensagem) + 1;

      if LQtdCaracteres > ATamanhoMaximo then
        Exit;

      // Copia o texto pronto para dentro do espaço de memória do executável
      Move(PChar(LMensagem)^, ABufferSaida^, LQtdCaracteres * SizeOf(WideChar));
      Result := True;

    except
      Result := False;
    end;
  end;

  // =========================================================================
  // EXPORTS: Lista as funções que outros programas podem enxergar e chamar
  // =========================================================================
  exports
    CalcularDesconto,
    GerarMensagemRecibo;

begin
end.

