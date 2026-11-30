## Fonts

My everyday fonts, packaged as a Nix flake.

<details>
<summary><strong>black-sugar-plum-candy</strong> — Black Sugar Plum Candy (黑糖话梅)</summary>

- **Version**: 1.000
- **Styles**: Bold
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/lxgw/BlackSugarPlumCandy
- **Nix**: [`pkgs/black-sugar-plum-candy.nix`](pkgs/black-sugar-plum-candy.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Black Sugar Plum Candy` | en | 200 | Bold |
| `黑糖话梅` | zh-CN | 200 | Bold |

Only this one cut is published. The name table version is 1.000, dated 2026-06-29, and the file is pinned to commit `b1623f84` because the repository has no release tags. The Chinese subfamily string says Regular, but the weight is Bold. The glyphs mostly follow Japanese forms, and the OpenType features were stripped.

</details>
<details>
<summary><strong>dank-mono</strong> — Dank Mono</summary>

- **Version**: 1.000
- **Styles**: Bold, Italic, Regular
- **Format**: OpenType (`.otf`)
- **Licence**: unfree
- **Nix**: [`pkgs/dank-mono.nix`](pkgs/dank-mono.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Dank Mono` | en | 200 | Bold |
| `Dank Mono` | en | 80 | Italic |
| `Dank Mono` | en | 80 | Regular |

</details>
<details>
<summary><strong>harmonyos-sans</strong> — HarmonyOS Sans (鸿蒙字体)</summary>

- **Version**: 1.0.0
- **Styles**: Thin, Light, Regular, Medium, Bold, Black — Latin and Condensed also have italics
- **Format**: TrueType (`.ttf`)
- **Licence**: unfree — Huawei's HarmonyOS Sans agreement. Unmodified copies may be bundled with software, not sold or redistributed on their own, and the font files may not be modified. The GPL file in the mirror repository is not the font licence.
- **Homepage**: https://github.com/huawei-fonts/HarmonyOS-Sans
- **Nix**: [`pkgs/harmonyos-sans.nix`](pkgs/harmonyos-sans.nix)

The mirror has no release tags. This packages the 2021-06-02 files pinned to commit `33ab3b81`, so the daily updater leaves it alone. The licence text is installed under `share/licenses/harmonyos-sans/`.

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `HarmonyOS Sans` | en | 45 | Thin |
| `HarmonyOS Sans` | en | 50 | Light |
| `HarmonyOS Sans` | en | 80 | Regular |
| `HarmonyOS Sans` | en | 80 | Italic |
| `HarmonyOS Sans` | en | 100 | Medium |
| `HarmonyOS Sans` | en | 200 | Bold |
| `HarmonyOS Sans` | en | 210 | Black |
| `HarmonyOS Sans SC` | en / zh-CN | 80 | Regular |
| `HarmonyOS Sans TC` | en / zh-TW | 80 | Regular |
| `HarmonyOS Sans Condensed` | en | 80 | Regular |
| `HarmonyOS Sans Naskh Arabic` | en | 80 | Regular |
| `HarmonyOS Sans Naskh Arabic UI` | en | 80 | Regular |

SC, TC, Condensed, and both Arabic families repeat the same six weights. Condensed also has italics. Thin is usWeightClass 250, which lands between ExtraLight and Light. Older software sees the non-Regular cuts as separate families, such as `HarmonyOS Sans Thin`.

</details>
<details>
<summary><strong>helix-mono</strong> — Helix Mono</summary>

- **Version**: 1.0
- **Styles**: ExtraLight, Light, Regular, Medium, SemiBold, Bold — with italics
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/HelixDB/helix-mono
- **Nix**: [`pkgs/helix-mono.nix`](pkgs/helix-mono.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Helix Mono` | en | 40 | ExtraLight |
| `Helix Mono` | en | 40 | ExtraLight Italic |
| `Helix Mono` | en | 50 | Light |
| `Helix Mono` | en | 50 | Light Italic |
| `Helix Mono` | en | 80 | Regular |
| `Helix Mono` | en | 80 | Italic |
| `Helix Mono` | en | 100 | Medium |
| `Helix Mono` | en | 100 | Medium Italic |
| `Helix Mono` | en | 180 | SemiBold |
| `Helix Mono` | en | 180 | SemiBold Italic |
| `Helix Mono` | en | 200 | Bold |
| `Helix Mono` | en | 200 | Bold Italic |

It is JetBrains Mono NL 2.304 with HelixDB's own glyph edits. The release also contains WOFF2 files; those are for the web and are not installed. Older software sees the non-Regular cuts as separate families, such as `Helix Mono ExtraLight`.

</details>
<details>
<summary><strong>kose-font</strong> — Xiaolai (小赖字体)</summary>

- **Version**: 3.126
- **Styles**: Regular — in both proportional and Mono
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/lxgw/kose-font
- **Nix**: [`pkgs/kose-font.nix`](pkgs/kose-font.nix)

Proportional family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Xiaolai` | en | 80 | Regular |
| `小赖字体` | zh-CN | 80 | Regular |
| `小賴字體` | zh-TW | 80 | Regular |
| `シャオライ` | ja | 80 | Regular |

Mono family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Xiaolai Mono` | en | 80 | Regular |
| `小赖字体等宽` | zh-CN | 80 | Regular |
| `小賴字體等寬` | zh-TW | 80 | Regular |
| `シャオライ等幅` | ja | 80 | Regular |

There is no other weight. Upstream froze the Japanese cut, still named Kose, in the repository and does not publish it in the release, so it is not packaged.

</details>
<details>
<summary><strong>lxgw-wenkai</strong> — LXGW WenKai (霞鹜文楷)</summary>

- **Version**: 1.530
- **Styles**: Light, Regular, Medium — in both proportional and Mono
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/lxgw/LxgwWenKai
- **Nix**: [`pkgs/lxgw-wenkai.nix`](pkgs/lxgw-wenkai.nix)

Proportional family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `LXGW WenKai` | en / zh-TW / zh-CN | 80 | Regular |
| `LXGW WenKai Light` | en / zh-TW / zh-CN | 50 | Light |
| `LXGW WenKai Medium` | en / zh-TW / zh-CN | 100 | Medium |

Mono family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `LXGW WenKai Mono` | en / zh-TW / zh-CN | 80 | Regular |
| `LXGW WenKai Mono Light` | en / zh-TW / zh-CN | 50 | Light |
| `LXGW WenKai Mono Medium` | en / zh-TW / zh-CN | 100 | Medium |

There is no Bold weight; a bold request falls back to Medium.

</details>
<details>
<summary><strong>lxgw-wenkai-tc</strong> — LXGW WenKai TC (霞鹜文楷 TC)</summary>

- **Version**: 1.530
- **Styles**: Light, Regular, Medium — in both proportional and Mono
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/lxgw/LxgwWenKaiTC
- **Nix**: [`pkgs/lxgw-wenkai-tc.nix`](pkgs/lxgw-wenkai-tc.nix)

Proportional family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `LXGW WenKai TC` | en / zh-TW / zh-CN | 80 | Regular |
| `LXGW WenKai TC Light` | en / zh-TW / zh-CN | 50 | Light |
| `LXGW WenKai TC Medium` | en / zh-TW / zh-CN | 100 | Medium |

Mono family:

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `LXGW WenKai Mono TC` | en / zh-TW / zh-CN | 80 | Regular |
| `LXGW WenKai Mono TC Light` | en / zh-TW / zh-CN | 50 | Light |
| `LXGW WenKai Mono TC Medium` | en / zh-TW / zh-CN | 100 | Medium |

There is no Bold weight; a bold request falls back to Medium.

</details>
<details>
<summary><strong>monolisa</strong> — MonoLisa</summary>

- **Version**: 2.015
- **Styles**: Light, Regular, Medium, SemiBold, Bold — with italics
- **Format**: TrueType (`.ttf`)
- **Licence**: unfree
- **Homepage**: https://www.monolisa.dev
- **Nix**: [`pkgs/monolisa.nix`](pkgs/monolisa.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `MonoLisa` | en | 80 | Regular |
| `MonoLisa` | en | 80 | Italic |
| `MonoLisa Light` | en | 50 | Light |
| `MonoLisa Light` | en | 50 | Light Italic |
| `MonoLisa Medium` | en | 100 | Medium |
| `MonoLisa Medium` | en | 100 | Medium Italic |
| `MonoLisa SemiBold` | en | 180 | SemiBold |
| `MonoLisa SemiBold` | en | 180 | SemiBold Italic |
| `MonoLisa` | en | 200 | Bold |
| `MonoLisa` | en | 200 | Bold Italic |

</details>
<details>
<summary><strong>ndot-55</strong> — Ndot-55</summary>

- **Version**: unstable-2025-04-27
- **Styles**: Regular — in both a proportional and a caps-only cut
- **Format**: OpenType (`.otf`), two files
- **Licence**: unfree — Nothing brand material only; the name table forbids sharing and modification
- **Homepage**: https://github.com/xeji01/nothingfont
- **Nix**: [`pkgs/ndot-55.nix`](pkgs/ndot-55.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Ndot 55` | en | 80 | Regular |
| `Ndot55Caps` | en | 80 | Regular |

Upstream publishes no tags or releases, so the package pins the commit that last touched the files and carries a hand-written `unstable-` version. The two cuts register their family names differently — `Ndot 55` with a space, `Ndot55Caps` without — and the caps cut maps the lowercase codepoints onto uppercase glyphs, so text set in it comes out in capitals. It is also the only cut with Cyrillic coverage (ru, uk, bg, sr, be), which the proportional cut lacks.

</details>
<details>
<summary><strong>ndot-57</strong> — Ndot-57</summary>

- **Version**: unstable-2025-04-27
- **Styles**: Regular — in both a proportional and a caps-only cut
- **Format**: OpenType (`.otf`), two files
- **Licence**: unfree — Nothing brand material only; the name table forbids sharing and modification
- **Homepage**: https://github.com/xeji01/nothingfont
- **Nix**: [`pkgs/ndot-57.nix`](pkgs/ndot-57.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Ndot 57` | en | 80 | Regular |
| `Ndot57Caps` | en | 80 | Regular |

Same source and the same two cuts as `ndot-55`, packaged the same way. The difference sits in the glyphs: the dots keep their 100-unit size but close up on the vertical axis, on a 100-unit pitch against 150 in Ndot-55, and the x-height drops from 550 to 500 units. That is the "tighter dots" the upstream README describes, and it is why the 57 cut reads as the denser one at small sizes. Coverage is otherwise identical — the same 220 codepoints in the proportional cut, the same Cyrillic block in the caps cut.

</details>
<details>
<summary><strong>obel-mono</strong> — Obel Mono</summary>

- **Version**: 1.004
- **Styles**: Thin, ExtraLight, Light, Regular, Medium, SemiBold, Bold, ExtraBold, Black — with italics, and a Masked cut of the same
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://typographic.systems/obel-mono
- **Nix**: [`pkgs/obel-mono.nix`](pkgs/obel-mono.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Obel Mono` | en | 0 | Thin |
| `Obel Mono` | en | 40 | ExtraLight |
| `Obel Mono` | en | 50 | Light |
| `Obel Mono` | en | 80 | Regular |
| `Obel Mono` | en | 100 | Medium |
| `Obel Mono` | en | 180 | SemiBold |
| `Obel Mono` | en | 200 | Bold |
| `Obel Mono` | en | 205 | ExtraBold |
| `Obel Mono` | en | 210 | Black |

Each weight also has an italic. `Obel Mono Masked` repeats the same weights: it draws a secret-looking value as mask dots, but copying the text still yields the real characters. The download is not a GitHub release, so the daily updater leaves this package alone. The variable font, the OTF files, and the WOFF2 files are the same faces again and are not installed.

</details>
<details>
<summary><strong>pingfang</strong> — PingFang (苹方)</summary>

- **Version**: 21.0d1e1
- **Styles**: Ultralight, Thin, Light, Regular, Medium, Semibold
- **Format**: TrueType Collection (`.ttc`), 24 faces in one file — four regional families in six weights
- **Licence**: unfree
- **Nix**: [`pkgs/pingfang.nix`](pkgs/pingfang.nix)

Regional families: `PingFang SC` (苹方-简), `PingFang TC` (苹方-繁), `PingFang HK` (苹方-港), `PingFang MO` (苹方-澳).

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 0 | Ultralight |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 40 | Thin |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 50 | Light |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 80 | Regular |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 100 | Medium |
| `PingFang {SC,TC,HK,MO}` | en / zh-TW / zh-CN | 180 | Semibold |

</details>
<details>
<summary><strong>zpix</strong> — Zpix (最像素)</summary>

- **Version**: 3.3.0
- **Styles**: Regular
- **Format**: TrueType (`.ttf`)
- **Licence**: unfree — free for personal and educational use; commercial use requires a paid licence
- **Homepage**: https://github.com/SolidZORO/zpix-pixel-font
- **Nix**: [`pkgs/zpix.nix`](pkgs/zpix.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Zpix` | en | 100 | Regular |

</details>
<details>
<summary><strong>yozai-font</strong> — Yozai (悠哉字体)</summary>

- **Version**: 0.868
- **Styles**: Light, Regular, Medium
- **Format**: TrueType (`.ttf`)
- **Licence**: OFL-1.1
- **Homepage**: https://github.com/lxgw/yozai-font
- **Nix**: [`pkgs/yozai-font.nix`](pkgs/yozai-font.nix)

| Family | Language | Weight | Style |
| --- | --- | --- | --- |
| `Yozai` | en | 50 | Light |
| `悠哉字体` | zh-CN | 50 | Light |
| `Yozai` | en | 80 | Regular |
| `悠哉字体` | zh-CN | 80 | Regular |
| `Yozai` | en | 100 | Medium |
| `悠哉字体` | zh-CN | 100 | Medium |

There is no Bold weight. Upstream removed it in 0.860, so Medium is the heaviest cut. Older software that ignores the typographic family sees `Yozai Light` and `Yozai Medium` as separate families.

</details>
