import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.MerFaixas

Provas de testemunho positivo para faixas de multa ordenadas e pares compatíveis.
Não alteram a contagem de achados problemáticos.
-/
namespace BrLaw.Achados.MerFaixas

-- LC 80/2026 | art=1200 par=100 inc=200 | VR
theorem faixa_ok_97738f3e39303088 : BrLaw.Regras.faixaOrdenada 300 3600 = true := by decide +kernel

end BrLaw.Achados.MerFaixas
