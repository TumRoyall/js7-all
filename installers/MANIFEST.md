# Bộ cài

Bộ cài JS7 2.6.7 nặng khoảng 830 MB, có nhiều file trên 100 MB, vượt giới hạn file của git trên GitHub.
Vì vậy chúng được đính kèm vào release **[v2.6.7-installers](https://github.com/TumRoyall/js7-all/releases/tag/v2.6.7-installers)** chứ không commit vào repo.

## Tải bộ cài JS7 về đúng thư mục

```bash
cd installers
BASE=https://github.com/TumRoyall/js7-all/releases/download/v2.6.7-installers
grep 'js7-2.6.7/' SHA256SUMS | while read -r sum path; do
  path=${path#\*}
  mkdir -p "$(dirname "$path")"
  curl -fL -o "$path" "$BASE/$(basename "$path")"
done
sha256sum -c --ignore-missing SHA256SUMS
```

## Danh sách

| Thư mục | File | Lấy ở đâu |
| --- | --- | --- |
| `js7-2.6.7/windows/` | `js7_joc_windows.2.6.7.zip`, `js7_controller_windows.2.6.7.zip`, `js7_agent_windows.2.6.7.zip` | Release `v2.6.7-installers` (gốc: <https://download.sos-berlin.com/JobScheduler.2.6/>) |
| `js7-2.6.7/linux/` | `js7_joc_linux.2.6.7.tar.gz`, `js7_controller_unix.2.6.7.tar.gz`, `js7_agent_unix.2.6.7.tar.gz` | Release `v2.6.7-installers` (gốc: <https://download.sos-berlin.com/JobScheduler.2.6/>) |
| `java11/` | `OpenJDK11U-jdk_x64_windows_hotspot_11.0.33.1_1.zip`, `OpenJDK11U-jdk_x64_linux_hotspot_11.0.33.1_1.tar.gz` | Tự tải: <https://github.com/adoptium/temurin11-binaries/releases> (Eclipse Temurin 11.0.33.1+1) |
| `jdbc/` | `ojdbc8-19.25.0.0.jar` (dự phòng, vì JOC 2.6.7 đã có sẵn ojdbc8) | Tự tải: <https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/19.25.0.0/> |
| `dbx-0.6.84/` | `DBX_0.6.84_x64_en-US.msi` (công cụ client DB, không bắt buộc) | – |
