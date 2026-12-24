#import "/template.typ": (
  Assign, Break, Comment, Else, ElseIf, For, Function, If, IfElseChain, Line, LineBreak, Procedure, Return, Terminate,
  While, algorithm, capfig, capsubfig, captab, captab-style, equation-note, multicite, zh,
)

// 三线表表注：紧贴三线表底线下方左对齐小五号排版
// 注：cap-able 的 captab 末尾会输出 _fakepar（向上回退一个段距），故表注顶部须保留适当正间距防重叠
#let tab-note(body) = block(
  above: 15pt,
  below: 11.8pt,
  width: 100%,
  {
    set par(first-line-indent: 0pt, leading: 5.5pt, justify: true)
    set text(zh(5.5))
    body
  },
)

// 带表注三线表封装：默认对非跨页表关闭 continued-caption 以确保 Typst 稳定收敛
#let captab-noted(note: none, breakable: false, continued-caption: auto, ..args, body) = {
  let cc = if continued-caption == auto { breakable } else { continued-caption }
  captab(breakable: breakable, continued-caption: cc, ..args, body)
  if note != none {
    tab-note(note)
  }
}

// 带图注插图封装：图注紧贴图题下方，小五号左对齐（与 captab-noted 同构，不外包 block 确保稳定收敛）
#let fig-note(body) = block(
  above: 6pt,
  below: 11.8pt,
  width: 100%,
  {
    set par(first-line-indent: 0pt, leading: 5.5pt, justify: true)
    set text(zh(5.5))
    body
  },
)

#let capfig-noted(note: none, ..args, body) = {
  capfig(..args, body)
  if note != none {
    fig-note(note)
  }
}

// 章/节交叉引用辅助函数（避免 Typst 默认 heading supplement 插入“节”字或多余尾随空格）
#let chref(lbl) = context {
  let el = query(lbl).first()
  let num = counter(heading).at(el.location()).first()
  link(el.location())[第 #num 章]
}

#let secref(lbl) = context {
  let el = query(lbl).first()
  let nums = counter(heading).at(el.location())
  link(el.location())[#nums.map(str).join(".") 节]
}

// 中文算法伪代码辅助原语（基于 @preview/algorithmic:1.0.7 原语，保留输入/输出无行号以严格对齐正文行号引用）
#let AlgReq(body) = Line([*输入：*#body])
#let AlgEns(body) = Line([*输出：*#body])
#let AlgIf(cond, ..body) = If(kw1: "若", kw2: "则", kw3: "", cond, ..body)
#let AlgElse(..body) = Else(kw1: "否则", kw2: "", kw3: "", ..body)
#let AlgWhile(cond, ..body) = While(kw1: "当", kw2: "时循环：", kw3: "", cond, ..body)
#let AlgFor(cond, ..body) = For(kw1: "对每个", kw2: "依次执行：", kw3: "", cond, ..body)
#let AlgReturn(arg) = Line([*返回* #arg])

#let zh-algorithm(
  title: none,
  label: none,
  breakable: false,
  size: auto,
  inset: 0.34em,
  indent: 0.8em,
  skip-lines: (),
  ..body,
) = {
  let num-fmt = x => {
    if x <= 2 or skip-lines.contains(x) {
      []
    } else {
      let skipped = skip-lines.filter(s => s < x and s > 2).len()
      [#(x - 2 - skipped):]
    }
  }
  let alg = {
    if size != auto {
      set text(size: size)
      algorithm(
        title: title,
        inset: inset,
        indent: indent,
        line-numbers-format: num-fmt,
        ..body,
      )
    } else {
      algorithm(
        title: title,
        inset: inset,
        indent: indent,
        line-numbers-format: num-fmt,
        ..body,
      )
    }
  }
  // Attach label directly to figure when size == auto; otherwise wrap figure directly
  if size != auto {
    let inner = context {
      show figure.where(kind: "algorithm"): set text(size: size)
      let a = algorithm(
        title: title,
        inset: inset,
        indent: indent,
        line-numbers-format: num-fmt,
        ..body,
      )
      if label != none { [#a #label] } else { a }
    }
    if breakable { inner } else { block(breakable: false, width: 100%, inner) }
  } else {
    let fig = if label != none { [#alg #label] } else { alg }
    if breakable { fig } else { block(breakable: false, width: 100%, fig) }
  }
}
