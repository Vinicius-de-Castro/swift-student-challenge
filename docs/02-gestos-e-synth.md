# 02 — Design de Gestos & Motor de Síntese *(Especificação Viva)*

> Este documento evolui conforme os testes práticos com `Vision` e `AVAudioEngine`.

---

## 1. Divisão das Mãos

| Mão | Papel Principal | Modo Guiado (Campo Harmônico) | Modo Livre (12 Notas) |
| :--- | :--- | :--- | :--- |
| **Mão 1** | Seleção / desenho da nota base | 7 notas do campo harmônico escolhido | Todas as 12 notas cromáticas |
| **Mão 2** | Tipo de acorde + expressão do synth | Qualidade do acorde automática pelo grau; mão livre para modular filtro/ambiência | Define **Maior / Menor / Diminuto** + modula filtro/ambiência |

---

## 2. Hipóteses de Mapeamento de Gestos *(a validar no Spike)*

### Mão 1 (Acordes) — Sistema de 7 / 12 Posturas Ergonômicas *(Decidido)*
- [x] **Abordagem escolhida:** `VNDetectHumanHandPoseRequest` (2D) + geometria pura sobre os 21 landmarks (`[T, I, M, R, P]`, sem CoreML extra) + *debounce* de ~90 ms.
- [x] **MVP (7 acordes — C Major, tríades simples):** punho fechado (`0`) = silêncio; `1–5` naturais (`I`, `I+M`, `I+M+A`, `4 dedos`, `5 dedos/mão aberta`); `6` = `Joinha`; `7` = `L (T+I)`.
- [x] **Pós-MVP (12 notas cromáticas):** segue com `8` (`T+I+M`), `9` (`T+I+M+A`) e fecha `10–12` com 3 icônicos (`T+Min` "Hangloose", `I+Min` "Rock", `T+I+Min` "Homem-Aranha").

### Mão 2 (Ajustes) — Modulação Expressiva *(Decidido)*
- [x] **Modulação contínua (com estabilizador EMA `α ≈ 0.25`):**
  - Altura (Eixo Y) → Cutoff do filtro passa-baixa (grave/quente ↔ brilhante/aberto)
  - Abertura da mão (normalizada pelo tamanho da palma) → Intensidade / Volume
- [ ] **Pós-MVP (Modo Livre):** qualidade do acorde via **inclinação assimétrica da mão** (reta = Maior; inclinada p/ dentro = Menor; inclinada acentuada p/ fora + debounce maior = Diminuto, evitando disparos acidentais) + Ambiência (`Reverb`/`Delay`).

### Acessibilidade & Fallback
- [ ] Garantir uso confortável com **1 mão** (modo simplificado).
- [ ] Prever **interação por toque na tela** como alternativa à câmera (acessibilidade motora + confiabilidade na avaliação do SSC).

---

## 3. Motor de Síntese (`AVAudioEngine`)

Objetivo: **mais simples que Vital/Serum, porém genuinamente capaz e expressivo.**

- **Osciladores / Timbre:** síntese polifônica em tempo real (`AVAudioSourceNode`) com formas de onda básicas/misturáveis (ex.: senoidal, triângulo, dente-de-serra suave, quadrada) + detune leve para corpo.
- **Envelope (ADSR simplificado):** controle visual intuitivo de **Ataque** (suave ↔ percussivo) e **Cauda/Release** (curta ↔ longa).
- **Filtro:** passa-baixa (`Low-Pass`) com cutoff e ressonância moduláveis em tempo real pela Mão 2.
- **Ambiência:** `AVAudioUnitReverb` e/ou `AVAudioUnitDelay` dosados de forma musical.
- **Estabilidade de áudio:** suavização de parâmetros (*smoothing*) para evitar estalos (*clicks/pops*) nas trocas rápidas de gesto ou acorde.
