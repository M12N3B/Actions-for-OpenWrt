# Actions-OpenWrt (revived)

使用 GitHub Actions 在線雲端編譯 OpenWrt 韌體的模板。
A template for building OpenWrt firmware with GitHub Actions.

Based on [P3TERX/Actions-OpenWrt](https://github.com/P3TERX/Actions-OpenWrt) (MIT, archived 2024-03-02), modernized:

- Runner: `ubuntu-24.04`
- All actions moved to Node 24-compatible majors (`checkout@v6`, `upload-artifact@v7`, `action-gh-release@v3`)
- Removed unmaintained third-party actions (`delete-older-releases`, `Mattraks/delete-workflow-runs`); old runs and releases are now pruned with the built-in `gh` CLI (keeps 2 runs / 3 releases, same as the original)
- Source repo and branch are selectable when you click **Run workflow** (lede, immortalwrt, official openwrt, ...)
- Build directory lives on `/mnt` (much more free space than `/`)
- Dependabot keeps the action versions current

## 使用方式 / Usage

1. 建立新的 repository,把這些檔案放進去(原 repo 已封存,無法直接修改)。
2. 把你的 `.config` 放在 repo 根目錄(可用 `make menuconfig` 產生)。
3. 需要自訂 feeds 改 `diy-part1.sh`,需要改原始碼(預設 IP、補丁、額外套件)改 `diy-part2.sh`。
4. Actions → **Build OpenWrt** → **Run workflow**,選好來源倉庫與分支。
5. 編譯完成後,到該次執行頁面下載 Artifacts;`upload_release` 預設開啟(與原版相同),會同時發佈到 Releases;取消勾選則只留 Artifacts。

## 設定 / Settings

`.github/workflows/build-openwrt.yml` 最上面的 `env`:

| 變數 | 說明 |
| --- | --- |
| `UPLOAD_BIN_DIR` | 上傳整個 `bin` 目錄(含所有 ipk/apk) |
| `UPLOAD_FIRMWARE` | 上傳韌體檔 |
| `CLEANUP` / `KEEP_RUNS` / `KEEP_RELEASES` | 成功編譯後清理舊的 workflow runs 與 releases,各保留幾筆 |
| `TZ` | 時區 |

## 注意 / Notes

- 免費 runner 單次工作上限 6 小時,套件很多的配置可能跑不完。
- 若在 24.04 上遇到來源碼不相容的編譯錯誤,可先把 `runs-on` 改回 `ubuntu-22.04` 對照。
- SSH 除錯(tmate)預設只允許觸發者本人連線,需要你的 GitHub 帳號已加上 SSH 公鑰。

## License

MIT. Original © [P3TERX](https://p3terx.com)
