# portfolio

Portfólio e currículo num repo só. O site é estático e fica em `docs/`, servido pelo GitHub Pages (branch `main`, pasta `/docs`) em https://briel0.github.io/portfolio/.
O CV é LaTeX e fica em `cv/`. O CI compila os PDFs e commita em `docs/`.

## Layout

```
cv/        structure.tex (estilo, template cies_cv, MIT) · contact.tex · cv-pt.tex · cv-en.tex · build.ps1 (MiKTeX local)
           private.example.tex → copie para private.tex (gitignored) para ter o telefone
docs/      index.html (PT) · en/index.html (EN) · style.css · media/ · cv-pt.pdf · cv-en.pdf (gerados)
.github/workflows/cv.yml
```

## Decisões

- **Um repo para site e CV**: o CV é um artefato do site, então o link `/cv-pt.pdf` sempre aponta para a versão atual.
- **Telefone fora do público**: o número só existe em `cv/private.tex`, que não vai para o git. `contact.tex` só mostra o telefone se `\cvphone` estiver definido. O CI não tem esse arquivo, então o PDF do site sai sem telefone. Compilando localmente com o `private.tex`, sai a versão completa para mandar direto a recrutadores.
- **Bilíngue com duas páginas**: `/` (PT) e `/en/` (EN), com URL própria por idioma e sem JS. Toda mudança de conteúdo vale para as duas páginas.
- **CV em dois arquivos** (`cv-pt.tex` e `cv-en.tex`), com estilo e contatos compartilhados. Ao mudar um, mude o outro.
- **CI commita os PDFs**: compila, falha se algum CV passar de 1 página e commita `docs/cv-*.pdf` com `[skip ci]` só se o PDF mudou. `SOURCE_DATE_EPOCH` fixa as datas do PDF para que a mesma fonte gere os mesmos bytes. Localmente, use `git config pull.rebase true`, porque o bot commita depois dos seus pushes.
- **HTML/CSS escrito à mão, sem build**. Se vier blog ou página por projeto, migrar para Astro (que tem i18n nativo).
- **Visual da família Dojo** (substituiu o primeiro teste, que seguia o CV com Palatino e azul): tema só escuro, Big Shoulders Display (títulos) + Martian Mono (texto), cantos retos, etiquetas com corte diagonal e âmbar como destaque, com vermelho, azul e verde nas bordas dos cards. Pesquisa: em portfólio de engenharia, contenção passa competência e a personalidade vem de 1–2 elementos fortes (tipografia e cor), não de efeitos. A abertura tem nome, uma linha específica, o selo "aberto a estágio e efetivação" e, ao lado, a lista **Resultados** (11º Regional SP, Final Nacional, 10º de 50 na RoboCore, 50+ alunos) como prova logo de cara. **Tamanhos contidos** (o usuário achou a primeira versão da família Dojo com cara infantil por causa da disposição e do tamanho, não das cores e fontes): nome em ~50px, títulos de painel pequenos, resultados em lista e não em números gigantes, 4 cards numa linha, sem setinhas nos links. Todas as cores e fontes são variáveis em `:root` no `style.css`. O CV em PDF continua com o visual LaTeX clássico.
- **Seções de projetos**: *Construído* (visuais, card com imagem): dojo, planner, ufabc-flux, fog-gamejam-maio. *Sistemas* (texto/diagrama): alice, treinos, sumo-sdk, programação competitiva. TT_Vampeta e ttsumo-sensor-ir ficaram de fora por enquanto.
- **BTG Pactual**: estágio de ago a nov 2026, já encerrado. No CV aparece como cargo com o período e verbos no passado (nunca "ex-estagiário"); no site, só no resumo, no passado.
- **Nome do repo**: `portfolio` (era `briel0.github.io`, renomeado em 28/11/2026 por ser pouco descritivo). Custo aceito: o site saiu da raiz e foi para `/portfolio/`. Se vier domínio próprio, aponta para este repo.

## Backlog

- [ ] Decidir se o print do planner (cartões reais da VPS, por túnel `ssh -N -L 8780:127.0.0.1:8080 alice-vm`) pode ficar público
- [ ] Validar o visual da família Dojo com o usuário
- [ ] Atualizar o README do perfil (`briel0/briel0`) apontando para o site
- [ ] Revisar a tradução do `cv-en.tex`
