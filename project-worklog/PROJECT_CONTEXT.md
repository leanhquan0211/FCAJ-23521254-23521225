# Bối cảnh dự án

Mốc cập nhật nội dung: **25/12/2026** (phần giám sát, yêu cầu workshop và điểm tiếp tục); các phần còn lại giữ mốc 13/11/2026. File này mô tả hệ thống hiện hành và phần còn lại; công việc theo ngày xem [WORKLOG.md](WORKLOG.md), quy tắc cộng tác xem [AI_RULE.md](AI_RULE.md), nơi đọc/cập nhật xem [README](README.md).

## 1. Mục tiêu và phạm vi

Website đăng ký sự kiện có giới hạn số chỗ, dùng để kiểm chứng tính đúng dữ liệu, chống gửi lặp, tranh chỗ và tải tăng. “Mua vé” hiện là đặt chỗ và nhận mã xác nhận, chưa thanh toán. Ứng dụng phát triển và kiểm thử local, đồng thời đã có các lượt triển khai và kiểm thử AWS để trình diễn hệ thống serverless.

Nền đã có trước đợt quản trị 16/10: prototype React, API đọc/đăng ký, DynamoDB transaction và tích hợp frontend/backend. Không tự tính lại phần nền thành công việc mới của các ngày sau. Phạm vi triển khai hiện gồm **User và Admin**, chưa có Organizer đa đơn vị, OTP/xác minh email, khôi phục mật khẩu, gửi email hoặc thanh toán.

## 2. Luồng sử dụng hiện tại

- Chưa đăng nhập: giao diện API mode tới `/login`, có liên kết `/signup`. API đọc sự kiện vẫn công khai, nhưng khung UI sản phẩm hiện yêu cầu đăng nhập.
- User: tạo tài khoản bằng tên/email/mật khẩu → đăng nhập → xem/tìm sự kiện → đặt vé → nhận mã → Vé của tôi. Danh tính lấy từ phiên, mỗi User tối đa một vé/sự kiện; chỉ chủ vé được xem.
- Admin: tài khoản cấp qua CLI, dùng cùng form login; quản lý sự kiện và User. Được xóa sự kiện có người, tìm/sửa/xóa User; không có tự đăng ký hoặc giao diện quản lý tài khoản Admin.
- Cùng browser/profile chỉ có một tài khoản đang dùng; đổi tài khoản/đăng xuất cập nhật các tab. Browser/profile và cookie jar khác độc lập. Sidebar/navbar theo vai trò; theo thiết kế hiện hành, desktop luôn hiện nhãn, mobile dùng drawer, có sáng/tối.

`VITE_DATA_MODE=api`, `VITE_API_BASE_URL=/api` dùng backend thật; API lỗi phải hiển thị lỗi, không tự chuyển mock. Chế độ mock chỉ dùng phát triển UI, không là bằng chứng dữ liệu hoặc hiệu năng.

## 3. Kiến trúc local

```mermaid
flowchart LR
    Person[User hoặc Admin] --> UI[React + TypeScript / Vite]
    UI -->|/api, cookie và CSRF| API[SAM HTTP API / Lambda Python 3.13]
    API --> Services[Auth, session, sự kiện, booking, quản lý User]
    Services --> Repository[Repository / DynamoDB transaction]
    Repository --> MainDB[(DynamoDB Local - bảng ứng dụng)]
    MainDB --> Volume[Volume giữ dữ liệu]
    Dashboard[Dashboard kiểm thử riêng] --> Runner[Runner / k6]
    Runner --> TestAPI[SAM API test riêng]
    TestAPI --> TestDB[(Bảng test theo lượt)]
```

Frontend hiển thị/gọi HTTP; handler nhận request và trả response; service xử lý nghiệp vụ; repository đọc/ghi DB. Bộ kiểm thử tải tách khỏi UI sản phẩm; adapter đã được cập nhật cho API 4.1 và hỗ trợ AWS như mô tả tại mục 8.

| Thành phần | Địa chỉ / cấu hình |
| --- | --- |
| Web sản phẩm / API | 127.0.0.1:5173, proxy /api tới SAM3001 |
| SAM test / web thử browser | 3002 / 5175; dùng env test riêng |
| Runner / dashboard test | 3100 / 5174 theo cấu hình lab, không phải thành phần UI sản phẩm |
| DB từ host / Lambda | http://127.0.0.1:8000 / http://fcaj-dynamodb-local:8000 |
| Docker network | fcaj-event-workshop-local |
| Bảng ứng dụng | fcaj-event-workshop-local |
| Bảng kiểm thử | Prefix fcaj-event-workshop-local-test-, mới theo lượt |
| Volume DB | fcaj-event-workshop-dynamodb-data |

## 4. Quy tắc dữ liệu và bảo vệ

- Mật khẩu băm bằng scrypt với salt riêng. Cookie HttpOnly `event_session` dùng chung hai role; server lưu hash token và kiểm phiên/quyền. Ghi sau login cần Origin hợp lệ và X-CSRF-Token; không lấy role/userId client gửi để cấp quyền.
- Booking dùng transaction **4 thao tác ghi + 1 ConditionCheck**: giảm chỗ có điều kiện, kiểm profile User hoạt động, tạo liên kết User/event, Ticket và idempotency. Thành công cùng nhau hoặc không ghi phần nào.
- Idempotency-Key là UUID v4: cùng User/key/nội dung trả 200 và vé đã lưu, tạo mới trả 201; key cũ khác nội dung bị từ chối. Không đổi key khi chưa rõ request trước đã lưu hay chưa.
- Backend dùng giờ server để kiểm salesOpenAt, trạng thái mở, số chỗ và thời điểm diễn ra. Dữ liệu legacy thiếu userId được giữ, không tự gán owner theo email trùng.
- Sửa User kiểm email duy nhất và version; vé cũ giữ thông tin lúc đăng ký. Xóa User khóa truy cập trước, hủy vé và trả chỗ một lần cho event còn hoạt động, giữ dữ liệu người khác.
- Xóa event chỉ dọn vé/ghi danh/idempotency của event, giữ tài khoản và event khác. DELETE User/event dọn theo lô, có thể trả 202 để tiếp tục; không mở khóa hoặc coi là hoàn tất khi chưa xong.
- Init mặc định chỉ tạo bảng nếu thiếu. Demo có ghế giả đã dùng nhưng không có vé tương ứng; không dùng số đó làm số người thật. Không seed đè, reset remainingSeats hoặc xóa volume. Test ghi local dùng bảng riêng; phạm vi test AWS có điều kiện được mô tả tại mục 8.

Nguồn chi tiết: [API contract 4.1](../docs/api-contract.md), [data model](../docs/data-model.md), [security](../docs/security.md). Các file này là chuẩn để sửa code/viết assertion, không sao chép schema dài vào nhật ký.

## 5. Nơi tìm mã nguồn và hướng dẫn

| Phần | File chính |
| --- | --- |
| HTTP và cấu hình SAM | [app.py](../backend/lambda/app.py), [template.yaml](../backend/template.yaml) |
| Account/session | [buyer_auth.py](../backend/lambda/buyer_auth.py), [session.py](../backend/lambda/session.py), [auth.py](../backend/lambda/auth.py) |
| Booking và truy cập DB | [booking.py](../backend/lambda/booking.py), [repository.py](../backend/lambda/repository.py), [buyer_repository.py](../backend/lambda/buyer_repository.py) |
| Quản trị/xóa | [admin_events.py](../backend/lambda/admin_events.py), [event_deletion.py](../backend/lambda/event_deletion.py), [admin_accounts.py](../backend/lambda/admin_accounts.py), [account_repository.py](../backend/lambda/account_repository.py) |
| UI | [App.tsx](../frontend/src/App.tsx), [AppShell.tsx](../frontend/src/components/AppShell.tsx), [AdminAccountsPage.tsx](../frontend/src/pages/admin/AdminAccountsPage.tsx) |
| Kiểm thử | tests/backend, tests/frontend, backend/tools/check_*; tests/load, tests/runner, tests/dashboard thuộc lab riêng |
| Hạ tầng AWS | [Terraform](../infra/providers.tf), [CloudFront/OAC](../infra/cloudfront.tf), [S3](../infra/s3.tf), [HTTP API](../infra/api_gateway.tf), [Lambda/IAM/log](../infra/lambda.tf), [DynamoDB](../infra/dynamodb.tf), [outputs](../infra/outputs.tf) và [kiểm kê sau thu hồi](../infra/verify_cleanup.ps1) |

Khởi động và lệnh kiểm tra xem [Backend README](../backend/README.md), [Frontend README](../frontend/README.md), [Runner README](../tests/runner/README.md). Thiết kế hiện hành **Sakura Night**, kính mờ/cánh hoa, có sáng/tối theo [DESIGN.md](../frontend/DESIGN.md). Cập nhật frontend đã được tích hợp ngày 04/11: điều chỉnh màu/bo góc và lưu tùy chọn; mặc định theme sáng, giữ giá trị đã lưu. Nguồn đọc/áp dụng cấu hình chung ở [appearance-preferences.ts](../frontend/src/lib/appearance-preferences.ts), khôi phục trước render.

## 6. Trạng thái và phần còn lại

- Làm việc tại `D:\aws-workshop\event-registration` trên nhánh **phuc**; đợt nâng cấp Test Lab ngày 13/11 được phát triển riêng từ f39a5cd và hợp nhất vào main, sau đó tích hợp vào nhánh làm việc. Cần kiểm tra lại trạng thái Git trước khi tiếp tục. Quy trình Git xem [git-workflow.md](../docs/git-workflow.md).
- **Ngày 04/11/2026:** đã tạo IAM chuyên dụng, bổ sung Terraform và cấu hình ứng dụng cho AWS, triển khai thử rồi dùng Terraform thu hồi toàn bộ tài nguyên đã triển khai trong lượt thử cùng ngày. Kết quả triển khai/thu hồi được xác nhận bổ sung ngày **11/11**; phạm vi kết quả là môi trường của lượt thử đó.
- Frontend sau tích hợp ngày **04/11** build thành công, lint exit 0 với hai cảnh báo Fast Refresh tại badge/button. Chưa kiểm thử lại tương tác giao diện mới bằng trình duyệt trong lượt tích hợp này.
- Kiểm tra local ngày **11/11**: 63 bài backend không DB đạt, 12 bài integration bỏ qua theo chế độ opt-in; Terraform fmt/validate đạt. Các kết quả này tách biệt với lượt triển khai AWS ngày 04/11.
- Kết quả đầy đủ với DynamoDB Local, HTTP/browser/SAM ngày **23/10** giữ đúng mốc lịch sử trong [WORKLOG](WORKLOG.md). Dữ liệu/bảng/volume local được giữ; không suy tình trạng process hiện tại từ kết quả cũ.
- Bộ Test Lab đã cập nhật API4.1/AWS ngày13/11; hỗ trợ pool User, gate mở bán, manifest/cleanup và dashboard. Phạm vi hiện hành ở mục8, thay các hướng dẫn local/v3 cũ.
- Bộ kiểm thử đã có hai lượt đặt vé nhỏ trên API 3.0 ngày **23/10** với audit khớp; [minh chứng](references/test-lab-local.md) giữ runId và số đo. Đây là dữ liệu lịch sử, chưa phải kết quả chạy lại API 4.1. Điều kiện tích hợp hiện hành ở mục 8.
- **Điểm tiếp tục từ 25/12/2026:** hạ tầng AWS đang chạy, phần nâng cấp giám sát đã triển khai theo [hướng dẫn cập nhật](../docs/aws-monitoring-rollout.md). Việc tiếp theo là tính lại chi phí từ số liệu thật; kế hoạch này chưa được duyệt. Mức độ đáp ứng từng yêu cầu workshop xem mục 5 của bản theo dõi phiên. Kế hoạch từng bước ở [bản theo dõi phiên](handoffs/2026-12-25-1109.md). Minh chứng demo, nội dung workshop và thu hồi hạ tầng làm ở giai đoạn sau; chương trình thực tập kéo dài tới cuối tháng 3/2027. Tài khoản root chỉ dùng để quản lý; việc triển khai và thu hồi dùng IAM user riêng, trên máy có Terraform state.
- **Điểm tiếp tục ghi ngày 13/11:** kiểm thử trong quota Lambda10 đã chốt, đối chiếu HTTP/CloudWatch và toàn vẹn dữ liệu; bài đọc100người đã đạt,500người không đạt do throttling. Giám sát có dashboard/hai alarm, chưa kiểm chứng SNS/email. Scan danh sách User/audit/dọn dữ liệu còn là giới hạn cần đánh giá. Số đo chi tiết xem WORKLOG13/11 và mục8.

## 7. Kế hoạch AWS và trạng thái triển khai thử

Kế hoạch được chốt ngày **30/10/2026** tại [aws-deployment-plan.md](../docs/aws-deployment-plan.md). Trạng thái dưới đây đã cập nhật theo công việc **04/11** và xác nhận ngày **11/11**; các mô tả chuẩn bị trong tài liệu kế hoạch/setup được đọc theo mốc lịch sử của chúng.

- **Nhiệm vụ 1:** triển khai ứng dụng React User/Admin trên S3 riêng tư + CloudFront/OAC; cùng hostname HTTPS chuyển `/api` tới HTTP API payload v2, Lambda Python 3.13 và DynamoDB PK/SK On-demand. Đã có mã Terraform và hoàn thành vòng triển khai thử/thu hồi; kết quả nghiệm thu chi tiết từng luồng User/Admin/booking cần được ghi nhận thêm.
- **Nhiệm vụ 2:** trên AWS có log Lambda giữ 7 ngày, [dashboard và bốn alarm](../infra/cloudwatch.tf) Errors, Duration, API 5xx, Throttles, gửi email qua SNS; triển khai ngày 25/12. Email thử bằng `set-alarm-state` đã về theo xác nhận của người triển khai. **Chưa chứng minh alarm tự bật khi có quá tải thật.** Script kiểm kê đã kiểm tra cả dashboard, alarm và SNS.

**Ứng dụng và hạ tầng đã có:** Terraform quản lý các thành phần AWS, IAM role/policy, log và xử lý đường dẫn CloudFront. Backend có chế độ AWS khi APP_ENV=aws hoặc chạy trong Lambda, dùng cơ chế credential chuẩn của SDK khi không chỉ định endpoint local; chế độ local giữ kiểm tra endpoint/bảng và credential giả. Origin/CORS, công cụ tạo Admin và script kiểm kê sau thu hồi đã được bổ sung. Các đường dẫn mã nguồn ở mục 5; nội dung công việc và nguồn hướng dẫn AWS/HashiCorp ở mục ngày 04/11 trong WORKLOG.

**Cách triển khai:** Terraform quản lý tạo/cấu hình/thu hồi hạ tầng và state local trên máy triển khai; SAM dùng build/local. GitHub Actions/OIDC là hướng tự động hóa về sau. CloudFront phân phối frontend, trình duyệt chạy React. Giữ dữ liệu local, state và tài nguyên ngoài phạm vi dự án khi triển khai thử.

**Tài khoản và xác thực — mốc setup 30/10:** tài khoản cá nhân Paid, credit 40 USD/hạn khoảng 05/2027 theo thông tin được cung cấp tại thời điểm đó; chưa đọc lại số dư. IAM user fcaj-project, profile fcaj-project-login và cầu nối fcaj-project dùng credential_process/credential tạm thời, STS đã được xác nhận khi setup. IAM chuyên dụng cho hoạt động triển khai được tạo thêm ngày 04/11. Không lưu Account ID/ARN đầy đủ, credential hoặc thông tin đăng nhập trong Git.

**Budget:** 10 USD/tháng; ngưỡng actual 30/50/80% (= 3/5/8 USD), forecast 100%; loại Credit/Refund để theo dõi chi phí trước bù trừ. Cấu hình ngưỡng/filter, việc lưu và email nhận cảnh báo đã có xác nhận ở mốc setup; chưa thử giao email. Budget có độ trễ và không tự chặn mọi chi phí.

**Công cụ — mốc setup 30/10:** AWS CLI 2.39.2, Terraform 1.17.1, Node 24.14.0, npm 11.9.0, SAM 1.167.0, Docker Linux 29.4.3, Compose 5.1.4; frontend build và SAM Python 3.13/x86_64 container build đã thành công. Lệnh và kết quả theo mốc nằm trong [aws-environment-setup.md](../docs/aws-environment-setup.md).

**Giới hạn giám sát xác định ngày 25/12:** alarm Errors không phát hiện HTTP 500/503 do backend tự trả, cũng không phát hiện request bị throttle; hai alarm API 5xx và Throttles được thêm để bù phần này, chưa thử với sự cố thật. Log Lambda không ghi đường dẫn hoặc nguồn gọi, API chưa đặt giới hạn số request riêng, nên khó truy nguồn một đợt tăng tải. `verify_cleanup.ps1` đã sửa lỗi báo sạch khi chưa đăng nhập; kết quả của bản cũ không dùng làm bằng chứng đã thu hồi. Nội dung hai IAM policy nằm trong `infra/iam-policies/`; [hướng dẫn tự triển khai](../docs/aws-deployment-guide.md) chưa thử trên tài khoản mới.

**Các điểm kỹ thuật còn lại:** CORS/Origin `*` đã được bỏ và kiểm tra trên AWS ngày 25/12; đóng gói dependency Lambda cần rà cho lần dựng mới. Hai bài test backend về độ dài mật khẩu không đạt vì quy định mật khẩu đã nới ngày 13/11 và được giữ nguyên. Npm audit ở mốc kiểm tra trước có 4 mục (1 low, 3 high) qua shadcn/registry/zod/deepmerge, chưa có bằng chứng xử lý; không tự dùng audit fix --force. Tiếp tục đối chiếu kết quả tải AWS với metric và chi phí thực tế theo phạm vi đã chốt.

Phạm vi kế hoạch đã chốt không cần xin duyệt lại; chỉ triển khai trong phạm vi được yêu cầu. Mốc dự kiến cũ là kết thúc sử dụng AWS sau **12/2026**; chưa chốt lại ngày thu hồi theo thời gian thực tập tới cuối tháng 3/2027; quản lý cả log/tài nguyên phụ và giữ dữ liệu cần thiết khi thu hồi, không tự đóng tài khoản hoặc xóa tài nguyên ngoài dự án. Chi phí đã sử dụng vẫn được tính, billing có độ trễ.

## 8. Test Lab AWS — trạng thái hiện hành 13/11/2026

Test Lab được nâng cấp trên feat/test-aws từ f39a5cd, tích hợp mã với ứng dụng trên main theo yêu cầu. Canonical API/schema vẫn là [contract4.1](../docs/api-contract.md), [data model](../docs/data-model.md), [security](../docs/security.md); không sửa chúng để khớp test. Hướng dẫn: [Runner README](../tests/runner/README.md), phạm vi: [AWS-TEST-PLAN](../tests/AWS-TEST-PLAN.md). Số đo theo từng run và nguồn ở mục13/11 trong WORKLOG.

| Nội dung | Trạng thái |
| --- | --- |
| Kiến trúc | Dashboard5174 → runner loopback3100 → k6 → CloudFront /api → API Gateway → Lambda → DynamoDB hiện tại. Dashboard không chạy shell hoặc giữ secret. SDK đọc metric/deployment/audit từ máy kiểm thử. |
| Mục tiêu dữ liệu | Theo yêu cầu13/11, test trên CHÍNH AWS ứng dụng; không tạo stack/bảng riêng. Ghi chỉ mở bằng xác nhận chính xác API/table/Lambda ARN, manifest từng run; local vẫn giữ guard bảng test riêng. |
| Khởi động | start-aws.ps1 đọc tọa độ từ Terraform state thư mục triển khai gốc, chỉ chọn output công khai; CheckOnly preflight không tạo dữ liệu. Sau destroy/apply chạy lại script, state trống không fallback URL cũ. |
| Xác thực | AWS CLI profile default dùng IAM user terraform-deployer tại máy kiểm thử; Admin website nhập kín. Adapter4.1 dùng event_session, identifier/password, CSRF/Origin, role và User profile hoạt động. Không cung cấp Admin/password trong Git. |
| Tài khoản | Pool Windows DPAPI trong tests/results, dùng lại User còn hợp lệ, thiếu tạo thêm. Mật khẩu User bản cũ chưa lưu không thể tự nhận lại. Event/key mới mỗi run; không dùng lại vé cũ để giả tải ghi mới. |
| Giới hạn | Tối đa500 VU,50.000 request đo, ramp540giây. Đọc giới hạn signup/login từ Lambda; hai IP limit đã là2.000/900giây, login mỗi email10. Không bỏ auth/rate limit hay giả source IP. |
| Đo và đối chiếu | Chuẩn bị/audit ngoài khoảng đo; gate API xác nhận event mở trước k6. Audit chỗ/vé/profile/reference/idempotency/ownership, lưu hash/LastModified trước-sau. Stopped/incomplete không phải passed. |
| Dashboard | Tiếng Việt, preset không tự chạy, lịch sử/JSON, latency/request và CloudWatch. Sơ đồ SVG chuyển động theo tiến độ tổng hợp, không phải trace hop AWS; reduced motion/mobile và trạng thái mất kết nối có kiểm tra fixture. |
| Cleanup | Theo manifest, xem kế hoạch trước, xác nhận runId/đúng môi trường, dừng runner và không có writer khác. API xóa event trước User với version và202; giữ User pool. Không truncate/xóa bảng/counter/ghế của dữ liệu khác; pending request chặn dọn. Chưa chạy cleanup AWS thật. |
| Bằng chứng | 48 unit đạt, k6 stub4request đạt, build/lint đạt; Chromium fixture5độ rộng đạt. AWS đọc10/100người và các bài đặt vé nhỏ đạt;500đọc/20tranh2vé không đạt vì HTTP503 kèm Lambda throttling. Xem WORKLOG để không nhầm audit đúng với tải đạt. |

**Giới hạn hạ tầng quan sát được:** account Lambda concurrency us-east-1=10, không đặt reserved concurrency, trần sync theo quota100request/giây. Quyết định hiện tại giữ10; không yêu cầu tăng quota hoặc bật provisioned concurrency. Hai alarm Errors/Duration có trong Terraform, nhưng quan sát chưa có action/SNS; chưa nghiệm thu giao email hay alarm Throttles/API5xx. Không kết luận autoscaling500người đạt.

**Tiếp tục:** giữ deployment ổn định khi đo, test nhỏ trước; phân tích lỗi từ report + CloudWatch, không bỏ lỗi để báo đạt. Dữ liệu test/report/pool local cần giữ, không tự cleanup hoặc destroy. Các cửa sổ làm riêng thư mục/nhánh; tránh cùng sửa nhật ký chung.
