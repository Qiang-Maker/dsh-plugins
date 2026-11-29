# plugins/ —— 我改过的和自己写的

放**能直接装**的完整插件（`package.json` + `cordis.patch.yml` + 代码）。一个插件一个目录。

```
plugins/
  fork-dsh-rewind/      # 改自 SiriLee/dsh-rewind
    LICENSE             # 上游原样保留
    NOTICE.md           # 上游地址 + 我改了什么
    package.json, cordis.patch.yml, lib/…
  dsh-xxx/              # 自己写的
```

几条底线：

- `package.json` 的 `name` 别和上游重名，否则 `dsh plugin add` 会互相覆盖；
- 改造版留好上游 `LICENSE`，`NOTICE.md` 写三行：上游地址、改动的文件、为什么改；
- 装本地插件：`dsh plugin --profile desktop add <这个目录的绝对路径>`，装完彻底退出桌面版重开。
