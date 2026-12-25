# Hướng dẫn tự triển khai website lên AWS

Hướng dẫn dựng toàn bộ website đăng ký sự kiện trên một tài khoản AWS mới, từ lúc tải mã nguồn tới lúc tắt hệ thống. Các lệnh viết cho **Windows PowerShell**, chạy từ thư mục gốc của dự án nếu không ghi khác.

Hệ thống gồm: S3 lưu giao diện, CloudFront phân phối website qua HTTPS, API Gateway nhận yêu cầu, Lambda xử lý, DynamoDB lưu dữ liệu, CloudWatch theo dõi và SNS gửi email cảnh báo. Terraform tạo và xóa tất cả.

> Nhóm đã triển khai hệ thống này trên tài khoản của mình. Bản hướng dẫn gộp lại các bước đó và **chưa được chạy trọn vẹn trên một tài khoản hoàn toàn mới**.

## 1. Chuẩn bị

| Cần có | Ghi chú |
| --- | --- |
| Tài khoản AWS | Đã bật MFA cho root. Chỉ dùng root ở bước 2 |
| AWS CLI v2, Terraform từ 1.5 | Bản nhóm đã dùng: 2.39.2 và 1.17.1 |
| Node.js 20.19 trở lên hoặc từ 22.12 | Build giao diện; nhóm dùng 24.14.0 |
| Python 3.13 | Tạo tài khoản Admin |
| Git | Tải mã nguồn |

Hệ thống tính tiền theo mức sử dụng. Nên tạo ngân sách có email cảnh báo trong **AWS Budgets** trước khi bắt đầu, và tắt hệ thống theo bước 8 khi dùng xong. Budget chỉ báo, không tự chặn chi phí.

```powershell
git clone https://github.com/leanhquan0211/FCAJ-23521254-23521225.git event-registration
cd event-registration
```

## 2. Tạo quyền triển khai

Làm một lần trên AWS Console bằng tài khoản quản trị. Tên phải giữ đúng như dưới đây, vì mã Terraform và các policy tham chiếu tới nhau theo tên.

1. **IAM → Policies → Create policy → JSON:** dán nội dung [lambda-boundary.json](../infra/iam-policies/lambda-boundary.json), đặt tên `fcaj-project-lambda-boundary`. Policy này là mức quyền tối đa mà Lambda được phép có.
2. **IAM → Users → Create user:** tạo user `terraform-deployer`, bật quyền vào Console, bật MFA.
3. Gắn cho user này:
   - Policy có sẵn `PowerUserAccess`: tạo tài nguyên của các dịch vụ, không gồm quản lý IAM.
   - Policy có sẵn `SignInLocalDevelopmentAccess`: cho phép đăng nhập từ dòng lệnh.
   - Inline policy từ [deployer-lambda-role.json](../infra/iam-policies/deployer-lambda-role.json): chỉ cho quản lý đúng một role của Lambda.

Từ đây trở đi dùng `terraform-deployer`, không dùng root.

## 3. Đăng nhập từ máy

```powershell
aws login --profile fcaj-project-login --region us-east-1
aws configure set credential_process 'aws configure export-credentials --profile fcaj-project-login --format process' --profile fcaj-project
aws configure set region us-east-1 --profile fcaj-project
$env:AWS_PROFILE = 'fcaj-project'
aws sts get-caller-identity --query Arn --output text
```

**Đúng khi:** dòng cuối kết thúc bằng `user/terraform-deployer`. Nếu CLI hỏi cài thêm AWS skills hoặc MCP, chọn `n`. Không chạy riêng lệnh `export-credentials` vì nó in ra thông tin đăng nhập.

Biến `AWS_PROFILE` chỉ có trong cửa sổ PowerShell đang mở. Mở cửa sổ mới thì đặt lại.

## 4. Build giao diện

```powershell
Set-Content frontend\.env.local "VITE_DATA_MODE=api`nVITE_API_BASE_URL=/api" -Encoding ascii
npm.cmd --prefix frontend ci
npm.cmd --prefix frontend run build
Test-Path frontend\dist\index.html
```

**Đúng khi:** dòng cuối in `True`. Phải build trước khi chạy Terraform, vì Terraform tải các file trong `frontend\dist` lên S3.

## 5. Đưa lên AWS

Chép file cấu hình mẫu, rồi mở `infra\terraform.tfvars` và điền email nhận cảnh báo. File này không được đưa lên Git.

```powershell
Copy-Item infra\terraform.tfvars.example infra\terraform.tfvars
notepad infra\terraform.tfvars
```

```powershell
cd infra
terraform init
terraform plan -out "$env:TEMP\deploy.tfplan"
```

Đọc dòng `Plan:` ở cuối. Lần đầu phải là **0 to change, 0 to destroy**. Sau đó:

```powershell
terraform apply "$env:TEMP\deploy.tfplan"
Remove-Item "$env:TEMP\deploy.tfplan"
terraform output website_url
cd ..
```

CloudFront có thể cần nhiều phút để sẵn sàng. Mở hộp thư và bấm **Confirm subscription** trong email của AWS thì mới nhận được cảnh báo.

Terraform ghi những gì đã tạo vào `infra\terraform.tfstate`. **Giữ file này và sao lưu ở nơi riêng tư**: mất nó thì không cập nhật hoặc tắt hệ thống tự động được.

## 6. Tạo Admin và sự kiện đầu tiên

```powershell
python -m pip install -r backend\requirements.txt
$env:APP_ENV = 'aws'
python backend\tools\create_admin.py --table-name fcaj-project-events --username admin_test
Remove-Item Env:APP_ENV
```

Mật khẩu nhập trực tiếp trong terminal và không hiện ra. Nên dùng mật khẩu dài, vì website mở công khai.

Mở `website_url`, đăng nhập bằng tài khoản Admin, vào **Quản lý sự kiện → Thêm sự kiện**, điền thông tin và tích **Mở đăng ký tham gia**.

## 7. Kiểm tra

**Website:** mở một cửa sổ trình duyệt riêng tư, đăng ký tài khoản người dùng, chọn sự kiện, bấm **Đặt vé tham gia** rồi **Xác nhận đặt vé**. Vé phải hiện trong **Vé của tôi** và số chỗ còn lại giảm 1.

**API:**

```powershell
$web = terraform "-chdir=infra" output -raw website_url
curl.exe -s "$web/api/health"
curl.exe -s -o NUL -w "%{http_code}" -X POST -H "Origin: https://example.com" -H "Content-Type: application/json" --data '{\"identifier\":\"a@example.com\",\"password\":\"x\"}' "$web/api/auth/login"
```

Lệnh `health` phải trả `"status": "ok"`. Lệnh sau giả làm một website lạ và phải trả `403`.

**Giám sát:** mở dashboard bằng địa chỉ từ `terraform "-chdir=infra" output -raw cloudwatch_dashboard_url`. Số liệu xuất hiện sau vài phút.

**Email cảnh báo:** lệnh sau đổi tạm trạng thái alarm để thử email, không làm hỏng hệ thống.

```powershell
aws cloudwatch set-alarm-state --alarm-name fcaj-event-workshop-api-5xx --state-value ALARM --state-reason "Thu gui email canh bao"
```

## 8. Tắt hệ thống

Lệnh này **xóa toàn bộ dữ liệu trên AWS**, gồm tài khoản, sự kiện và vé. Lưu ảnh và số liệu cần giữ trước.

```powershell
cd infra
terraform plan -destroy
terraform destroy
powershell -ExecutionPolicy Bypass -File .\verify_cleanup.ps1
```

| Script kết thúc bằng | Nghĩa là |
| --- | --- |
| `SACH` | Đã dọn xong 10 nhóm tài nguyên được kiểm tra |
| `CON SOT` | Còn tài nguyên, xem tên được liệt kê |
| `CHUA KET LUAN DUOC` hoặc `DUNG LAI` | Chưa kiểm tra được, thường do hết phiên đăng nhập |

Xem lại trang Billing sau một vài ngày, vì chi phí hiện trễ. Policy và user ở bước 2 không do Terraform quản lý; xóa tay trong IAM nếu không dùng nữa.

## 9. Lỗi thường gặp

| Hiện tượng | Nguyên nhân | Cách xử lý |
| --- | --- | --- |
| `iam:CreateRole AccessDenied` | Thiếu policy ở bước 2 hoặc đặt sai tên | Kiểm tra lại hai tên `fcaj-project-lambda-boundary` và `terraform-deployer` |
| Website báo lỗi 503 "Cơ sở dữ liệu chưa sẵn sàng" | Đổi tên bảng hoặc Lambda sang tên không bắt đầu bằng `fcaj-project-`, bị policy chặn | Giữ tên mặc định |
| Website báo không kết nối được máy chủ | Bản build cũ còn trỏ về máy cá nhân, hoặc trình duyệt giữ file cũ | Build lại theo bước 4, chạy lại bước 5, tải lại trang bằng `Ctrl + F5` |
| Mở địa chỉ API Gateway thấy `Not Found` | API không có trang gốc | Dùng `/health`, hoặc `/api/health` qua website |
| "Nguồn gửi yêu cầu không được phép" | Gọi API từ địa chỉ khác website CloudFront | Dùng đúng `website_url` |
| Lỗi 503 khi rất đông người truy cập | Tài khoản AWS giới hạn số Lambda chạy cùng lúc; tài khoản của nhóm là 10 | Xem biểu đồ quá tải trên dashboard; xin tăng hạn mức trong Service Quotas nếu thật sự cần |
| `No module named 'botocore'` | Chưa cài thư viện Python | Chạy lệnh `pip install` ở bước 6 |
