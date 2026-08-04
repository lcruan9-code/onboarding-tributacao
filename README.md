# Onboarding — Extração Tributária (Tributacao.exe)

Guia operacional da **LC Sistemas** de como usar o `Tributacao.exe` para extrair a
planilha de classificação tributária direto do banco do sistema.

Site estático (HTML/CSS/JS puro, sem build) publicado na Vercel.

## Estrutura

```
index.html        # a página completa (design + conteúdo + checklist interativo)
assets/
  logo.png        # logo LC Sistemas (cabeçalho / favicon)
  step1.png       # print — copiar o .exe para a pasta do sistema
  step2.png       # print — abrir o Tributacao.exe
  step3.png       # print — clicar em Exportar
  step4.png       # print — planilha gerada
```

## Desenvolvimento local

É só abrir o `index.html` no navegador, ou servir a pasta:

```bash
npx serve .
```

## Deploy

Deploy automático na Vercel a cada `git push` na branch principal.

## Fonte do conteúdo

Migrado da página do Notion "Tributação" (LC Sistemas). O Notion permanece como
rascunho editável; este repositório é a fonte de verdade do site publicado.
