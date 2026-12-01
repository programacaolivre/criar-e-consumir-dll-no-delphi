🌐 **Idioma / Language:** [Português (Brasil)](README.md) | [English](README.en.md)

# Criar e Consumir DLL no Delphi
---

## 🇧🇷 Versão em Português

Exemplo prático, limpo e comentado de como **criar e consumir uma DLL no Delphi (32 e 64 bits no mesmo projeto)** usando carregamento dinâmico (`LoadLibrary`, `GetProcAddress` e `FreeLibrary`), sem depender de `ShareMem` e sem causar erros de memória (`Access Violation`).

📖 **Tutorial completo passo a passo no blog Programação Livre:**  
👉 [Criar e Consumir DLL no Delphi Sem Erro de Memória (Passo a Passo)](https://programacaolivre.com.br/criar-e-consumir-dll-no-delphi/)

### 📁 Estrutura do Projeto
- **`DLL/BibliotecaCalculo.dpr`**: Biblioteca dinâmica com funções numéricas (`Double`) e retorno seguro de texto via buffer (`PWideChar` + `stdcall`).
- **`SistemaVCL/`**: Aplicação VCL (`MeuSistema.dpr` + `uPrincipal.pas`) que carrega a DLL dinamicamente em tempo de execução.
- **`Binarios/`**: Pasta de saída configurada via `..\Binarios\$(Platform)` para separar automaticamente `Win32` e `Win64`.

### 🚀 Como Compilar e Testar
1. Abra `DLL/BibliotecaCalculo.dpr` no Delphi, configure **Output directory** como `..\Binarios\$(Platform)` e compile (**Ctrl + F9**).
2. Abra `SistemaVCL/MeuSistema.dpr`, confirme que ambos os projetos estão na mesma plataforma (**Windows 32-bit** ou **Windows 64-bit**) e configure **Output directory** como `..\Binarios\$(Platform)`.
3. Pressione **F9** para executar e clique em **Calcular via DLL**.

## 📄 Licença / License
Distribuído sob a licença **MIT**. Sinta-se à vontade para estudar, modificar e utilizar em seus projetos.
