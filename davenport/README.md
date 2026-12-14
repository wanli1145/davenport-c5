# 秩三 Davenport 常数 · 证明稿与重放

2026-12-15　未提交。先读[离线排版稿](证明稿.html)或[原始 Markdown](证明稿.md)。网页使用静态 MathML，无需联网。研究题面见 [problem.json](problem.json)。

本文提出一个覆盖 \(p>5,\ 0\le a\le b\le c\) 全部情形的计算机辅助证明。关键是为 \(C_5^3\) 中任意 \(5t+13\) 项构造整数 \(I_t\) 恒等式。证明稿第 4 节把所有无限参数归约到有限断言 F。F 由确定性程序检查。当前没有经 MathLab 核验的原定理 Lean 证书。

## 一条命令复核

进入本文件所在目录，运行

```sh
python3 replay.py
```

需 Python 3.10 以上及支持 `__uint128_t` 的 C++17 编译器。重放不联网，无第三方 Python 包依赖。默认会核对随包清单的 SHA-256，临时编译覆盖检查器，遍历 33、29、24、19 项，最后逐一检查所有删位的每个整数矩。任何失败均以非零退出码结束。摘要可对照[第一次完整运行记录](verification.log)。具体的编译器临时目录和解释器路径已从该日志省略。

要同时用另一方式重建代表元、检查仿射覆盖附录及部分 Lean 引理，运行

```sh
python3 replay.py --regenerate --alternate --lean lean
```

若只复核普通程序，省略 `--lean lean` 即可。可将最后一个 `lean` 替换为 Lean 4.36.0 可执行文件的绝对路径。实测环境为 Apple clang 17.0.0、Python 3.14.7、Lean 4.36.0。独立使用 `--regenerate` 会用 [scan.cpp](enumeration/scan.cpp) 重建三份清单并逐字节比对。`--alternate` 会用 [check.py](structural/check.py) 复核同样输入上的第二组权重证书。两条路线的证书生成方式分别记录在 [linear](linear/README.md) 和 [structural](structural/README.md) 中。

## 怎样审查

1. [cover/check.cpp](cover/check.cpp) 的 `planar` 排除秩至多二。`dfs` 逐位置枚举所有标准基表示，`loadrows` 将清单中的多重集按其全部贪心基展开，`leaf` 检查命中或找到两个不交的六项块。33 项分支不要求总和为零。核查要点见证明稿第 5 节。
2. [linear/verify.py](linear/verify.py) 的 `parse` 逐行检查掩码并核实覆盖。`weights` 构造不同删位的权重。`moments` 重新计算各非空块的群和与全部指定阶数的矩。单独使用该脚本时，需加 `--full` 才会遍历所有删位。想手查一例，可运行 `python3 linear/verify.py --show 29 1 4`。
3. 上述两个程序都不使用浮点数或随机选择。证书搜索策略即使不完备也不影响已找到证书的判定。SHA-256 只检查文件内容是否发生变化。数学正确性依赖源代码与证明稿一致、编译器及执行环境正确。
4. [第二种方法](structural/README.md)在 125 个线性泛函上检查每行的仿射超平面覆盖，用五次单位根推导显式权重。它与主方法共享分类，未提供独立的分类穷尽证明。
5. 作者身份与优先权尚未确立。此包不含 MathLab 私有会话、研究数据库或编译后的二进制文件。`render.cjs` 只用于可选的排版重建，使用 Node.js、KaTeX 和 marked，重放数学核查不执行它。

## Lean 的核验范围

五个文件相互独立，均只导入 `Init`，未使用 Mathlib、`sorry`、自设公理或 `native_decide`。这些文件是对应原稿的辅助定理，尚未组成原群上界的 Lean 证明。

| 源文件 | 已检验内容 | `#print axioms` |
|---|---|---|
| [Lower.lean](formal/Lower.lean) | 三坐标取模与 `List.Sublist` 表述的精确下界，包括任意长度阈值的推论 | `propext`、`Quot.sound` |
| [Cover.lean](formal/Cover.lean) | \(2r+1\) 行均匀覆盖导出总权和一阶矩 | 同上 |
| [Lift.lean](formal/Lift.lean) | 不交行与并集的升阶矩恒等式 | 同上 |
| [Deletion.lean](formal/Deletion.lean) | 任意阶的更换删位矩恒等式 | 同上 |
| [Base29.lean](formal/Base29.lean) | 列出的 3 个 29 项代表及其证书由内核直接化简 | 无 |

其中三个矩引理的非空零和支撑由正文证明。`Base29.lean` 证明三行数据的覆盖性质，不负责证明这些行包含全部构型。原题只有自然语言陈述，未将自拟命题登记成已确认的形式化目标。要完成形式核验，仍须统一表示、核对目标、证明枚举完备性及证书解释正确性，并接入群代数转移和上下界。
