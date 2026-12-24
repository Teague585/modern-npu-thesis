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
