#import "/template.typ": zh

#let sym-table(columns: auto, body) = {
  set text(zh(5))
  set par(first-line-indent: 0pt, leading: 6pt, justify: false)
  table(
    columns: columns,
    stroke: none,
    align: left + horizon,
    inset: (x: 3.5pt, y: 4.3pt),
    table.hline(stroke: 1.5pt),
    ..body,
    table.hline(stroke: 1.5pt),
  )
}

#block(above: 0pt, below: 6pt)[
  #set par(first-line-indent: 0pt)
  *一、主要数学符号*
]

#sym-table(
  columns: (22%, 1fr, 14%),
  (
    table.header(
      [*符号*], [*含义说明*], [*主要出现章*],
      table.hline(stroke: 0.75pt),
    ),
    [$N$], [闭环压测客户端固定并发工作线程数], [第 2—5 章],
    [$L_"seq", L_ell, L_min$], [单轮秒级序列总长、有效连续段长度与变点检测最小段长], [第 3 章],
    [$B, Omega, H_Omega$], [干扰前健康基线窗口、正式观察窗口及观察窗口总时长], [第 3—5 章],
    [$P(t), P_0, sigma_B$], [秒级有效吞吐率、健康基线中位数及 MAD 稳健波动尺度], [第 3—5 章],
    [$t_0, t_d, t_r, t_"off"$], [退化起点、低谷时刻、恢复确认时刻及故障撤除时刻], [第 3—5 章],
    [$R_"srv", D_"lat", R_"floor"$], [服务保持率、按合格分区有效时长加权（等长合格分区下为等权）的 P95 响应恶化倍数、低谷保持率], [第 3—4 章],
    [$T_"rec", V_"sta", C_"sta", A_Omega$], [持续恢复耗时、去趋势波动量、波动覆盖率与平均相对缺口], [第 3—5 章],
    [$delta, rho, W_d, W_r$], [退化下降阈值、恢复达标比例、下降确认窗长与恢复确认窗长], [第 3 章],
    [$eta_d, eta_r$], [下降确认窗低位占比门槛与恢复确认窗达标占比门槛], [第 3 章],
    [$eta_0, eta_"base"$], [初态污染引发的基线折损比例及跨轮初态基线最大偏离容差], [第 4 章],
    [$hat("MMD")_u^2, delta_"mmd"$], [跨轮健康窗口经验核最大均值差异统计量及异常距离保底阈值], [第 4 章],
    [$c_v, c_p, L_W$], [故障槽有效率、生效比例及双侧 95% Wilson 下端（$z = 1.96$）], [第 4 章],
    [$Phi_"init", Phi_"act", Phi_"bal"$], [初态、生效与守恒对账标志（式 4-9 记 $G_"data" = Phi_"bal"$）], [第 4 章],
    [$"CV", "SNR", "ICC"_m, "RIR"$], [变异系数、跨库信噪比（组内相关系数 $"ICC"_m$）与翻转率], [第 4 章],
    [$S_"free", S_"rsv"$], [目标挂载路径非特权可写磁盘剩余空间与预留安全余量阈值], [第 5 章],
    [$Gamma_"proc", Gamma_"disk"$], [第一级进程权限硬故障标志与磁盘空间耗尽硬故障标志], [第 5 章],
    [$p_j, d_j$], [第 $j$ 指标训练折筛零方差后有效自变量维数与最近邻距离], [第 5 章],
    [$W, W_"blk", n_W$], [诊断分析阶段、分析子块宽度与阶段秒级采样点数], [第 5 章],
    [$underline(eta)_c, overline(eta)_c, eta_min$], [候选子系统 $c$ 触发异常的损失覆盖率下界、上界及最低门槛], [第 5 章],
    [$underline(p)_c^"act", overline(p)_c^"act", alpha$], [触发段经验异常证据分数下界、上界及第二级校准判别门槛], [第 5 章],
    [$underline(cal(C))_alpha, cal(U)_alpha, phi_c (W)$], [已确认瓶颈集合、因缺测待定集合及多瓶颈 Shapley 贡献份额], [第 5 章],
    [$rho_"rb", eta_"mvcc"$], [第三级阶段回滚提交比与多版本并发控制历史链膨胀倍数], [第 5 章],
  ),
)

#pagebreak()

#block(above: 0pt, below: 6pt)[
  #set par(first-line-indent: 0pt)
  *二、主要缩略语*
]

#sym-table(
  columns: (16%, 47%, 1fr),
  (
    table.header(
      [*缩略语*], [*英文全称*], [*中文名称*],
      table.hline(stroke: 0.75pt),
    ),
    [ACID], [Atomicity, Consistency, Isolation, Durability], [原子性、一致性、隔离性与持久性],
    [Binseg], [Binary Segmentation], [二分分割变点检测算法],
    [CV], [Coefficient of Variation], [变异系数],
    [Dynp], [Dynamic Programming], [精确动态规划变点检测算法],
    [LSM-Tree], [Log-Structured Merge-Tree], [日志结构合并树],
    [LUCB], [Lower and Upper Confidence Bound], [上下置信界主动选样算法],
    [MAD], [Median Absolute Deviation], [中位数绝对偏差],
    [MMD], [Maximum Mean Discrepancy], [最大均值差异],
    [MVCC], [Multi-Version Concurrency Control], [多版本并发控制],
    [OLTP], [Online Transaction Processing], [联机事务处理],
    [PELT], [Pruned Exact Linear Time], [剪枝精确线性时间变点检测算法],
    [PSI], [Pressure Stall Information], [内核资源压力停滞信息],
    [RBF], [Radial Basis Function], [径向基核函数],
    [RIR], [Ranking Inversion Rate], [单轮排名翻转率],
    [SCM], [Structural Causal Model], [结构因果模型],
    [S-G], [Savitzky#text(font: "Times New Roman")[–]Golay Filter], [Savitzky#text(font: "Times New Roman")[–]Golay 局部多项式滤波],
    [SNR], [Signal-to-Noise Ratio], [跨系统区分信噪比],
    [TPC-C], [Transaction Processing Council Benchmark C], [TPC-C 联机事务处理基准],
    [TPS / tpmC], [Transactions Per Second / per Minute (C)], [每秒有效事务数 / 每分钟新订单数],
    [WAL], [Write-Ahead Logging], [预写日志],
    [XA], [eXtended Architecture], [分布式两阶段提交事务协议],
  ),
)
