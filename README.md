<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI Slider 4D Logo" width="280">
</p>

<h1 align="center">FluiSlider4D</h1>

<p align="center">
  <strong>Componente moderno de controle deslizante (Slider e Range Slider) para Delphi VCL inspirado no Shadcnblocks Slider, com renderização GDI+ anti-aliased, orientação horizontal/vertical, intervalo duplo, tooltip flutuante e acessibilidade completa por teclado.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 📸 Demonstração

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração Interativa FluiSlider4D" width="850">
</p>

---

## 🌟 Destaques e Recursos

- 🎚️ **Modo Único e Intervalo Duplo (`TFluiSliderMode`):** Suporte nativo a valor único (`slmSingle`) e seleção de faixa com dois thumbs independentes (`slmRange` com `RangeMin` e `RangeMax`), impedindo cruzamento, destacando a faixa ativa e movendo o thumb mais próximo ao clicar no trilho.
- ↕️ **Orientação Horizontal e Vertical (`TFluiSliderOrientation`):** Alterne livremente entre `sloHorizontal` (filtros, volumes, controles de precisão) e `sloVertical` (equalizadores, mixers e painéis técnicos).
- 💬 **Tooltip Flutuante GDI+ (`TFluiSliderTooltipMode`):** Balão escuro em Zinc-900 (`#18181B`) com seta indicadora acima (ou ao lado) do thumb ativo, exibindo o valor formatado com prefixo/sufixo (`R$ 250`, `65%`) nos modos `stmNever`, `stmOnHoverDrag` ou `stmAlways`, com proteção contra corte nas bordas e colisão entre thumbs.
- 🎨 **Personalização Visual Completa:** 3 formatos de thumb (`stsCircle`, `stsRoundedSquare`, `stsPill`), gradiente linear opcional (`UseGradient`, `FillColor`, `FillColorEnd`), borda configurável (`ThumbBorderColor`, `ThumbBorderWidth`), sombra de elevação (`ShowThumbShadow`), anel de foco (`ShowFocusRing`, `FocusRingColor`) e estado `Disabled`.
- 📏 **Escala, Marcações e Rótulos:** Controle preciso de `Min`, `Max`, `Step` e `SnapToStep`, marcações periódicas (`ShowTicks`, `TickInterval`), rótulos de marcação (`ShowTickLabels`), extremos (`ShowMinMaxLabels`), cabeçalho com `Title` e valor (`ShowHeaderValue`), além de `ValuePrefix`, `ValueSuffix` e `DecimalPlaces`.
- ⌨️ **Interação e Acessibilidade:** Arraste fluido por mouse, clique direto no trilho, roda do mouse (`±Step`), setas do teclado (`Left`/`Right`/`Up`/`Down`), `PageUp`/`PageDown` (`±10*Step`), `Home`/`End` (`Min`/`Max`) e alternância entre os thumbs no modo `slmRange` via `Space` ou `Tab`.
- 🧩 **Pure VCL + GDI+:** Zero dependências externas, renderização em buffer offscreen `pf32bit` livre de flicker (`DoubleBuffered := True`) e liberação determinística de todos os recursos GDI+.

---

## 📦 Instalação

1. Abra o Delphi IDE (compatível do Delphi XE ao Delphi 12 Athens).
2. Abra o pacote `FluiSlider4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiSlider4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiSlider`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione a pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiSlider4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### ⚙️ Modo, Orientação e Escala

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Mode` | `TFluiSliderMode` | `slmSingle` | Modo de operação: valor único (`slmSingle`) ou intervalo duplo (`slmRange`). |
| `Orientation` | `TFluiSliderOrientation` | `sloHorizontal` | Orientação do trilho (`sloHorizontal` ou `sloVertical`). |
| `Min` | `Double` | `0` | Valor mínimo permitido na escala. |
| `Max` | `Double` | `100` | Valor máximo permitido na escala. |
| `Value` | `Double` | `50` | Valor atual selecionado no modo `slmSingle`. |
| `RangeMin` | `Double` | `25` | Limite inferior selecionado no modo `slmRange`. |
| `RangeMax` | `Double` | `75` | Limite superior selecionado no modo `slmRange`. |
| `Step` | `Double` | `1` | Incremento de ajuste ao arrastar, rolar ou usar teclas. |
| `SnapToStep` | `Boolean` | `True` | Ajusta automaticamente os valores ao múltiplo mais próximo de `Step`. |

---

### 🎨 Aparência, Cores e Formatos

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `TrackHeight` | `Integer` | `6` | Espessura do trilho arredondado em pixels (`2` a `24`). |
| `ThumbSize` | `Integer` | `18` | Diâmetro/tamanho base do thumb em pixels (`10` a `36`). |
| `ThumbShape` | `TFluiSliderThumbShape` | `stsCircle` | Formato do thumb (`stsCircle`, `stsRoundedSquare`, `stsPill`). |
| `TrackColor` | `TColor` | `$00E7E4E4` | Cor de fundo do trilho inativo (Zinc-200 `#E4E4E7`). |
| `FillColor` | `TColor` | `$00EB6325` | Cor da faixa ativa (Blue-600 `#2563EB`). |
| `FillColorEnd` | `TColor` | `$00ED3A7C` | Cor final do gradiente quando `UseGradient = True` (Violet-600 `#7C3AED`). |
| `UseGradient` | `Boolean` | `False` | Preenche a faixa ativa com gradiente linear entre `FillColor` e `FillColorEnd`. |
| `ThumbColor` | `TColor` | `clWhite` | Cor interna de preenchimento do thumb. |
| `ThumbBorderColor` | `TColor` | `$00EB6325` | Cor da borda do thumb. |
| `ThumbBorderWidth` | `Single` | `2.0` | Espessura da borda do thumb em pixels (`0.0` a `6.0`). |
| `FocusRingColor` | `TColor` | `$00EB6325` | Cor do halo translúcido de foco, hover e arraste. |
| `ShowFocusRing` | `Boolean` | `True` | Exibe o anel de destaque ao focar, passar o mouse ou arrastar o thumb. |
| `ShowThumbShadow` | `Boolean` | `True` | Exibe sombra suave de elevação sob o thumb. |

---

### 🏷️ Marcações, Rótulos e Tooltip

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `ShowTicks` | `Boolean` | `False` | Desenha marcações sutis ao longo da escala conforme `TickInterval`. |
| `TickInterval` | `Double` | `20` | Intervalo numérico entre cada marcação da escala. |
| `ShowTickLabels` | `Boolean` | `False` | Exibe os valores formatados junto às marcações. |
| `ShowMinMaxLabels` | `Boolean` | `False` | Exibe os rótulos de `Min` e `Max` nas extremidades do trilho. |
| `Title` | `string` | `''` | Título exibido no cabeçalho (horizontal) ou rodapé (vertical). |
| `ValuePrefix` | `string` | `''` | Prefixo aplicado à formatação dos valores (ex.: `'R$ '`). |
| `ValueSuffix` | `string` | `''` | Sufixo aplicado à formatação dos valores (ex.: `'%'`, `' dB'`). |
| `DecimalPlaces` | `Integer` | `0` | Casas decimais exibidas na formatação (`0` a `4`). |
| `ShowHeaderValue` | `Boolean` | `True` | Exibe o valor atual (ou intervalo) no cabeçalho/topo do controle. |
| `TooltipMode` | `TFluiSliderTooltipMode` | `stmOnHoverDrag` | Comportamento do balão flutuante (`stmNever`, `stmOnHoverDrag`, `stmAlways`). |
| `LabelFont` | `TFont` | `Google Sans, 8, Zinc-500` | Fonte utilizada nos rótulos de escala e extremos. |

---

### ⚡ Eventos e Métodos Públicos

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `OnChange` | `TNotifyEvent` | Disparado sempre que `Value`, `RangeMin` ou `RangeMax` muda. |
| `OnRangeChange` | `procedure(Sender: TObject; ARangeMin, ARangeMax: Double)` | Disparado no modo `slmRange` informando o intervalo atualizado. |
| `OnDragStart` | `TNotifyEvent` | Disparado no início da interação por arraste/clique no trilho. |
| `OnDragEnd` | `TNotifyEvent` | Disparado ao finalizar o arraste do thumb. |
| `SetRange` | `procedure SetRange(const AMinVal, AMaxVal: Double);` | Define `RangeMin` e `RangeMax` atomicamente em uma única operação. |
| `FormatValue` | `function FormatValue(const AValue: Double): string;` | Formata um valor numérico usando `ValuePrefix`, `DecimalPlaces` e `ValueSuffix`. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  TFluiSliderMode = (
    slmSingle,         // Controle deslizante de valor único
    slmRange           // Controle de intervalo duplo (RangeMin..RangeMax)
  );

  TFluiSliderOrientation = (
    sloHorizontal,     // Trilho horizontal da esquerda para a direita
    sloVertical        // Trilho vertical de baixo para cima
  );

  TFluiSliderThumbShape = (
    stsCircle,         // Thumb circular clássico
    stsRoundedSquare,  // Thumb quadrado com cantos arredondados
    stsPill            // Thumb em formato de pílula perpendicular ao trilho
  );

  TFluiSliderTooltipMode = (
    stmNever,          // Nunca exibe tooltip flutuante
    stmOnHoverDrag,    // Exibe apenas ao passar o mouse ou arrastar
    stmAlways          // Mantém o tooltip sempre visível sobre o(s) thumb(s)
  );

  TFluiSliderRangeChangeEvent = procedure(Sender: TObject;
    ARangeMin, ARangeMax: Double) of object;
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiSlider4D, Vcl.Graphics;

procedure TFormFiltros.ConfigurarSliders;
var
  SlPreco: TFluiSlider;
  SlVolume: TFluiSlider;
begin
  // 1. Filtro de Preço com Intervalo Duplo
  SlPreco := TFluiSlider.Create(Self);
  SlPreco.Parent := Self;
  SlPreco.SetBounds(24, 24, 420, 62);
  SlPreco.Mode := slmRange;
  SlPreco.Min := 0;
  SlPreco.Max := 1000;
  SlPreco.Step := 10;
  SlPreco.SetRange(150, 750);
  SlPreco.FillColor := FLUI_ZINC_900;
  SlPreco.ThumbBorderColor := FLUI_ZINC_900;
  SlPreco.Title := 'Faixa de Preço';
  SlPreco.ValuePrefix := 'R$ ';
  SlPreco.ShowMinMaxLabels := True;
  SlPreco.OnRangeChange := PrecoRangeChange;

  // 2. Controle Vertical com Gradiente e Thumb Pílula
  SlVolume := TFluiSlider.Create(Self);
  SlVolume.Parent := Self;
  SlVolume.SetBounds(24, 108, 96, 172);
  SlVolume.Orientation := sloVertical;
  SlVolume.ThumbShape := stsPill;
  SlVolume.UseGradient := True;
  SlVolume.FillColor := FLUI_BLUE_600;
  SlVolume.FillColorEnd := FLUI_CYAN;
  SlVolume.Title := 'Master';
  SlVolume.ValueSuffix := '%';
  SlVolume.Value := 75;
end;
```

---

## 🖥️ Projeto Demo

O repositório inclui um projeto demonstrativo interativo completo em [`demo/`](demo/) seguindo o padrão visual oficial **FLUI**:

- **Painel lateral (`Configurações | Props`):** Controles ao vivo para `Mode`, `Orientation`, `Min`/`Max`/`Step`, `TrackHeight`, `ThumbSize`, `ThumbShape`, `TooltipMode`, `ShowTicks`, `ShowTickLabels`, `ShowMinMaxLabels`, `ShowHeaderValue`, `UseGradient`, `ShowFocusRing`, `ShowThumbShadow`, `Enabled`, cores (`Track`, `Fill`, `FillEnd`, `Thumb`, `ThumbBorder`), título e prefixo/sufixo.
- **Painel de Pré-visualização (`#F8F8F8`):** Card de pré-visualização ao vivo com log de eventos em tempo real, card de variantes horizontais (Filtro de Preço em intervalo duplo `R$ 150 – R$ 750`, Escala com marcações, Volume com gradiente e tooltip fixo, e estado Desabilitado) e card de equalizador vertical com 4 bandas (`Grave`, `Médio`, `Agudo` e `Master`).
- **Identidade Visual FLUI:** Logo oficial (`assets/FLUI-logo.png`) embutida como recurso `RCDATA` (`FLUI_LOGO`) e tipografia **Google Sans** carregada em runtime via `AddFontResourceEx`.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiSlider4D.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiSlider4D.dpk
brcc32 demo\DemoSlider.rc
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoSlider.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível do Delphi XE ao Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32 -H+ -W+` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
