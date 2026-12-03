# 01 — Conceito & CBL

## 1. Engage

- **Big Idea:** Música
- **Essential Question:** *Como tornar a criação e a manipulação de sons acessíveis e intuitivas?*
- **Challenge:** *Promover a experimentação e a criação sonora de forma intuitiva e acessível para pessoas sem formação técnica ou musical.*

---

## 2. Investigate — Guiding Questions

### Usuário e Comportamento
- O que desperta em uma pessoa sem formação musical a vontade de criar ou manipular sons, e em quais contextos isso acontece?
- Como pessoas sem teoria musical percebem, descrevem e diferenciam propriedades do som (ritmo, altura, timbre, intensidade) no dia a dia?

### Processo e Infraestrutura
- Quais metáforas ou associações sensoriais (visuais, espaciais, corporais ou táteis) são mais naturais para leigos entenderem transformações sonoras?
- Quais barreiras de acessibilidade (sensoriais, motoras, cognitivas ou de linguagem) costumam excluir pessoas da criação sonora?

### Restrições e Viabilidade
- Quais princípios acústicos ou musicais (como ritmo, harmonia ou escalas) precisam ser respeitados para que combinações feitas por iniciantes soem coerentes e satisfatórias?
- O que faz uma experiência de exploração sonora ser percebida como "intuitiva" por alguém que nunca estudou música?
- Como pessoas sem formação técnica tentam criar ou brincar com sons hoje, e em quais etapas elas travam?
- Qual é o equilíbrio entre simplicidade inicial e liberdade criativa para que o usuário não se sinta nem sobrecarregado nem limitado demais?

### Impactos e Evidências
- Quais comportamentos ou evidências mostram que uma pessoa leiga realmente se sentiu confiante e autoral ao criar um som?
- Que benefícios emocionais, criativos ou educativos a experimentação sonora acessível gera para quem antes se considerava "sem dom para música"?

---

## 3. Persona — Guto

- **Idade:** 21 anos | **Profissão:** Arquiteto / Estudante de Arquitetura | **Local:** Fortaleza, CE
- **Comportamento:** Ouve música o tempo inteiro; nunca estudou música nem toca instrumentos; usa iPad/Mac para se divertir; gosta de atividades criativas; costuma batucar e cantarolar.
- **Necessidades:** Perceber como cada ação muda o som; conseguir resultados agradáveis rapidamente; se expressar de maneira criativa; aprender de forma lúdica e interativa.
- **Dores/Frustrações:** Sobrecarga cognitiva em apps de produção musical; já tentou brincar com som, mas "desafinou"; não vê opções que equilibrem simplicidade com liberdade criativa.
- **Medos/Receios:** Achar que precisa de "dom musical"; curva de aprendizado alta; medo de se frustrar e perder tempo.
- **Objetivos:** Experimentar e criar sons com sua personalidade; sentir confiança para se expressar por meio do som; descobrir que criar música pode ser leve, acessível e divertido.

---

## 4. Benchmark & Posicionamento

| Referência                             | Ponto forte                                       | Lacuna / Diferencial do projeto                                                                     |
| :------------------------------------- | :------------------------------------------------ | :-------------------------------------------------------------------------------------------------- |
| **GarageBand**                         | Estúdio completo para composição                  | Focado em produção/faixas; excesso de carga cognitiva para quem só quer brincar com som             |
| **Vital / Serum**                      | Motores de síntese extremamente capazes           | Parede de knobs, matrizes de modulação e jargões inacessíveis para iniciantes                       |
| **GestureSynth**                       | Sintetizador por gestos via câmera                | Gestos rígidos (inversões e 7ªs) sem apoio visual, ensino de síntese ou progressão para leigos       |
| **Chrome Music Lab / Patatap / Bloom** | Metáforas visuais intuitivas e entrada sem atrito | Pouco controle profundo sobre o timbre ou pouca liberdade harmônica progressiva                     |

---

## 5. Visão do Produto

- **Para:** pessoas sem formação musical (e curiosos por som)
- **cujo:** problema é travar diante da complexidade técnica ou de gestos pouco intuitivos ao tentar experimentar sons,
- **o:** `[Nome do App]` **é um:** sintetizador lúdico controlado por gestos
- **que:** torna a experimentação sonora e harmônica acessível, sensorial e envolvente.
- **Diferentemente da:** sobrecarga técnica de DAWs (GarageBand), de sintetizadores profissionais complexos (Vital/Serum) e de gestos rígidos com inversões e 7ªs sem apoio didático (como o GestureSynth),
- **o nosso produto:** combina gestos naturais com resposta visual imediata, oferecendo um modo simplificado por campo harmônico e um modo livre (12 notas + acordes maiores, menores e diminutos) sobre um motor de síntese real e expressivo.

---

## 6. Escopo — É / Não É / Faz / Não Faz

- **É:** Sintetizador lúdico controlado por gestos; experiência interativa offline (iPad/Mac); acessível para quem nunca estudou música; progressivo (do guiado ao livre).
- **NÃO É:** Uma DAW ou estúdio multitrack (GarageBand); um sintetizador cheio de menus e parâmetros técnicos (Serum/Vital); um curso de teoria musical; um brinquedo raso que só dispara samples fixos.
- **FAZ:** Rastreia gestos das mãos em tempo real; sintetiza acordes e texturas com motor real (forma de onda, filtro, envelope, ambiência); oferece modo campo harmônico e modo livre (12 notas: maior, menor, diminuto); modula expressão pelos gestos; dá feedback visual sincronizado.
- **NÃO FAZ:** Edição em linha do tempo / multitrack; matrizes complexas de modulação, múltiplos LFOs ou edição manual de wavetables; telas lotadas de knobs numéricos na entrada; não exige internet, conta ou hardware MIDI.

---

## 7. Funcionalidades Clusterizadas (16)

1. **Captura & Gestos:** Rastrear gestos das mãos em tempo real; modular filtro (brilho/ressonância) e expressão pelos gestos; sustentar acorde (Modo Hold/Sustain); oferecer modo acessível (1 mão ou fallback por toque).
2. **Harmonia & Modos Musicais:** Tocar no modo guiado (campo harmônico); alternar para modo livre (12 notas); mudar qualidade do acorde por gesto (maior, menor, diminuto); escolher a tonalidade / campo harmônico.
3. **Motor de Síntese & Timbre:** Misturar/alternar formas de onda; ajustar envelope de forma visual (ataque e cauda); adicionar ambiência e textura (reverb/delay/detune); trocar entre timbres de sintetizador; salvar ou alternar presets rápidos.
4. **Visualização & Experiência:** Visualizar reação gráfica em tempo real do som e do gesto; exibir guia visual rápido de gestos (onboarding leve); feedback tátil (hápticos) em dispositivos compatíveis.

---

## 8. Jornada Atual do Usuário (As-Is)

> **Objetivo:** Guto tenta expressar sua criatividade criando ou brincando com sons sem ter formação musical.

1. Está ouvindo música no Mac/iPad enquanto relaxa ou estuda e sente vontade de criar algo sonoro também.
2. Começa a batucar na mesa e cantarolar uma melodia, mas quer transformar aquilo em um som de verdade.
3. Procura no iPad/Mac algum app ou ferramenta acessível para "fazer música ou brincar com sintetizadores".
4. Abre um app de produção musical tradicional e se depara com dezenas de botões, trilhas e termos técnicos.
5. Fica perdido na interface sem saber o que cada controle faz e precisa buscar tutoriais pra entender o básico.
6. Tenta tocar notas aleatórias no teclado virtual, mas as combinações soam estranhas e "desafinadas".
7. Tenta usar apps mais simples de sons prontos, mas não sente que consegue alcançar uma ampla liberdade criativa.
8. Percebe que teria que investir horas estudando teoria musical e/ou ferramentas de produção.
9. Sente que "não tem o dom" e fica com medo de perder tempo sem conseguir nenhum resultado agradável.
10. **Desfecho:** Fecha o app frustrado, volta apenas a ouvir música e deixa de experimentar a criação sonora.

---

## 9. Sequenciador de Funcionalidades *(MVP & Incrementos)*

### MVP — Ondas 1 a 3 *(Prazo: 2 semanas — 01/12 a 15–16/12)*
- **Onda 1 (`5⏱️ | 6💰 | 6❤️`):** Rastrear gestos das mãos em tempo real; Trocar entre timbres de sintetizador.
- **Onda 2 (`5⏱️ | 9💰 | 9❤️`):** Tocar no modo de campo harmônico guiado; Modular brilho e intensidade do som com o movimento; Exibir guia visual rápido de gestos.
- **Onda 3 (`5⏱️ | 5💰 | 5❤️`):** Visualizar reação gráfica em tempo real do som e do gesto; Misturar/alternar formas de onda.

### Pós-MVP — Possíveis Funcionalidades Futuras
- **Incremento 1 (Ondas 4 e 5) — Acessibilidade, Liberdade Musical e Expressão:**
  - *Onda 4 (`4⏱️ | 5💰 | 5❤️`):* Oferecer modo acessível, com uso com uma mão só; Alternar para modo cromático livre; Escolher a tonalidade.
  - *Onda 5 (`4⏱️ | 4💰 | 6❤️`):* Modular filtro e expressão pelos gestos; Adicionar ambiência e textura.
- **Incremento 2 (Ondas 6 e 7) — Controle Avançado e Personalização:**
  - *Onda 6 (`5⏱️ | 4💰 | 4❤️`):* Mudar qualidade do acorde por gesto; Ajustar envelope de forma visual.
  - *Onda 7 (`2⏱️ | 4💰 | 5❤️`):* Salvar ou alternar presets rápidos de timbre; Sustentar acorde.

---

## 10. Canvas MVP

| Bloco | Resposta |
| :--- | :--- |
| **1. Proposta do MVP** | Validar se pessoas sem formação musical conseguem criar sons harmônicos e aprender síntese por gestos no Mac/iPad sem frustração. |
| **2. Personas segmentadas** | **Guto** (21, Estudante de Arquitetura); pessoas criativas sem formação musical que ouvem música e batucam/cantarolam; usuários de Mac/iPad (uso offline). |
| **3. Jornadas** | Guto tenta criar sons hoje e trava com DAWs complexas e medo de desafinar. O MVP atende do primeiro contato (guia rápido) até tocar acordes harmônicos e explorar formas de onda com feedback visual. |
| **4. Funcionalidades** | Rastrear gestos das mãos em tempo real; Trocar entre timbres de sintetizador; Tocar no modo de campo harmônico guiado; Modular brilho e intensidade do som com o movimento; Exibir guia visual rápido de gestos; Visualizar reação gráfica em tempo real do som e do gesto; Misturar/alternar formas de onda. |
| **5. Resultado esperado** | 80%+ dos usuários de teste tocam o primeiro acorde em menos de 1 minuto; sessões médias de ≥ 3 minutos explorando formas de onda e gestos; nota ≥ 4/5 em intuitividade e confiança criativa sem sobrecarga. |
| **6. Métricas de validação** | Tempo até o 1º som harmônico (teste de usabilidade); duração da sessão e trocas de timbre/forma de onda; questionário pós-uso (facilidade, diversão e ausência de frustração). |
| **7. Custo & cronograma** | **2 semanas** (01/12 a 15–16/12); **1 dev** (aluno Apple Developer Academy); **R$ 0,00** de custo financeiro direto (Mac/iPad próprios, Xcode, SwiftUI, Vision e AVAudioEngine). |
