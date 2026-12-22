# Nâng cấp JobScheduler 1.13 → JS7 2.6.7 (Java 11, repository Oracle)

## Cấu trúc thư mục

```
installers/
  js7-2.6.7/windows/   js7_joc_windows / js7_controller_windows / js7_agent_windows .2.6.7.zip
  js7-2.6.7/linux/     js7_joc_linux / js7_controller_unix / js7_agent_unix .2.6.7.tar.gz
  java11/              Eclipse Temurin JDK 11.0.33.1 (Windows zip, Linux tar.gz)
  jdbc/                ojdbc8-19.25.0.0.jar (dự phòng – JOC 2.6.7 đã có sẵn ojdbc8)
oracle-db/             docker-compose Oracle XE 21c (repository cho JOC)
config/                hibernate.cfg.xml + joc_install.xml (response file cài JOC với Oracle)
```

Nguồn tải: `https://download.sos-berlin.com/JobScheduler.2.6/`.

**Sau khi clone repo**, cần chuẩn bị ba việc, vì các file sau không nằm trong git:

- Thư mục `installers/` chỉ có `MANIFEST.md` và `SHA256SUMS`. Bộ cài nằm ở GitHub Release `v2.6.7-installers`, tải theo script trong `installers/MANIFEST.md`, rồi chạy `sha256sum -c SHA256SUMS` để kiểm tra.
- Chạy `cp oracle-db/.env.example oracle-db/.env` rồi điền mật khẩu.
- Chạy `cp config/hibernate.cfg.xml.example config/hibernate.cfg.xml` rồi điền mật khẩu (phải khớp với `.env`).

Các script đã dùng để cài trên máy Windows này được lưu trong `scripts/windows-local/`.
Lưu ý: nhánh 2.6 đã hết hạn hỗ trợ (EOL) từ 08/2024, và 2.6.7 là bản bảo trì cuối cùng.

## 1. Java 11

Windows: giải nén `OpenJDK11U-jdk_x64_windows_hotspot_11.0.33.1_1.zip` vào ví dụ `C:\Java\jdk-11`, rồi:

```powershell
setx /M JAVA_HOME "C:\Java\jdk-11.0.33.1+1"
setx /M PATH "%PATH%;C:\Java\jdk-11.0.33.1+1\bin"
```

Linux: `tar -xzf OpenJDK11U-jdk_x64_linux_hotspot_*.tar.gz -C /opt` rồi export `JAVA_HOME`.

## 2. Oracle (Docker)

```powershell
cd oracle-db
docker compose up -d
docker logs -f js7-oracle      # đợi "DATABASE IS READY TO USE!"
```

| Thông số     | Giá trị                                     |
|--------------|---------------------------------------------|
| Host / Port  | localhost / 1521                            |
| Service name | XEPDB1                                      |
| User / Pass  | JS7 / (đặt trong `oracle-db/.env`)      |
| JDBC URL     | `jdbc:oracle:thin:@//localhost:1521/XEPDB1` |

Đổi mật khẩu trong `.env` **trước lần chạy đầu tiên**, rồi sửa luôn `config/hibernate.cfg.xml` cho khớp.
Dữ liệu lưu trong volume `js7-oracle-data`.

## 3. JOC Cockpit (cổng 4446)

Windows (chạy CMD bằng quyền Administrator):

```bat
cd installers\js7-2.6.7\windows
:: giải nén js7_joc_windows.2.6.7.zip -> thư mục joc.2.6.7
copy /Y ..\..\..\config\joc_install.xml joc.2.6.7\joc_install.xml
cd joc.2.6.7
setup.cmd joc_install.xml
```

Linux: giải nén `js7_joc_linux.2.6.7.tar.gz`, chép `joc_install.xml` (đổi `installpath`, `hibernateConfFile`) rồi chạy `./setup.sh joc_install.xml`.

Bộ cài tự tạo bảng (`databaseCreateTables=byInstaller`) trong schema JS7.
Sau khi cài xong, mở http://localhost:4446, đăng nhập lần đầu bằng **root / root**, rồi đổi mật khẩu ngay.

## 4. Controller (cổng 4444) và Agent (cổng 4445)

Windows: giải nén zip, chạy `controller\bin\controller_install_service.cmd` / `agent\bin\agent_install_service.cmd`
(hoặc dùng script `Install-JS7Controller.ps1` / `Install-JS7Agent.ps1` của SOS).
Linux: `js7_install_controller.sh` / `js7_install_agent.sh`.

Sau đó vào JOC → Manage Controllers/Agents → đăng ký Controller `http://<host>:4444` và Agent `http://<host>:4445`.

## Đã cài trên máy này (23/12/2026)

| Thành phần | Thư mục | Windows service | URL |
|---|---|---|---|
| Java 11.0.33 | `D:\js7\java\jdk-11.0.33.1+1` | – | – |
| JOC Cockpit 2.6.7 | `D:\js7\joc` (data: `D:\js7\joc-data`) | `js7_joc` | http://localhost:4446 |
| Controller 2.6.7 (id `controller`) | `D:\js7\controller` | `js7_controller_controller` | http://localhost:4444 |
| Agent 2.6.7 (`agent_001`) | `D:\js7\agent` (data: `var`) | `js7_agent_4445` | http://localhost:4445 |
| Oracle XE 21c | Docker container `js7-oracle` | – | localhost:1521/XEPDB1 |

Các service đều khởi động tự động. Các script đã dùng nằm trong `D:\js7\setup\`.

Lỗi gặp phải trên Windows 11 khi cài và cách sửa:
- **Thiếu `wmic` nên bộ cài JOC không cấp quyền cho SYSTEM trong `joc-data`.** Hậu quả: Jetty báo "No enabled jetty modules found". Cách sửa: chạy `icacls <dir> /reset /T` cho từng thư mục con. Không chạy lệnh đó trên `joc_home`, vì đây là symlink vòng lặp.
- **Script `install_agent_windows_service.cmd` sinh sai dấu ngoặc kép trong `--data-directory`.** Cách sửa: cho service gọi `bin\agent_instance.cmd start|stop`, giống cách Controller đang làm.

Docker Desktop phải chạy trước thì JOC mới kết nối được DB.

## 5. Chuyển job từ 1.13

JS7 **không** tương thích ngược với JobScheduler 1.x (job, order, schedule đều có định dạng mới).
Hãy dùng công cụ Migration (export cấu hình XML 1.13 → import vào JOC) theo hướng dẫn
"JS7 - Migration of JobScheduler 1.x Configurations" trên kb.sos-berlin.com.
