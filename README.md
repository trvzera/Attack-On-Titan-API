> **EN:** Dart CLI that searches characters on the public Attack on Titan API, with menu, custom Personagem class, and local JSON backup. School training project (extended from the Stephen King API exercise).
>
> *The rest of this README is in Brazilian Portuguese (pt-BR).*


---

# Attack on Titan API — Treino

Atividade de treino em Dart para consumir API externa, no mesmo espírito do projeto **Stephen King API**, porém usando a [Attack on Titan API](https://www.attackontitanapi.com/) e com mais recursos feitos por mim (menu no terminal, classe `Personagem`, busca por nome e backup local).

> A API é pública e não foi criada por mim — este repositório é apenas o programa que consome os dados.

## O que o programa faz

- **Listar** — busca personagens na API e exibe nome, gênero, idade, residência e ocupação no console.
- **Pesquisar** — filtra por termo no parâmetro `name` da rota `/characters`.
- **Deletar do backup** — remove personagens de `backup_api.json` conforme o nome digitado (arquivo local gerado pela função de backup).
- **Classe `Personagem`** — encapsula os dados da API e formata a saída com `exibirDetalhes()` e `toJson()`.

## Como executar

O código fica na pasta `aotapit`. Com Dart instalado:

```bash
cd aotapit
dart run
```

É necessário conexão com a internet para as requisições à API.
