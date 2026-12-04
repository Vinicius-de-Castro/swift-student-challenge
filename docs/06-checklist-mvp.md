# 06 — Checklist do MVP *(Entrega: 15–16/12)*

> Acompanhamento operacional enxuto das **Ondas 1 a 3**, baseado em [05 — Arquitetura do Sistema](05-arquitetura.md).

---

## Onda 1 — Base Técnica *(Câmera + Vision + Áudio Polifônico)*
- [x] Criar projeto Xcode (`SwiftStudentSynth`) e organizar `App/`, `Capture/` e `UI/`
- [x] Implementar `CameraSessionManager` (`AVCaptureSession` 720p, espelhada, descarte de frames atrasados, callback `onFrame`)
- [x] Integrar preview espelhado da câmera na UI (`CameraPreviewView`)
- [ ] Implementar `HandGestureTracker` (`VNDetectHumanHandPoseRequest` 2D, extração dos 21 landmarks, separação por lateralidade + desempate por eixo `X`)
- [ ] Implementar `HarmonicField` (tríades simples de **C Major**: `C, Dm, Em, F, G, Am, Bdim` + presets iniciais de timbre)
- [ ] Implementar `PolySynthEngine` base (`AVAudioSourceNode` *real-time safe*, polifonia de 3–4 vozes, ataque/release suaves sem estalos)
- [ ] **Marco da Onda 1:** abrir o app, mostrar a mão na câmera e ouvir som polifônico em tempo real

---

## Onda 2 — Gestos Ergonômicos + Filtro Expressivo + Guia Visual
- [ ] Implementar classificação geométrica dos **7 acordes ergonômicos** (`[T, I, M, R, P]`) + punho fechado = silêncio
- [ ] Adicionar *debounce* temporal (~90 ms) para trocas de acorde e *grace period* (~150 ms) contra perda momentânea da mão
- [ ] Implementar leitura contínua da Mão dos Ajustes com suavização EMA independente de FPS (`dt`):
  - [ ] Altura (`Y` do `.middleMCP`, faixa `0.15...0.85`) → *cutoff* logarítmico (`200 Hz`–`12 kHz`)
  - [ ] Abertura normalizada da mão → volume/ganho com piso `0.15`–`1.0`
- [ ] Adicionar filtro passa-baixa (`BiquadLowPassFilter`) e *parameter smoothing* por amostra no `PolySynthEngine`
- [ ] Criar `SynthViewModel` (`@Observable` / `@MainActor`) conectando `Capture/` → `Audio/` → `UI/`
- [ ] Criar `MainSynthView` com HUD do acorde atual e guia visual simples dos 7 gestos
- [ ] Adicionar testes unitários para lógica pura (`HarmonicField` e classificador geométrico de gestos)
- [ ] **Marco da Onda 2:** tocar progressões em C Major com uma mão e modular brilho/volume com a outra sem estalos nem acordes fantasma

---

## Onda 3 — Visualização ao Vivo + SynthLab + Polimento MVP
- [ ] Adicionar *ring buffer* lock-free no `PolySynthEngine` para expor amostras de áudio à UI
- [ ] Implementar visualização de forma de onda ao vivo (60fps `Canvas`) no `MainSynthView`
- [ ] Implementar overlay do esqueleto das mãos (21 landmarks suavizados com EMA) sobre a câmera sutil
- [ ] Implementar mistura contínua de formas de onda (**Sine**, **Triangle**, **Sawtooth**, **Square**) no `PolySynthEngine`
- [ ] Criar `SynthLabView` (mixer de 4 formas de onda, presets e ajustes manuais)
- [ ] Criar `ControlBarView` (seletor rápido de presets, acesso ao `SynthLab` e botão de **inversão de mãos** destro/canhoto)
- [ ] Revisar textos da interface em **inglês** (alinhado ao Swift Student Challenge)
- [ ] Testar com pelo menos 1–2 pessoas sem formação musical e registrar aprendizados em [04 — Testes com Usuários](04-testes-usuarios.md)
- [ ] **Marco da Onda 3 (MVP pronto):** fluxo completo estável, expressivo e apresentável para 15–16/12
