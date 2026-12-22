# Bộ cài (không lưu trong git)

Các file bộ cài nặng khoảng 1,3 GB và có nhiều file trên 100 MB, vượt giới hạn của GitHub. Vì vậy chúng không được đưa vào repo.
Hãy tải lại theo bảng dưới, đặt đúng vào thư mục tương ứng, rồi kiểm tra mã:

```bash
cd installers && sha256sum -c SHA256SUMS
```

| Thư mục | File | Nguồn |
|---|---|---|
| `js7-2.6.7/windows/` | `js7_joc_windows.2.6.7.zip`, `js7_controller_windows.2.6.7.zip`, `js7_agent_windows.2.6.7.zip` | https://download.sos-berlin.com/JobScheduler.2.6/ |
| `js7-2.6.7/linux/` | `js7_joc_linux.2.6.7.tar.gz`, `js7_controller_unix.2.6.7.tar.gz`, `js7_agent_unix.2.6.7.tar.gz` | https://download.sos-berlin.com/JobScheduler.2.6/ |
| `java11/` | `OpenJDK11U-jdk_x64_windows_hotspot_11.0.33.1_1.zip`, `OpenJDK11U-jdk_x64_linux_hotspot_11.0.33.1_1.tar.gz` | https://github.com/adoptium/temurin11-binaries/releases (Eclipse Temurin 11.0.33.1+1) |
| `jdbc/` | `ojdbc8-19.25.0.0.jar` (dự phòng, vì JOC 2.6.7 đã có sẵn ojdbc8) | https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/19.25.0.0/ |
| `dbx-0.6.84/` | `DBX_0.6.84_x64_en-US.msi` (công cụ client DB, không bắt buộc) | – |
