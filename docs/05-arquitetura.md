# 05 — Arquitetura do Sistema *(MVP & Evolução)*

> Documento técnico de referência para o desenvolvimento do **MVP** (entrega em **15–16/12**, Apple Developer Academy) e sua evolução até a submissão do **Swift Student Challenge**.

---

## 1. Visão Geral & Decisões de Projeto

- **Plataforma Primária (MVP):** **macOS** (webcam + mãos livres na mesa), estruturado como **SwiftUI Multiplatform** (`#if os(macOS)` / `#if os(iOS)` isolados na camada de captura/permissões) para manter compatibilidade direta com **iPadOS**.
- **Stack 100% Nativa (Offline):** `SwiftUI` + `AVFoundation` + `Vision` + `AVAudioEngine` (`AVAudioSourceNode`), sem dependências externas.
- **Idioma da Interface:** Inglês (alinhado ao Swift Student Challenge), com termos visuais e acessíveis para iniciantes.
- **Tonalidade & Lateralidade (MVP):** **C Major** (`C, Dm, Em, F, G, Am, Bdim`) como padrão, com botão de **inversão de mãos** (destro/canhoto).

---

## 2. Estrutura de Pastas do Código-Fonte *(Enxuta para o MVP)*

> Estrutura pensada para 1 pessoa entregar em **2 semanas** sem *over-engineering*: 4 pastas por responsabilidade. Submódulos (como filtro ou ring buffer em arquivos próprios) só são extraídos se um arquivo crescer além do necessário nas Ondas 2–3.

```text
[NomeDoApp]/
├── App/
│   └── SynthApp.swift
├── Capture/
│   ├── CameraSessionManager.swift      # AVCaptureSession espelhada (descarta frames atrasados)
│   └── HandGestureTracker.swift        # Vision (21 pts) + 7 acordes ergonômicos + altura/abertura
├── Audio/
│   ├── HarmonicField.swift             # Campo harmônico (C Major no MVP) + presets de timbre
│   └── PolySynthEngine.swift           # AVAudioSourceNode (osciladores, filtro, ganho, ring buffer)
└── UI/
    ├── SynthViewModel.swift            # @Observable coordenando gestos -> áudio -> UI
    ├── MainSynthView.swift             # Câmera sutil + esqueleto + forma de onda + HUD do acorde
    ├── SynthLabView.swift              # Painel/tela do synth: mixer de 4 formas de onda, presets e ajustes manuais
    └── ControlBarView.swift            # Seletor rápido de presets, acesso ao SynthLab e troca de mão
```

---

## 3. Fluxo de Dados & Concorrência (Real-Time Safety)

```mermaid
flowchart LR
    Cam["AVCaptureSession\n(Video Queue)"] --> Vis["VNDetectHumanHandPoseRequest\n(Vision Queue)"]
    Vis --> Gest["GestureInterpreter\n(Debounce + Normalização)"]
    Gest --> VM["SynthViewModel\n(@MainActor)"]
    VM -->|"Parâmetros atômicos\n(Acorde, Cutoff, Volume, Morph)"| Audio["AVAudioSourceNode\n(Real-Time Audio Thread)"]
    Audio -->|"Ring Buffer Lock-Free"| WaveUI["WaveformVisualizerView\n(60fps Canvas)"]
    Gest -->|"Landmarks 21 pts"| HandUI["HandOverlayView\n(Esqueleto + Guia)"]
```

### Regras de Thread-Safety
1. **Video / Vision Queue (Serial Background):** `alwaysDiscardsLateVideoFrames = true` evita acúmulo de latência caso a CPU atrase.
2. **Audio Render Thread (`AVAudioSourceNode`):** **nunca** aloca memória, **nunca** adquire *locks* bloqueantes e **nunca** despacha para a `MainActor`. Lê apenas estado atômico/copiado por valor e escreve amostras no `AudioVisualBuffer` de forma *lock-free*.
3. **MainActor (`SynthViewModel`):** recebe eventos já suavizados/debounced do `GestureInterpreter` e atualiza a UI a 30–60 Hz.

---

## 4. Mapeamento de Gestos & Música

### 4.1 Mão dos Acordes *(padrão: Esquerda; invertível na UI)*
- **Abordagem técnica:** `VNDetectHumanHandPoseRequest` (2D) + **geometria pura em Swift** sobre os 21 landmarks (`[T, I, M, R, P]`, sem modelo CoreML extra) + ***debounce* temporal de ~90 ms** para eliminar acordes fantasma durante transições de dedos.
- **Silêncio:** punho fechado (`[F, F, F, F, F]`) → *release* suave das vozes.
- **7 combinações ergonômicas no MVP (Campo Harmônico — C Major, tríades simples sem inversões/7ªs):**
  1. `[F, T, F, F, F]` Indicador → **I (C)**
  2. `[F, T, T, F, F]` Indicador + Médio → **ii (Dm)**
  3. `[F, T, T, T, F]` Indicador + Médio + Anelar → **iii (Em)**
  4. `[F, T, T, T, T]` 4 dedos sem polegar → **IV (F)**
  5. `[T, T, T, T, T]` 5 dedos (mão aberta) → **V (G)**
  6. `[T, F, F, F, F]` Polegar só ("Joinha") → **vi (Am)**
  7. `[T, T, F, F, F]` Polegar + Indicador ("L") → **vii° (Bdim)**
- **Escalabilidade para 12 notas (Incremento 1 — Modo Cromático Livre):** segue a mesma base (`1–5` naturais, `6 = Joinha`, `7 = L`, `8 = T+I+M`, `9 = T+I+M+A`) + 3 gestos icônicos sem forçar o anelar isolado:
  1. `[F, T, F, F, F]` Indicador → **C**
  2. `[F, T, T, F, F]` Indicador + Médio → **C#**
  3. `[F, T, T, T, F]` Indicador + Médio + Anelar → **D**
  4. `[F, T, T, T, T]` 4 dedos sem polegar → **D#**
  5. `[T, T, T, T, T]` 5 dedos (mão aberta) → **E**
  6. `[T, F, F, F, F]` Polegar só ("Joinha") → **F**
  7. `[T, T, F, F, F]` Polegar + Indicador ("L") → **F#**
  8. `[T, T, T, F, F]` Polegar + Indicador + Médio → **G**
  9. `[T, T, T, T, F]` Polegar + 3 dedos → **G#**
  10. `[T, F, F, F, T]` Polegar + Mindinho ("Hangloose") → **A**
  11. `[F, T, F, F, T]` Indicador + Mindinho ("Rock") → **A#**
  12. `[T, T, F, F, T]` Polegar + Indicador + Mindinho ("Homem-Aranha") → **B**

### 4.2 Mão dos Ajustes *(padrão: Direita; invertível na UI)*
- **Suavização contínua (EMA independente de FPS):** `α = 1 - exp(-dt / τ)` para manter a mesma suavidade física a **60fps** (ou 30fps se a webcam limitar) e eliminar micro-tremores do `Vision`.
- **Altura (eixo Y do `.middleMCP`, faixa útil `0.15...0.85` → `0...1`):** controla o `cutoff` do filtro passa-baixa em escala logarítmica (`200 Hz` a `12.000 Hz`) → **Brilho**.
- **Abertura da mão** (distância média das 5 pontas ao centro da palma, normalizada por `palmSize`): controla o ganho/amplitude com **piso de `0.15` até `1.0`** → **Intensidade / Volume** (o silêncio total `0.0` fica exclusivo para o punho fechado da Mão dos Acordes).

### 4.3 Estabilidade Visual, Captura 60fps & Tolerância a Perda
- **Captura:** seleciona formato **720p até 60fps** (com *fallback* automático para 30fps conforme a webcam).
- **Tolerância a 1 mão & desempate:** se a Mão dos Ajustes sair da câmera, mantém o último ajuste válido; se 2 mãos aparecerem com mesma `chirality`, desempata pela posição horizontal `X`.
- **Grace Period (~150 ms):** se a mão sumir por poucos quadros (ex.: borrão de movimento rápido), mantém o último acorde e o último esqueleto antes de iniciar o *fade out*.
- **Suavização dos Landmarks (EMA independente de FPS):** aplicada aos 21 pontos desenhados na tela para evitar tremor visual.

---

## 5. Motor de Síntese (`Audio/`)

```mermaid
flowchart LR
    V["VoiceAllocator\n(3-4 notas do acorde)"] --> Osc["OscillatorBank\n(Sine/Tri/Saw/Square Morph)"]
    Osc --> LPF["BiquadLowPassFilter\n(Cutoff = Altura Y)"]
    LPF --> Gain["Master Gain\n(Volume = Abertura da Mão)"]
    Gain --> Out["AVAudioEngine Output"]
    Gain --> Ring["AudioVisualBuffer"]
```

- **Mistura Contínua de Formas de Onda (Ensino de Síntese):** o usuário mistura pesos entre **Sine**, **Triangle**, **Sawtooth** e **Square** na barra de controle e vê imediatamente o formato da onda reagir no `WaveformVisualizerView`.
- **Parameter Smoothing:** `cutoff` e `gain` usam interpolação exponencial por amostra para eliminar *zipper noise* e estalos em movimentos rápidos.

---

## 6. Alinhamento com o Sequenciador (MVP & Incrementos)

| Fase | Ondas | Módulos / Entregável |
| :--- | :--- | :--- |
| **MVP (2 semanas)** | **Onda 1** | `CameraSessionManager`, `HandGestureTracker` (base Vision), `PolySynthEngine`, `HarmonicField` (presets) |
| **MVP (2 semanas)** | **Onda 2** | `HandGestureTracker` (7 acordes + brilho/volume), `HarmonicField` (C Major), filtro no `PolySynthEngine`, guia visual no `MainSynthView` |
| **MVP (2 semanas)** | **Onda 3** | Ring buffer no `PolySynthEngine`, visualização ao vivo (forma de onda + esqueleto) no `MainSynthView`, mixer de formas de onda e ajustes no `SynthLabView` / `ControlBarView` |
| **Incremento 1** | **Ondas 4–5** | Modo acessível 1 mão, Modo cromático livre (12 combinações), Escolha de tonalidade, Filtro/expressão avançada, Ambiência (`Reverb`/`Delay`) |
| **Incremento 2** | **Ondas 6–7** | Qualidade de acorde por gesto, Envelope visual (ADSR), Presets rápidos salvos, Sustentar acorde (*Hold*) |
