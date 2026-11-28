# briel0.github.io

Portfólio e currículo num repo só. O site é estático e fica em `docs/`, servido pelo GitHub Pages (branch `main`, pasta `/docs`).
O CV é LaTeX e fica em `cv/`. O CI compila os PDFs e commita em `docs/`.

## Layout

```
cv/        structure.tex (estilo, template cies_cv, MIT) · contact.tex · cv-pt.tex · cv-en.tex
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
- **Visual igual ao do CV**: serifada (Palatino/Pagella) e o azul-escuro dos links do CV. Todas as cores e fontes são variáveis em `:root` no `style.css`, com tema escuro por `prefers-color-scheme`.
- **Seções de projetos**: *Construído* (visuais, card com imagem): dojo, planner, ufabc-flux, fog-gamejam-maio. *Sistemas* (texto/diagrama): alice, treinos, sumo-sdk, programação competitiva. TT_Vampeta e ttsumo-sensor-ir ficaram de fora por enquanto.
- `ufabc-flux` é um project page em `/ufabc-flux/`. Não criar pasta com esse nome em `docs/`.

## Backlog

- [ ] Prints/GIFs do dojo, planner e ufabc-flux em `docs/media/` (os cards hoje mostram "imagem em breve")
- [ ] Reavaliar o visual depois do primeiro teste
- [ ] Atualizar o README do perfil (`briel0/briel0`) apontando para o site
- [ ] Revisar a tradução do `cv-en.tex`
