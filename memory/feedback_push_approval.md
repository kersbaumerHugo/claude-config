---
name: Push requer aprovação explícita do usuário
description: Após cada commit, perguntar ao usuário antes de fazer git push
type: feedback
---

Após qualquer commit, SEMPRE perguntar ao usuário se aprova o push antes de executar `git push`.

**Why:** O usuário quer controle sobre o que é publicado no repositório remoto. Push sem aprovação pode expor código inacabado ou commits indesejados.

**How to apply:** Ao final de cada commit (ou sequência de commits), dizer explicitamente: "Posso fazer o push?" e aguardar confirmação antes de executar `git push`.
