# 用户指令收件箱

> 在这里填写信息。AI 每次会话会先读这个文件。

---

## 选择变现路径（删去不要的，保留一个）

- [ ] A — 淘宝卖 edu-wheel-robot 套件（推荐）
- [ ] B — 官网 lingqing.space 引流
- [ ] C — 竞赛培训服务
- [ ] 其他：__________

---

## 淘宝 API 凭证（路径 A 必填）

```env
TAOBAO_APP_KEY=
TAOBAO_APP_SECRET=
TAOBAO_SESSION=
```

> 获取方式见 `../e-commerce-agents/README.md`

---

## 商品定价（路径 A 必填）

| 项目 | 你的填写 |
|------|----------|
| 套件名称 | |
| 零售价（元） | |
| 成本价（元，仅 AI 内部参考） | |
| 首批库存 | |
| 发货地（省/市） | |
| 淘宝类目 ID（不知道可留空，AI 帮你查） | |

---

## 商品图片

把 ≥3 张实拍图放到 `inbox/images/` 目录，或在这里写绝对路径：

```
（例）/Users/liyouxin/Pictures/edu-robot-1.jpg
```

---

## 自由指令

在这里写任何补充说明：

```

```
