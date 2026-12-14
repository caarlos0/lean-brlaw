import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mcr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mcr

-- LO 5074/2018 | verificada_no_kernel | Inciso duplicado em Art. 3: V
def inc_dup_4b6e9d5c62c1c133_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-10-04;5074", sourceId := 9562, snapshot := "txt/9562.txt", sha256 := "b06f2a8dffbfd63642cb89f839388e86493ff80a50a10ee7005b1652386f3c27", trechoExato := "V - Órgãos municipais gestores das políticas de Assistência Social,\nEaucação, Saúde, Habitação, Esporte, Cultura e Lazer:\nV - Conselho (s) Tutelar (es).", inicio := 2400, fim := 2552, linhaInicio := 47, linhaFim := 49, ponteiroJson := "" }
theorem inc_dup_4b6e9d5c62c1c133 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_4b6e9d5c62c1c133_evidencia .inciso [500] := by decide +kernel

-- LO 4772/2015 | verificada_no_kernel | Inciso duplicado em Art. 10: X
def inc_dup_8feebad407e07275_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2015-07-02;4772", sourceId := 1847, snapshot := "txt/1847.txt", sha256 := "bfe4743b50eab63301b1bccba161b556a7e0ca01789b7d67dd5c59051b93ebd3", trechoExato := "X - Quadro Demonstrativo do saldo da dívida fundada (Princípio da\nTrar sparência, Art. 48 da LRF);\nX - a demonstração do orçamento de capital de forma demonstrar a", inicio := 6968, fim := 7131, linhaInicio := 131, linhaFim := 133, ponteiroJson := "" }
theorem inc_dup_8feebad407e07275 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8feebad407e07275_evidencia .inciso [1000] := by decide +kernel

-- LO 5106/2019 | verificada_no_kernel | Inciso duplicado em Art. 4: V
def inc_dup_bf0ac3038229a6cf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2019-02-12;5106", sourceId := 9684, snapshot := "txt/9684.txt", sha256 := "9928c95be6ec4132136e6e348d921a07d79a7da2a0c4ee60a47e62e687a5c8e7", trechoExato := "V - Setor de Fiscalização;\nV - Setor de Assessoria Jurídica;", inicio := 4499, fim := 4559, linhaInicio := 85, linhaFim := 86, ponteiroJson := "" }
theorem inc_dup_bf0ac3038229a6cf : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_bf0ac3038229a6cf_evidencia .inciso [500] := by decide +kernel

-- LO 5239/2021 | verificada_no_kernel | Inciso duplicado em Art. 2: I
def inc_dup_d0b44a208d32c8ff_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-04-27;5239", sourceId := 10303, snapshot := "txt/10303.txt", sha256 := "066cb790deaaf4b7cdbc6d925c1ad167e5dcc6b7b6aa1136f2fcfb5e87f08aa0", trechoExato := "I - elaborar e propor modificações em seu Regimento Interno;\n             I - colaborar com os demais órgãos da administração pública municipal no", inicio := 1250, fim := 1396, linhaInicio := 32, linhaFim := 33, ponteiroJson := "" }
theorem inc_dup_d0b44a208d32c8ff : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_d0b44a208d32c8ff_evidencia .inciso [100] := by decide +kernel

-- LO 5706/2026 | verificada_no_kernel | Inciso duplicado em Art. 6: V
def inc_dup_f26f325fcd645ae8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2026-07-10;5706", sourceId := 12532, snapshot := "txt/12532.txt", sha256 := "127066ff7992d00b0ddbad66b0a55e4e573576797da2eaac192b3e663f0f05ca", trechoExato := "V - das Receitas;\nV - das Despesas;", inicio := 4158, fim := 4193, linhaInicio := 72, linhaFim := 73, ponteiroJson := "" }
theorem inc_dup_f26f325fcd645ae8 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_f26f325fcd645ae8_evidencia .inciso [500] := by decide +kernel

end BrLaw.Achados.Mcr
