import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.GuaFaixas

Provas de testemunho positivo para faixas de multa ordenadas e pares compatíveis.
Não alteram a contagem de achados problemáticos.
-/
namespace BrLaw.Achados.GuaFaixas

-- LO 2279/2023 | art=11000 par=0 inc=0 | BRL
theorem faixa_ok_fade37084dfb43d6 : BrLaw.Regras.faixaOrdenada 600000 6000000000 = true := by decide +kernel

end BrLaw.Achados.GuaFaixas
