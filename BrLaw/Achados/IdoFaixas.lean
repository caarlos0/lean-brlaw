import BrLaw.Regras.Valores

/-!
# BrLaw.Achados.IdoFaixas

Provas de testemunho positivo para faixas de multa ordenadas e pares compatíveis.
Não alteram a contagem de achados problemáticos.
-/
namespace BrLaw.Achados.IdoFaixas

-- DEC 135/2025 | art=12100 par=100 inc=0 | BRL
theorem faixa_ok_685bd62d1bce95e1 : BrLaw.Regras.faixaOrdenada 50000 99900 = true := by decide +kernel

-- LO 2011/2023 | art=2300 par=100 inc=0 | BRL
theorem faixa_ok_95ec2284c334e17a : BrLaw.Regras.faixaOrdenada 100000 1000000 = true := by decide +kernel

-- DEC 135/2025 | art=12100 par=200 inc=0 | BRL
theorem faixa_ok_b2b6ceea63905164 : BrLaw.Regras.faixaOrdenada 100000 199900 = true := by decide +kernel

-- LO 1854/2019 | art=2100 par=100 inc=0 | BRL
theorem faixa_ok_f7cdab59ca569608 : BrLaw.Regras.faixaOrdenada 100000 1000000 = true := by decide +kernel

end BrLaw.Achados.IdoFaixas
