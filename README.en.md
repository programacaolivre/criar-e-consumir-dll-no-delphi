🌐 **Language / Idioma:** [English](README.en.md) | [Português (Brasil)](README.md)

# Create and Consume DLL in Delphi (Win32 & Win64)

Practical, clean, and well-commented example showing how to **create and consume a Dynamic-Link Library (DLL) in Delphi (both 32-bit and 64-bit in the same project)** using dynamic loading (`LoadLibrary`, `GetProcAddress`, and `FreeLibrary`), without relying on `ShareMem` and preventing `Access Violation` memory errors.

📖 **Full step-by-step tutorial (in Portuguese):**  
👉 [Criar e Consumir DLL no Delphi Sem Erro de Memória (Passo a Passo)](https://programacaolivre.com.br/criar-e-consumir-dll-no-delphi/)

---

### 📁 Project Structure (`CriaDLL/`)
- **`DLL/BibliotecaCalculo.dpr`**: Dynamic-Link Library exporting numeric calculations (`Double`) and safe UTF-16 buffer string output (`PWideChar` + `stdcall`).
- **`SistemaVCL/`**: VCL desktop client (`MeuSistema.dpr` + `uPrincipal.pas`) that dynamically loads and calls the DLL at runtime.
- **`Binarios/`**: Output folder configured via `..\Binarios\$(Platform)` to automatically keep `Win32` and `Win64` binaries separated.

---

### 🚀 How to Build & Run
1. Open `DLL/BibliotecaCalculo.dpr` in Delphi, set **Output directory** to `..\Binarios\$(Platform)` (under *Project Options > Building > Delphi Compiler*), and build (**Ctrl + F9**).
2. Open `SistemaVCL/MeuSistema.dpr`, make sure both projects target the same platform (**Windows 32-bit** or **Windows 64-bit**), and set **Output directory** to `..\Binarios\$(Platform)`.
3. Press **F9** to run the VCL application and click **Calcular via DLL**.

---

### 📄 License
Distributed under the **MIT** License. Feel free to study, modify, and use this code in your own projects.
