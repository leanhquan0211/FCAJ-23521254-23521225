# Báo cáo thực tập — Bản nháp

## I. Giới thiệu công ty

### 1. Giới thiệu chung, lĩnh vực hoạt động

Amazon Web Services (AWS) là nền tảng điện toán đám mây của Amazon, cung cấp các dịch vụ như tính toán, lưu trữ, cơ sở dữ liệu, mạng, bảo mật và trí tuệ nhân tạo, tính phí theo mức sử dụng. Tại Việt Nam, AWS đã có edge location ở Hà Nội và TP. Hồ Chí Minh từ năm 2022 và ra mắt Local Zone đầu tiên tại Hà Nội vào năm 2026.

Đơn vị tiếp nhận thực tập là Công ty TNHH Amazon Web Services Việt Nam. Sinh viên tham gia chương trình First Cloud AI Journey (FCAJ), một chương trình phi lợi nhuận giúp sinh viên học và thực hành điện toán đám mây trên AWS thông qua lộ trình tự học và dự án thực tế theo nhóm.

### 2. Cơ cấu tổ chức

FCAJ là một chương trình đào tạo nên không chia phòng ban như doanh nghiệp, mà tổ chức theo vai trò. Cơ cấu của chương trình được thể hiện qua sơ đồ sau:

```
Amazon Web Services Việt Nam
└── Chương trình First Cloud AI Journey (FCAJ)
    ├── Trưởng bộ phận Kiến trúc giải pháp, AWS Việt Nam
    ├── Quản lý chương trình
    ├── Truyền thông và thiết kế nội dung
    ├── Mentor và đội ngũ tình nguyện viên
    └── Các nhóm thực tập sinh
```

Vai trò của từng bộ phận:

- **Trưởng bộ phận Kiến trúc giải pháp (Head of Solutions Architecture), AWS Việt Nam:** Nguyen Gia Hung, phụ trách chuyên môn và trực tiếp giới thiệu, chia sẻ về chương trình.
- **Quản lý chương trình (Program Manager):** Lữ Hoàn Thiện và Phong Pham, quản lý hoạt động của chương trình. Lữ Hoàn Thiện là người hướng dẫn sinh viên tại công ty.
- **Truyền thông và thiết kế nội dung (Media Manager & Content Designer):** Chau Bao, phụ trách hình ảnh và nội dung truyền thông của chương trình.
- **Mentor và đội ngũ tình nguyện viên:** hỗ trợ thực tập sinh khi gặp khó khăn trong quá trình thực hành, góp ý về kiến trúc và cách tiết kiệm chi phí AWS, hỗ trợ giới thiệu cơ hội thực tập và việc làm.
- **Các nhóm thực tập sinh:** mỗi nhóm thực hiện một dự án. Nhóm của sinh viên gồm hai thành viên, thực hiện dự án "Website đăng ký sự kiện serverless trên AWS".

## II. Giới thiệu công việc thực tập

### 1. Vị trí công việc

Vị trí thực tập: **Workforce Bootcamp – First Cloud AI Journey**.

Ở vị trí này, thực tập sinh học các dịch vụ AWS và áp dụng vào một dự án thực tế theo nhóm. Công việc trong kỳ thực tập thiên về hạ tầng đám mây: thiết kế kiến trúc, triển khai ứng dụng serverless lên AWS, giám sát hệ thống và kiểm thử tải. Nhiều nội dung gắn với mạng máy tính và bảo mật, như phân phối nội dung qua CloudFront, bắt buộc truy cập qua HTTPS, phân quyền bằng IAM và giới hạn số lần thử đăng nhập, đăng ký.

### 2. Phòng ban

FCAJ là chương trình đào tạo nên không chia phòng ban. Đơn vị làm việc của sinh viên gồm các thông tin sau:

- **Đơn vị:** chương trình First Cloud AI Journey (FCAJ), Amazon Web Services Việt Nam.
- **Người quản lý, hướng dẫn trực tiếp:** Lữ Hoàn Thiện, Quản lý chương trình.
- **Nhóm làm việc:** nhóm dự án gồm hai thành viên, được mentor hỗ trợ về chuyên môn.
- **Nơi làm việc:** tầng 26, Tháp Tài chính Bitexco, số 2 Hải Triều, phường Sài Gòn, TP. Hồ Chí Minh.

### 3. Nhiệm vụ chính

Trong thời gian thực tập, sinh viên cùng nhóm thực hiện dự án "Website đăng ký sự kiện serverless trên AWS". Các nhiệm vụ chính gồm:

1. **Tìm hiểu dịch vụ AWS và công cụ:** học các dịch vụ dùng trong dự án, gồm lưu trữ và phân phối nội dung (S3, CloudFront), xử lý yêu cầu (API Gateway, Lambda), lưu dữ liệu (DynamoDB), phân quyền (IAM), giám sát (CloudWatch), và quản lý hạ tầng bằng mã với Terraform.
2. **Phân tích bài toán và thiết kế giải pháp:** xác định yêu cầu của hệ thống đăng ký sự kiện, so sánh chi phí giữa các phương án, đề xuất kiến trúc và viết Proposal.
3. **Phát triển ứng dụng:** xây dựng chức năng cho người dùng và quản trị viên như xem sự kiện, đặt vé, quản lý sự kiện; đảm bảo không bán vượt số vé khi nhiều người đặt cùng lúc và bảo vệ phiên đăng nhập.
4. **Triển khai và vận hành trên AWS:** dựng hạ tầng bằng Terraform, theo dõi chi phí, giám sát hệ thống bằng CloudWatch và thu hồi tài nguyên khi không sử dụng.
5. **Kiểm thử:** kiểm thử chức năng và kiểm thử tải để đánh giá khả năng đáp ứng của hệ thống khi có nhiều người truy cập.
6. **Tham gia hoạt động của chương trình:** ghi Worklog hằng tuần, viết blog chia sẻ kiến thức và tham gia sự kiện.

### 4. Nhật ký thực tập

| Tuần | Thời gian | Nội dung công việc | Kết quả | Phân công |
| --- | --- | --- | --- | --- |
| 1 | 28/09 – 04/10 | Làm quen chương trình FCAJ; phân tích bài toán website đăng ký sự kiện; tìm hiểu cách xây dựng hệ thống chạy ổn định trên AWS; viết Proposal | Proposal đầu tiên với kiến trúc dùng máy chủ ảo (EC2) và cơ sở dữ liệu quan hệ (RDS); xác định các tình huống cần kiểm tra, như nhiều người cùng giành những vé cuối cùng | Cả hai |
| 2 | 05/10 – 11/10 | So sánh chi phí giữa các phương án; chuyển sang kiến trúc serverless (không phải tự quản lý máy chủ); lập kế hoạch thực hiện; chuẩn bị môi trường phát triển trên máy cá nhân | Chốt kiến trúc gồm S3, CloudFront, API Gateway, Lambda và DynamoDB; chạy thử được bản mẫu của website trên máy cá nhân | Cả hai |
| 3 | 12/10 – 18/10 | Xây dựng phần dành cho quản trị viên: đăng nhập, tạo, sửa, xóa sự kiện, mở và đóng đăng ký; bảo vệ phiên đăng nhập trước kiểu tấn công giả mạo yêu cầu | Quản trị viên quản lý được sự kiện; giao diện hiển thị tốt trên cả điện thoại và máy tính | Cả hai |
| 4 | 19/10 – 25/10 | Xây dựng phần dành cho người dùng: tạo tài khoản, đặt vé, xem vé đã đặt, hẹn giờ mở bán; chống đặt trùng khi người dùng bấm gửi nhiều lần; chuẩn bị công cụ giả lập nhiều người truy cập cùng lúc; tham gia FCAJ Meet Up ngày 24/10 | Website có đủ luồng chính từ xem sự kiện đến đặt vé; không xảy ra đặt trùng hay bán vượt số vé trong các lần thử | Cả hai |
| 5 | 26/10 – 01/11 | Lập kế hoạch đưa website lên AWS và ước tính chi phí; tạo tài khoản quản trị có xác thực hai lớp; đặt cảnh báo chi phí; thiết kế lại giao diện | Có kế hoạch triển khai và hướng dẫn cài đặt môi trường; nhận cảnh báo khi chi phí vượt 10 USD/tháng; giao diện mới cho website | Cả hai |
| 6 | 02/11 – 08/11 | Viết mã Terraform để tạo hạ tầng AWS tự động; chỉnh ứng dụng để chạy được cả trên máy cá nhân lẫn trên AWS; triển khai thử, sau đó xóa tài nguyên để tránh phát sinh phí | Website chạy được trên Internet qua CloudFront, người dùng đăng ký và đăng nhập được; toàn bộ tài nguyên được xóa sạch sau khi thử | Cả hai |
| 7 | 09/11 – 15/11 | Tạo bảng theo dõi và cảnh báo trên CloudWatch; kiểm thử tải trên AWS bằng cách giả lập nhiều người xem sự kiện và đặt vé cùng lúc | Hệ thống phục vụ tốt 100 người xem cùng lúc; ở mức 500 người, khoảng một nửa yêu cầu bị từ chối do giới hạn số lượt xử lý chạy song song của Lambda trên tài khoản; khi nhiều người đặt vé cùng lúc, số vé bán ra vẫn đúng | Cả hai |
| 8 | 16/11 – 22/11 | Tìm hiểu dịch vụ Amazon ECS Gateway; viết bài chia sẻ kèm sơ đồ minh họa | Bài viết được đăng trên nhóm Facebook AWS Study Group ngày 20/11 | Phúc |
| 9 | 23/11 – 29/11 | … | … | … |
| 10 | 30/11 – 06/12 | … | … | … |
| 11 | 07/12 – 13/12 | … | … | … |
| 12 | 14/12 – 20/12 | … | … | … |
| 13 | 21/12 – 26/12 | … | … | … |

---

## III. Nội dung thực tập chi tiết

### 1. Tuần 1 — Làm quen FCAJ và xây dựng Proposal

- **Nội dung chính:** Làm quen với chương trình FCAJ, phân tích bài toán website đăng ký sự kiện và viết Proposal cho dự án.
- **Quá trình:**
  - Tìm hiểu nội quy, nguồn tài liệu học tập, cách ghi Worklog và cách trình bày Workshop của chương trình.
  - Xác định các chức năng chính của website: xem sự kiện, đăng ký tham gia, quản lý sự kiện và số chỗ. Ứng dụng được giữ ở mức đơn giản để tập trung vào phần hạ tầng AWS.
  - Tìm hiểu các cách giúp hệ thống chạy ổn định: chia tải giữa nhiều máy chủ (Application Load Balancer), tự tăng giảm số máy chủ theo lượng truy cập (Auto Scaling), giám sát và cảnh báo (CloudWatch, SNS), tự động đưa phiên bản mới lên hệ thống (CI/CD).
  - Lập kiến trúc đề xuất và danh sách các tình huống cần kiểm tra.
- **Kết quả:**
  - Hoàn thành Proposal với kiến trúc ban đầu: giao diện chạy trên Vercel, phần xử lý chạy trên máy chủ ảo EC2 phía sau bộ chia tải, dữ liệu lưu trên cơ sở dữ liệu RDS PostgreSQL.
  - Xác định hai vấn đề cần kiểm chứng: hệ thống có thể mở rộng không kịp khi lượng truy cập tăng đột ngột, và dữ liệu có thể sai khi nhiều người cùng đăng ký những chỗ cuối cùng.
  - Chọn cách kiểm soát chi phí: phát triển trên máy cá nhân, chỉ tạo tài nguyên AWS khi cần thử nghiệm và xóa ngay sau đó bằng Terraform.

### 2. Tuần 2 — Chuyển sang kiến trúc serverless và dựng môi trường local

- **Nội dung chính:** Điều chỉnh kiến trúc cho phù hợp với ngân sách, lập kế hoạch thực hiện dự án và chuẩn bị môi trường phát triển trên máy cá nhân.
- **Quá trình:**
  - So sánh chi phí giữa phương án chạy ứng dụng bằng container và phương án serverless. Phương án serverless chỉ tính phí theo số yêu cầu thực tế nên phù hợp hơn với ngân sách học tập.
  - Xác định vai trò của từng dịch vụ: S3 lưu giao diện web, CloudFront đưa giao diện đến người dùng, API Gateway nhận yêu cầu, Lambda xử lý yêu cầu, DynamoDB lưu dữ liệu.
  - Chọn cách chống bán vượt số chỗ: việc cập nhật số chỗ đã dùng và việc tạo bản đăng ký được gộp vào cùng một giao dịch (transaction). Nếu một bước thất bại thì cả giao dịch bị hủy, dữ liệu không bị lệch.
  - Lập kế hoạch thực hiện trong 8 tuần và 5 tình huống kiểm thử: tranh những chỗ cuối cùng, gửi lại yêu cầu đăng ký, lượng truy cập tăng rồi giảm, truy cập chức năng quản trị khi không có quyền, đưa lên phiên bản lỗi rồi quay lại bản cũ.
  - Cài đặt môi trường phát triển: chạy cơ sở dữ liệu DynamoDB Local bằng Docker, chạy thử API mẫu và giao diện mẫu.
- **Kết quả:**
  - Chốt kiến trúc serverless gồm S3, CloudFront, API Gateway, Lambda và DynamoDB; dùng Terraform để quản lý hạ tầng.
  - Có kế hoạch 8 tuần và bộ tình huống kiểm thử kèm tiêu chí đánh giá.
  - Môi trường phát triển chạy được trên máy cá nhân: giao diện mẫu gọi được API mẫu, dữ liệu vẫn còn sau khi khởi động lại.

### 3. Tuần 3 — Chức năng quản trị sự kiện và bảo mật phiên

- **Nội dung chính:** Xây dựng phần dành cho quản trị viên và bảo vệ phiên đăng nhập.
- **Quá trình:**
  - Phân tích hai nhóm người dùng là người tham gia và quản trị viên; xác định thao tác nào cần đăng nhập và cần kiểm tra quyền.
  - Thống nhất các quy tắc quản lý sự kiện: không cho xóa sự kiện đã có người đăng ký, không cho giảm sức chứa xuống dưới số chỗ đã dùng.
  - Làm giao diện danh sách, tìm kiếm, thêm, sửa, xóa sự kiện và mở, đóng đăng ký; kết nối giao diện với API.
  - Bảo vệ phiên đăng nhập: lưu phiên trong cookie mà mã JavaScript trên trang không đọc được (HttpOnly), kiểm tra nguồn gửi yêu cầu để chặn kiểu tấn công giả mạo yêu cầu (CSRF).
  - Kiểm tra lại các chức năng trên máy cá nhân và trên nhiều kích thước màn hình.
- **Kết quả:**
  - Quản trị viên đăng nhập, quản lý sự kiện và đăng xuất được; phiên đăng nhập vẫn được giữ khi tải lại trang.
  - Quyền quản trị được kiểm tra ở phía máy chủ, không phụ thuộc vào lựa chọn trên giao diện.
  - Các tình huống tranh chỗ cuối cùng, trùng email, truy cập không đủ quyền và hai người cùng sửa một sự kiện đều được kiểm tra tự động và cho kết quả đúng.
  - Giao diện hiển thị tốt trên cả điện thoại và máy tính.

### 4. Tuần 4 — Tài khoản người dùng, đặt vé, chống trùng và bộ kiểm thử tải

- **Nội dung chính:** Xây dựng phần dành cho người tham gia, hoàn thiện luồng đặt vé, chuẩn bị công cụ kiểm thử tải và tham gia buổi FCAJ Meet Up.
- **Quá trình:**
  - Làm chức năng tạo tài khoản, đăng nhập và trang "Vé của tôi". Mỗi vé gắn với một tài khoản, người dùng chỉ xem được vé của mình.
  - Thêm giờ mở bán: trước giờ mở bán, hệ thống không nhận đặt vé.
  - Chống tạo vé trùng: mỗi lần đặt vé mang một mã riêng (Idempotency-Key). Khi người dùng bấm gửi nhiều lần hoặc mạng chập chờn khiến yêu cầu bị gửi lại, hệ thống vẫn chỉ tạo một vé.
  - Gộp trang đăng nhập cho người dùng và quản trị viên, tự chuyển đến đúng trang theo vai trò; thêm thanh điều hướng dùng được trên cả máy tính và điện thoại.
  - Mở rộng chức năng quản trị: tìm kiếm, sửa, xóa tài khoản người dùng. Khi xóa tài khoản hoặc sự kiện, vé và số chỗ được cập nhật tương ứng.
  - Xây dựng công cụ kiểm thử tải bằng k6 để giả lập nhiều người truy cập cùng lúc, kèm giao diện riêng để chạy, dừng và theo dõi kết quả.
  - Tham gia FCAJ Meet Up ngày 24/10: nghe mentor chia sẻ về ứng dụng AI trong phỏng vấn ứng viên, cách xây dựng sản phẩm cùng Kiro Crew và AWS AI PenTesting.
- **Kết quả:**
  - Website có đủ luồng chính: xem sự kiện, tạo tài khoản, đặt vé và xem vé đã đặt.
  - Không xảy ra đặt trùng hay bán vượt số vé trong các lần thử.
  - Công cụ kiểm thử tải chạy được trên máy cá nhân, sẵn sàng dùng khi hệ thống được đưa lên AWS.
  - Có thêm góc nhìn về cách đưa AI vào sản phẩm thực tế và vào việc kiểm tra bảo mật ứng dụng.

### 5. Tuần 5 — Kế hoạch triển khai AWS, chi phí và thiết kế lại giao diện

- **Nội dung chính:** Chuẩn bị đưa website từ máy cá nhân lên AWS: lập kế hoạch, ước tính chi phí, chuẩn bị tài khoản và công cụ; thiết kế lại giao diện.
- **Quá trình:**
  - Rà lại ứng dụng, xác định những phần cần thay đổi khi chạy trên AWS.
  - Thống nhất thứ tự thực hiện: đưa ứng dụng lên chạy được trước, thêm giám sát và cảnh báo sau.
  - Ước tính chi phí theo ngân sách học tập; tạo ngân sách trên AWS Budgets để nhận cảnh báo khi chi phí vượt 10 USD/tháng.
  - Tạo tài khoản IAM riêng để triển khai, bật xác thực hai lớp (MFA); cài đặt công cụ và đăng nhập AWS CLI trên máy dùng để triển khai.
  - Kiểm tra việc đóng gói giao diện và phần xử lý trên máy triển khai.
  - Thiết kế lại giao diện website với phong cách mới, cho phép người dùng chỉnh màu sắc, độ bo góc và lưu lại lựa chọn hiển thị.
- **Kết quả:**
  - Có tài liệu kế hoạch triển khai và hướng dẫn chuẩn bị môi trường, gồm cả cách kiểm tra và thu hồi tài nguyên sau khi thử.
  - Máy triển khai sẵn sàng: đăng nhập được AWS, đóng gói ứng dụng thành công.
  - Chi phí được theo dõi bằng cảnh báo ngân sách.
  - Website có giao diện mới.

### 6. Tuần 6 — Triển khai hạ tầng bằng Terraform và thu hồi

- **Nội dung chính:** Viết mã hạ tầng bằng Terraform, đưa website lên AWS lần đầu và thu hồi tài nguyên sau khi thử.
- **Quá trình:**
  - Viết mã Terraform tạo toàn bộ hạ tầng: bảng DynamoDB, hàm Lambda, API Gateway, kho S3 chứa giao diện và CloudFront. Kho S3 không mở công khai, chỉ CloudFront được phép đọc (OAC).
  - Chỉnh ứng dụng để chạy được ở cả hai nơi: trên máy cá nhân dùng DynamoDB Local, trên AWS dùng bảng DynamoDB thật. Giao diện gọi API qua đường dẫn /api của CloudFront, nhờ đó trình duyệt chỉ làm việc với một địa chỉ duy nhất.
  - Triển khai thử và xử lý các lỗi phát sinh. Ví dụ: tài khoản AWS dùng cho dự án có giới hạn quyền (Permissions Boundary) bắt buộc tên tài nguyên theo quy tắc riêng, nên phải đổi tên bảng và hàm Lambda; trình duyệt và CloudFront còn giữ bản giao diện cũ nên phải xóa bộ nhớ đệm.
  - Xóa toàn bộ tài nguyên bằng Terraform và viết script tự kiểm tra xem còn tài nguyên nào sót lại.
  - Tìm hiểu GitHub Actions để tự động hóa việc kiểm tra và triển khai ở giai đoạn sau.
- **Kết quả:**
  - Website chạy được trên Internet qua HTTPS bằng CloudFront; người dùng đăng ký, đăng nhập được, dữ liệu được lưu đúng trên DynamoDB.
  - Sau khi thử, toàn bộ tài nguyên được xóa sạch, script kiểm tra không phát hiện tài nguyên nào còn sót.
  - Hạ tầng có thể tạo và xóa lại bằng Terraform, giúp chỉ phát sinh chi phí trong lúc thử nghiệm.

### 7. Tuần 7 — Giám sát CloudWatch và kiểm thử tải trên AWS

- **Nội dung chính:** Thêm công cụ giám sát hệ thống và kiểm thử khả năng chịu tải của website trên AWS.
- **Quá trình:**
  - Kiểm tra lại các chức năng phía máy chủ trên máy cá nhân và kiểm tra tính hợp lệ của mã Terraform.
  - Tạo bảng theo dõi (dashboard) trên CloudWatch, hiển thị số lượt gọi, số lỗi, thời gian phản hồi và nhật ký lỗi; tạo hai cảnh báo khi hệ thống có lỗi và khi phản hồi chậm từ 3 giây trở lên.
  - Nâng cấp công cụ kiểm thử để chạy với website trên AWS: tự chuẩn bị tài khoản và sự kiện thử, theo dõi tiến độ, kiểm tra lại dữ liệu sau mỗi lượt.
  - Chạy các bài thử: nhiều người cùng xem danh sách sự kiện (10, 100 và 500 người) và nhiều người cùng giành một số ít vé.
  - Đối chiếu kết quả với số liệu trên CloudWatch để tìm nguyên nhân lỗi.
- **Kết quả:**
  - Hệ thống phục vụ tốt 100 người cùng xem sự kiện, không có yêu cầu nào bị lỗi.
  - Ở mức 500 người, khoảng một nửa số yêu cầu bị từ chối. Nguyên nhân là tài khoản AWS chỉ cho phép tối đa 10 lượt xử lý Lambda chạy cùng lúc, các yêu cầu vượt mức bị từ chối. Mức giới hạn này có thể xin AWS nâng thêm; trong dự án, nhóm giữ nguyên mức hiện tại.
  - Khi nhiều người cùng đặt vé, số vé bán ra và số chỗ còn lại luôn đúng, không bán vượt. Tuy vậy, ở các lượt đông người vẫn có một số yêu cầu bị lỗi do cùng giới hạn trên.
  - Hai cảnh báo đã được tạo nhưng chưa được cài đặt gửi thông báo, ví dụ qua email.

### 8. Tuần 8 — Tìm hiểu Amazon ECS Gateway và viết bài chia sẻ

- **Nội dung chính:** Tìm hiểu tính năng Amazon ECS Gateway và viết bài chia sẻ kiến thức cho cộng đồng.
- **Quá trình:**
  - Đọc bài công bố của AWS và tài liệu hướng dẫn của Amazon ECS về ECS Gateway.
  - Viết bài bằng tiếng Việt, giải thích vấn đề ECS Gateway giải quyết và cách hoạt động.
  - Vẽ sơ đồ minh họa bằng draw.io với bộ biểu tượng của AWS.
  - Đăng bài lên nhóm Facebook AWS Study Group.
- **Kết quả:**
  - Hiểu vấn đề ECS Gateway giải quyết: khi mỗi dịch vụ ECS phải tự dựng đường vào cho lưu lượng từ bên ngoài (ingress), việc cấu hình vừa tốn thời gian vừa dễ thiếu nhất quán. ECS Gateway tự động hóa việc này: đội nền tảng thiết lập một lần, các đội ứng dụng chỉ cần kết nối dịch vụ vào.
  - Phân biệt được ECS Gateway là một lớp tự động hóa, không phải một loại bộ cân bằng tải mới.
  - Bài viết được đăng ngày 20/11, kèm sơ đồ minh họa.

### 9. Tuần 9 — …

- **Nội dung chính:** …
- **Quá trình:** …
- **Kết quả:** …

### 10. Tuần 10 — …

- **Nội dung chính:** …
- **Quá trình:** …
- **Kết quả:** …

### 11. Tuần 11 — …

- **Nội dung chính:** …
- **Quá trình:** …
- **Kết quả:** …

### 12. Tuần 12 — …

- **Nội dung chính:** …
- **Quá trình:** …
- **Kết quả:** …

### 13. Tuần 13 — …

- **Nội dung chính:** …
- **Quá trình:** …
- **Kết quả:** …

---

## IV. Kết luận

…
