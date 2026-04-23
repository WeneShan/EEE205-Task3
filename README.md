# EEE205 Task 3 - Bidirectional LED Chaser with Dual 7-Segment Display

## 项目结构

| 文件 | 说明 |
|------|------|
| `clk_divider.tdf` | 时钟分频器，27MHz → 8档可调速度 |
| `shift_reg.tdf` | 8位双向移位寄存器，输出LED状态和当前位置 |
| `seg7.tdf` | 7段显示解码器（0~7） |
| `task3_top.tdf` | 顶层模块 |
| `pin_assignments.tcl` | DE1板引脚分配脚本 |
| `task3_design_summary.md` | 设计说明文档 |

## 功能说明

- 8个LED（LEDR0~LEDR7）实现流水灯效果
- SW[2..0] 控制速度，共8档（0最慢，7最快）
- SW[3] 控制方向（0=低→高，1=高→低）
- SW[4] 复位，LED回到初始位置（LEDR0亮）
- HEX0 显示当前速度档位（0~7）
- HEX1 显示当前点亮LED的位置（0~7）

## Quartus II 操作步骤

### 1. 新建工程
1. File → New Project Wizard
2. 工程名设为 `task3_top`，顶层实体名同样为 `task3_top`
3. 器件选择：Cyclone II，型号 `EP2C20F484C7`

### 2. 添加文件
将所有 `.tdf` 文件添加到工程（Project → Add/Remove Files in Project）

### 3. 引脚分配
在 Quartus TCL Console 中运行：
```
source pin_assignments.tcl
```

### 4. 编译
Processing → Start Compilation（Ctrl+L）

### 5. 仿真（可选）
仿真前将 `clk_divider.tdf` 中各档位的分频值改小（如全部改为 `4`），方便观察波形，仿真完成后改回原值。

### 6. 下载到 DE1 板
1. 连接 DE1 板，打开电源
2. Tools → Programmer
3. 选择 `.sof` 文件，点击 Start

## DE1 板操作

| 开关 | 功能 |
|------|------|
| SW[2..0] | 速度档位（000最慢，111最快） |
| SW[3] 拨下（OFF） | 流水方向：低位→高位 |
| SW[3] 拨上（ON） | 流水方向：高位→低位 |
| SW[4] 拨上（ON） | 复位，LEDR0亮，位置归0 |
