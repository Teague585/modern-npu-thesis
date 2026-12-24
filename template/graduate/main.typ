#import "/template.typ": graduate-thesis

#show: graduate-thesis.with(
  ref-par-indent: "first-line",
  degree: "master",
  track: "professional",
  anonymous: false,
  english-writing: false,
  colored-cover: true,
  openany: true,
  info: (
    title: (text(tracking: -0.5pt)[数据库系统韧性量化模型及], "自动化评测方法研究"),
    title-en: "Research on Resilience Quantification Models and Automated Evaluation Methods for Database Systems",
    student-id: "2024262961",
    class-no: "TP311.13",
    author: "李天杰",
    author-en: "Tianjie Li",
    department: "计算机学院",
    major: "计算机技术",
    supervisor: ("李战怀", "教授"),
    supervisor-en: "Zhanhuai Li",
    submit-date: (2027, 3),
    reviewers: (
      ("全盲评阅", "无", "无"),
      ("全盲评阅", "无", "无"),
      ("全盲评阅", "无", "无"),
      ("全盲评阅", "无", "无"),
      ("全盲评阅", "无", "无"),
    ),
    defence-committee: (
      date: (2027, 3),
      chairman: ("", "", ""),
      members: (
        ("", "", ""),
        ("", "", ""),
        ("", "", ""),
        ("", "", ""),
        ("", "", ""),
        ("", "", ""),
      ),
      secretary: ("", "", ""),
    ),
  ),
  abstract: (
    content: [
      高并发在线事务处理中，数据库系统常面临资源争用、I/O 受限、网络抖动与并发锁阻塞等不利条件，即使进程保持在线，仍易出现吞吐跌落、尾延迟放大及干扰解除后的恢复拖尾。数据库系统韧性是指在给定负载、配置和资源条件下，受扰时维持关键事务处理并在影响减弱或解除后恢复至正常服务水平的能力。现有评价与诊断面临三个关键问题：一是传统在线可用率与稳态均值难以刻画退化过程及恢复拖尾，缺乏采样缺失与未确认恢复情形下的量化方法；二是动态受扰评测易受跨轮初态残留、故障中途失效与压测端采样抖动放大影响，难以兼顾多轮结果的稳定性与跨库测试成本；三是全时段混合归因易将短时波动与恢复期瓶颈转移混为一谈，难以准确解释各阶段的退化成因。

      针对上述问题，本文围绕数据库韧性量化模型、面向结果稳定的自动化评测方法及阶段感知根因分析展开研究，主要工作如下：

      （1）针对问题一，建立五维韧性评价模型及抗噪阶段量化方法。基于独立健康基线与响应阶段，从服务保持能力、响应时效性、低谷承受能力、恢复时间与运行平稳性五个维度刻画受扰过程；结合多检测器投票与原始序列持续恢复条件定位关键节点，给出零吞吐、采样缺失及未确认恢复下的确定性上下界。

      （2）针对问题二，提出面向结果稳定的自动化评测方法并扩展本文自动化评测系统原型 ResBench。统一适配 MySQL、PostgreSQL、OceanBase 与 openGauss 四类数据库；不依赖测试得分筛选数据，通过跨轮初态检查、分段生效核验与请求耗时双重核对消除测试过程误差，使单轮结果稳定可靠，仅对固有波动或难分组合按需补测以稳定给出跨库对比结论。

      （3）针对问题三，提出阶段感知的三级分层因果根因分析方法。面向 11 类不利场景，第一级先行识别进程与满盘硬故障；第二级基于两层结构因果残差分开计算作用损失占比与触发块分位证据，结合采样缺失上下界构造五态判定与安全拒答规则，并在主排序冻结后估计多瓶颈 Shapley 损失参考份额；第三级结合等待图、未决事务与执行视图细分长事务、死锁、2PC、回滚与慢查询。

      实验表明：360 条含噪轨迹上，阶段量化检出 298/300 次退化并确认 238/240 次恢复，确认恢复的中位误差为 1.0 s。相对同批受控均值，过程控制将 325 次比较的保持率排序翻转由 111 降至 9 次、翻转率由 34.15% 降至 2.77%；异方差仿真刻画了轮次与暂缓判定的权衡。在 208 组故障中，根因诊断识别 60/66 组单一故障成因与 58/66 组阻塞对象，在 24 组复合故障的 23 组参考明确样本中识别 19 组受扰与恢复期瓶颈；跨库测试在页式引擎上识别 17/20 组并确认 16 组，在 OceanBase 上识别 6/10 组，验证适用边界。
    ],
    keywords: ("数据库系统", "韧性量化", "结果稳定性", "自动化评测", "根因分析"),
  ),
  abstract-en: (
    content: [
      Under high-concurrency OLTP workloads, database systems face resource contention, I/O throttling, network jitter, and lock blocking, suffering throughput drops, tail-latency spikes, and slow recovery even while remaining online. Database system resilience is the ability to sustain critical transactions under disturbance and recover normal service once impacts subside. Three key challenges remain: (i) availability and steady-state averages fail to capture dynamic degradation, recovery tails, missing samples, or unrecovered runs; (ii) dynamic evaluation amplifies cross-run residue, fault drop-off, and driver jitter, straining stability and cost; and (iii) single-window attribution conflates transient noise with recovery-phase bottleneck shifts.

      To address these issues, this thesis makes three coupled contributions:

      (1) We build a weight-free five-dimensional resilience model across service retention, tail latency, trough floor, recovery time, and stability, with multi-detector voting and sustained recovery checks, deriving deterministic bounds under zero throughput, missing samples, and right-censored recovery.

      (2) We propose outcome-independent process control extending our automated evaluation system prototype ResBench across MySQL, PostgreSQL, OceanBase, and openGauss. Without score filtering, cross-run initial-state checks, slotted enforcement verification, and dual timing accounting suppress process errors while allocating extra runs only to noisy or close pairs.

      (3) We design a phase-aware three-tier causal diagnosis pipeline across 11 fault scenarios: Tier 1 isolates process and disk-full hard faults; Tier 2 uses two-layer structural residuals, block quantile evidence, and missing-data bounds for five-state decisions, abstention, and post-ranking Shapley shares; Tier 3 inspects lock graphs, prepared transactions, and SQL views.

      Controlled tests show phase quantification detects 298/300 degradations and confirms 238/240 recoveries across 360 noisy traces at a 1.0 s median timing error. In 325 comparisons against same-batch controlled means, process control cuts retention rank inversions from 111 to 9, lowering the rate from 34.15% to 2.77%, while heteroscedastic simulations map the trade-off between run budget and deferred decisions. In 208 fault runs, diagnosis identifies 60/66 fine-grained causes and 58/66 blocking objects in single faults, resolves disturbance and recovery bottlenecks in 19 of 23 labeled runs of 24 compound faults, and finds 17/20 page-engine causes with 16 fully confirmed and 6/10 on OceanBase, clarifying cross-engine boundaries.
    ],
    keywords: ("Database Systems", "Resilience Quantification", "Result Stability", "Automated Evaluation", "Root Cause Analysis"),
  ),
  notation-title: "主要符号与缩略语对照表",
  notation: include "chapters/symbols.typ",
  appendix: none,
  acknowledgement: [
    时光荏苒，在西北工业大学计算机学院求学的硕士生涯即将画上圆满句号。回首这段充实而难忘的科研与工程探索历程，每一项研究进展与每一次系统迭代都凝聚着师长、同门与家人的悉心指导和温暖支持。

    首先，谨向我的导师李战怀教授致以最崇高的敬意与最诚挚的感谢！李老师治学严谨、视野宏阔，在数据库系统可靠性与数据管理领域深耕多年。从本论文的研究选题、韧性量化模型的推敲、自动化评测方法的设计，到分阶段根因诊断思路的凝练与论文的反复打磨，无不倾注了导师大量的心血。导师求真务实的学术品格与高屋建瓴的工程思维令我受益终生。同时，衷心感谢课题组陈群教授、娄颖老师、张晓教授及各位指导老师在组会研讨、基准设计、实验论证与系统实现过程中给予的宝贵建议与细致点拨。

    感谢实验室并肩作战的各位同门师兄、师姐、同级伙伴与师弟、师妹们，特别是参与数据库韧性评测平台探讨与集群环境维护的课题组同学们。在多数据库容器适配、大规模受控矩阵压测及论文图表研讨的日日夜夜里，与大家的思维碰撞和互助协作为本研究的顺利完成提供了坚实支撑。

    最后，深深感谢我的父母与家人。感谢你们多年如一日毫无保留的关爱、理解与鼓励，做我求学路上最温暖坚实的后盾。谨以此文献给所有关心、指导和帮助过我的人！
  ],
  achievements: (
    [Hu P, Pan W, Jian X, Ma Z, Li T, Shen Y, Han C, Zhao Y, Li Z. ResBench: A Comprehensive Framework for Evaluating Database Resilience[C]. Companion of the 2026 International Conference on Management of Data. New York: ACM, 2026: 42-45. DOI: `10.1145/3788853.3801615`.（CCF-A 类国际学术会议 SIGMOD 2026 系统演示论文，已发表；本人负责评测框架架构设计与核心模块实现）],
    [华为技术合作项目，数据库韧性 Benchmark 的设计与实现，2026.1#text(font: "Times New Roman")[–]2026.12，核心成员。],
  ),
)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
