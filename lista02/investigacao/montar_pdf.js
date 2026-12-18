// Junta os cadernos renderizados (.html) em um único PDF, na ordem das questões.
// Uso: node montar_pdf.js   (depois de `quarto render`; requer playwright e pdfunite)
const { chromium } = require('playwright');
const { execFileSync } = require('child_process');
const fs = require('fs'), os = require('os'), path = require('path');

const cadernos = ['00_contexto_do_problema', 'A0_economia_do_artigo', 'A0b_cunha_do_zero', 'A0c_variaveis_do_zero', 'A0d_taxa_natural_do_zero', 'A0e_testes_e_modelos_do_zero', 'A0f_duas_curvas_do_zero', 'A1_ordem_integracao', 'A2_especificacao_ardl', 'A3_bounds_test', 'A4_longo_prazo',
  'A5_exogeneidade_fraca', 'B0_var_vecm_svar_do_zero', 'B1_especificacao', 'B2_vecm_granger', 'B3_identificacao_recursiva',
  'B4_impulso_resposta', 'B5_fevd_ordenacao', 'C1_caminhos', 'C2_leitura_dos_resultados', 'D0_decisoes_explicadas'];
const saida = 'lista02_cadernos.pdf';
// na impressão: sem sumário lateral, texto na largura da página, blocos sem quebra no meio
const css = `#quarto-margin-sidebar, #quarto-sidebar, #TOC, .quarto-title-breadcrumbs { display: none !important; }
  #quarto-content { display: block !important; } main.content { max-width: none !important; width: 100% !important; margin: 0 !important; }
  body { font-size: 10.5pt; } pre, table, figure, .resposta, .hipoteses, .callout { break-inside: avoid; }
  pre code { white-space: pre-wrap !important; font-size: 8pt; } table { font-size: 8.5pt; }`;

(async () => {
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'cadernos-'));
  const navegador = await chromium.launch();
  const pagina = await navegador.newPage();
  const opcoes = { format: 'A4', printBackground: true, margin: { top: '16mm', bottom: '16mm', left: '15mm', right: '15mm' } };
  const partes = [], titulos = [];
  for (const nome of cadernos) {
    await pagina.goto('file://' + path.resolve(nome + '.html'));
    await pagina.addStyleTag({ content: css });
    if (await pagina.$('svg[id^=mermaid], pre.mermaid')) await pagina.waitForTimeout(2500);   // diagramas mermaid desenham no navegador
    titulos.push(await pagina.title());
    const arquivo = path.join(tmp, nome + '.pdf');
    await pagina.pdf({ ...opcoes, path: arquivo });
    partes.push(arquivo);
  }
  // capa com o índice, no mesmo papel dos cadernos
  await pagina.setContent(`<body style="background:#FFFCF0;color:#100F0F;font-family:Inter,Helvetica,Arial,sans-serif;padding:30mm 12mm">
    <p style="color:#6F6E69;letter-spacing:.08em;text-transform:uppercase;font-size:10pt">Econometria II · PPGEco/UFES · 2026</p>
    <h1 style="font-size:28pt;margin:4mm 0">Lista de Exercícios 2</h1>
    <p style="font-size:13pt;color:#403E3C">ARDL e <i>bounds test</i> · VAR, VECM e SVAR<br>Cadernos de investigação: código comentado e respostas discursivas</p>
    <p style="margin-top:10mm;padding:4mm;background:#F2F0E5;border-left:3px solid #BC5215;font-size:10.5pt">
      Versão de trabalho. Nenhuma decisão de especificação está fechada: os blocos “pendente das decisões” dizem o que já é firme e do que cada resposta depende.</p>
    <ol style="margin-top:10mm;font-size:11.5pt;line-height:1.9;list-style:none;padding:0">${titulos.map(t => `<li>${t}</li>`).join('')}</ol></body>`);
  const capa = path.join(tmp, '00_capa.pdf');
  await pagina.pdf({ ...opcoes, path: capa });
  await navegador.close();
  execFileSync('pdfunite', [capa, ...partes, saida]);
  console.log('Criado:', saida);
})();
