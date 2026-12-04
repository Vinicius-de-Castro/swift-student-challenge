# 03 — Devlog & Decisões

> Registro enxuto de experimentos, travas e decisões reais ao longo do projeto.

---

## 01/12/2026 — Definição de conceito e estrutura de documentação

- **Contexto:** Conclusão das etapas do do Engage e Investigate.
- **Decisões tomadas:**
  - **Não competir com DAWs (GarageBand):** foco em brincar e manipular som ao vivo, não em compor/gravar faixas.
  - **Gestos melhores que o GestureSynth:** evitar códigos arbitrários de contagem de dedos com teoria musical escondida; dividir papéis em **Mão 1 (notas: 7 no campo harmônico ↔ 12 no modo livre)** e **Mão 2 (acordes Maior/Menor/Diminuto + expressão do synth)**.
  - **Motor capaz sem virar Vital/Serum:** síntese polifônica real (formas de onda, filtro, envelope, ambiência), traduzida de forma visual e gestual.
  - **Documentação enxuta no repo:** abandonei o FigJam e o Confluence para manter a documentação viva, visível no GitHub e local-first.
- **Próximo passo:** Fechar a hipótese principal de gestos e construir o spike técnico (`Vision` + `AVAudioEngine`).

## 02/12/2026 — Arquitetura do Sistema, Gestos Ergonômicos e Escopo do MVP

- **Contexto:** Conclusão da revisão técnica, definição de escopo (MVP = Ondas 1 a 3 até **15–16/12**), Canvas MVP e especificação da arquitetura ([05 — Arquitetura do Sistema](05-arquitetura.md)).
- **Decisões tomadas:**
  - **Alvo & formato:** foco inicial em **macOS** (webcam + mãos livres), mantendo estrutura **SwiftUI Multiplatform** compatível com **iPadOS**, interface em inglês, tom padrão **C Major** e inversão de mãos (destro/canhoto).
  - **Vision 2D em vez de 3D:** `VNDetectHumanHandPoseRequest` (2D, 720p mirando até 60fps com *fallback* para 30fps) entrega menor latência e menos *jitter* que a request 3D em webcam RGB comum.
  - **Geometria pura em vez de CoreML extra:** classificar os 21 landmarks via matemática normalizada (`[T, I, M, R, P]`) é mais rápido, calibrável e leve (0 KB extras) que treinar outro modelo.
  - **Sistema ergonômico de 7/12 gestos (tríades simples, sem inversões/7ªs):** Mão Esquerda (Acordes) usa `0` (punho = silêncio), `1–5` naturais (`5 = mão aberta`), `6 = Joinha`, `7 = L` no MVP, escalando para `12` no Pós-MVP (`T+I+M`, `T+I+M+A`, `Hangloose`, `Rock`, `Homem-Aranha`).
  - **Mão Direita (Ajustes):** altura `Y` (`.middleMCP`, escala logarítmica) controla o brilho do filtro; abertura normalizada controla o volume com piso de `0.15` (silêncio total exclusivo do punho da Mão dos Acordes).
  - **Estabilidade:** *debounce* de ~90 ms para acordes, *grace period* de ~150 ms contra oclusão, suavização EMA independente de FPS (`dt`) e *real-time safety* no `AVAudioSourceNode` (sem locks/alocações).
  - **Pós-MVP (Modo Livre):** qualidade do acorde via **inclinação assimétrica da mão de ajuste** (reta = Maior; inclinada p/ dentro = Menor; inclinada acentuada p/ fora + debounce maior = Diminuto, evitando disparos acidentais).
- **Próximo passo:** Aprofundar o entendimento do motor DSP (`AVAudioSourceNode`), concorrência/*ring buffer* e iniciar a **Onda 1**.

## 03–04/12/2026 — Início da Onda 1: Projeto Xcode e Captura de Câmera

- **Contexto:** Criação do projeto Xcode (`SwiftStudentSynth`, nome temporário) e implementação da camada inicial de captura de vídeo em tempo real.
- **Implementado:**
  - **`CameraSessionManager` (`Capture/`):** gerenciamento de autorização de câmera, sessão `AVCaptureSession` em `720p` (`32BGRA`), descarte de frames atrasados (`alwaysDiscardsLateVideoFrames = true`), saída espelhada, seleção de dispositivo compatível com macOS/iOS e callback `onFrame` para o futuro pipeline de `Vision`.
  - **`CameraPreviewView` e `Preview` (`UI/`):** preview espelhado via `AVCaptureVideoPreviewLayer` (`NSViewRepresentable`) integrado ao `ContentView`.
- **Próximo passo:** Implementar `HandGestureTracker` (`Vision` 2D com os 21 landmarks) e iniciar o motor de síntese (`PolySynthEngine` + `HarmonicField`).