### 第 2 步：按 `<1,500` Token 术语锁定批安全同步与回写

点击工作台的 **生成并复制 `<glotgrid_batch>`** 或让智能体调用 `glotgrid_prepare_batch`：

- 将缺漏与过期条目拆分为不超过 1,500 Token 的紧凑翻译批；
- 自动携带必填占位符、字数上限与品牌术语锁定规则；
- 调用 `glotgrid_apply_translations` 回写时，**发现占位符破坏或术语违规自动拒绝写入**，保证零格式事故。
