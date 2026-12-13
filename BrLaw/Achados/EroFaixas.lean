import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.EroFaixas

Provas de testemunho positivo para faixas de multa ordenadas e pares compatíveis.
Não alteram a contagem de achados problemáticos.
-/
namespace BrLaw.Achados.EroFaixas

-- LC 43/2013 | art=9900 par=0 inc=0 | UFM
theorem faixa_ok_41f74126545719a7 : BrLaw.Regras.faixaOrdenada 100 500 = true := by decide +kernel

-- LO 3545/2025 | art=1200 par=0 inc=200 | UFM
theorem faixa_ok_6f7da28869be5777 : BrLaw.Regras.faixaOrdenada 200 10000 = true := by decide +kernel

end BrLaw.Achados.EroFaixas
