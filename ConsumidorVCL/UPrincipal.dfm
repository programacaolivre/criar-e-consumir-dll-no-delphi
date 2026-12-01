object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 408
  ClientWidth = 511
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object PnContainer: TPanel
    Left = 0
    Top = 0
    Width = 511
    Height = 408
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 5
    Padding.Top = 5
    Padding.Right = 5
    Padding.Bottom = 5
    TabOrder = 0
    ExplicitLeft = 352
    ExplicitTop = 192
    ExplicitWidth = 185
    ExplicitHeight = 41
    object PnTitulo: TPanel
      Left = 5
      Top = 5
      Width = 501
      Height = 64
      Align = alTop
      Caption = 'Usando Dll no Delphi - Programa'#231#227'o Livre'
      TabOrder = 0
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 565
    end
    object PnControles: TPanel
      Left = 5
      Top = 69
      Width = 501
      Height = 334
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitLeft = 168
      ExplicitTop = 160
      ExplicitWidth = 185
      ExplicitHeight = 41
      object Label1: TLabel
        Left = 32
        Top = 8
        Width = 36
        Height = 15
        Caption = 'Nome:'
      end
      object Label2: TLabel
        Left = 32
        Top = 58
        Width = 29
        Height = 15
        Caption = 'Valor:'
      end
      object Label3: TLabel
        Left = 32
        Top = 108
        Width = 50
        Height = 15
        Caption = 'Desconto'
      end
      object EdtNome: TEdit
        Left = 32
        Top = 29
        Width = 401
        Height = 23
        TabOrder = 0
      end
      object EdtValor: TEdit
        Left = 32
        Top = 77
        Width = 401
        Height = 23
        TabOrder = 1
      end
      object EdtDesconto: TEdit
        Left = 32
        Top = 129
        Width = 401
        Height = 23
        TabOrder = 2
      end
      object btnCalcular: TButton
        Left = 32
        Top = 173
        Width = 75
        Height = 25
        Caption = 'Calcular'
        TabOrder = 3
        OnClick = btnCalcularClick
      end
      object memSaida: TMemo
        Left = 32
        Top = 210
        Width = 401
        Height = 89
        Lines.Strings = (
          'memSaida')
        TabOrder = 4
      end
      object LinkLabel1: TLinkLabel
        Left = 32
        Top = 307
        Width = 263
        Height = 19
        Caption = 
          #39'Acesse o <a href="https://programacaolivre.com.br">Site Oficial' +
          ' - programacaoLivre.com.br</a>'#39
        TabOrder = 5
        UseVisualStyle = True
        OnLinkClick = LinkLabel1LinkClick
      end
    end
  end
end
