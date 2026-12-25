# Đưa phần giám sát mới lên AWS

Dành cho người giữ Terraform state và dùng IAM user triển khai. Soạn ngày 25/12/2026. Bước 1 đến 4 **đã chạy trên AWS ngày 25/12/2026** với hệ thống đang hoạt động: `4 added, 5 changed, 0 destroyed`. Phần dựng lại từ đầu và Bước 5 chưa chạy.

## Thay đổi trong đợt này

- Thêm hai alarm: API trả lỗi 5xx và Lambda từ chối request vì quá tải.
- Bốn alarm gửi email qua SNS khi có sự cố và khi trở lại bình thường.
- Dashboard thêm biểu đồ quá tải; ba ô số tính theo cả khoảng thời gian đang xem.
- API chỉ nhận thao tác ghi từ website CloudFront của dự án, không còn nhận mọi nguồn (`*`).
- `verify_cleanup.ps1` báo lỗi khi chưa đăng nhập, không còn báo sạch sai.

**Tình trạng ngày 25/12:** Console cho thấy Lambda, dashboard và hai alarm cũ vẫn còn, nên đây là lượt **cập nhật**, không phải dựng lại từ đầu.

## Bước 1. Chuẩn bị

Lấy xong ảnh minh chứng của hệ thống hiện tại rồi mới làm, vì đợt này thay đổi dashboard. Sao lưu file state ra nơi riêng tư, không đưa lên Git.

```powershell
cd D:\aws-workshop\event-registration
git status --short
git switch phuc
git pull --ff-only origin phuc
Copy-Item infra\terraform.tfstate "$HOME\terraform.tfstate.backup-2512"
```

Nếu `git status` hiện thay đổi chưa lưu hoặc `pull` báo lỗi thì dừng, không reset hay xóa.

Tạo file `infra\terraform.tfvars` nếu chưa có, theo mẫu [terraform.tfvars.example](../infra/terraform.tfvars.example), rồi điền email nhận cảnh báo. Nếu file cũ có dòng `allowed_origins = "*"` thì xóa dòng đó.

Kiểm tra `frontend\dist\index.html` có tồn tại. Nếu có thì giữ nguyên, không build lại, vì giao diện không đổi trong đợt này. **Nếu thư mục `dist` trống, Terraform sẽ xóa các file website trên S3.** Khi thiếu, đặt trong `frontend\.env.local` hai dòng `VITE_DATA_MODE=api` và `VITE_API_BASE_URL=/api`, rồi build:

```powershell
cd frontend
npm.cmd ci
npm.cmd run build
cd ..
```

## Bước 2. Xem trước

```powershell
cd infra
terraform init
terraform plan -out "$env:TEMP\monitoring.tfplan"
```

| Tình trạng trước đó | Kết quả mong đợi |
| --- | --- |
| Hệ thống đang chạy | Tạo mới SNS topic, đăng ký email và 2 alarm; sửa API Gateway, Lambda, dashboard và 2 alarm cũ; **0 to destroy** |
| Đã thu hồi hết | Chỉ có tạo mới; **0 to change, 0 to destroy** |

Dừng lại và gửi phần tóm tắt nếu thấy bất kỳ dòng destroy nào, nhất là với bảng DynamoDB, hoặc nếu hệ thống đang chạy mà plan đòi tạo mới toàn bộ. Khi gửi, che Account ID.

## Bước 3. Triển khai

```powershell
terraform apply "$env:TEMP\monitoring.tfplan"
Remove-Item "$env:TEMP\monitoring.tfplan"
```

- Báo thiếu quyền `SNS:...`: người giữ tài khoản cấp thêm quyền SNS cho IAM user triển khai, sau đó chạy lại từ bước 2.
- Mở hộp thư, bấm **Confirm subscription** trong email của AWS. Chưa bấm thì không nhận được cảnh báo; kiểm tra cả mục thư rác.

**Chỉ khi dựng lại từ đầu:** bảng dữ liệu trống nên cần tạo tài khoản Admin. Mật khẩu nhập trực tiếp trong terminal.

```powershell
cd ..
python -m pip install -r backend\requirements.txt
$env:APP_ENV = "aws"
python backend\tools\create_admin.py --table-name fcaj-project-events --username admin_test
Remove-Item Env:APP_ENV
cd infra
```

Sau đó đăng nhập website bằng tài khoản này và tạo sự kiện mẫu.

## Bước 4. Kiểm tra

1. Mở `terraform output -raw website_url`: đăng nhập, đặt một vé. Nếu báo "Nguồn gửi yêu cầu không được phép" thì dừng và báo lại.
2. Mở `terraform output -raw cloudwatch_dashboard_url`: chờ vài phút, các ô số và biểu đồ có dữ liệu.
3. Thử đường gửi email. Lệnh này chỉ đổi tạm trạng thái alarm, không làm hỏng hệ thống:

```powershell
aws cloudwatch set-alarm-state --region us-east-1 --alarm-name fcaj-event-workshop-api-5xx --state-value ALARM --state-reason "Thu gui email canh bao"
```

Email cảnh báo phải về trong vài phút. Phép thử này chỉ chứng minh email gửi được. Việc alarm tự phát hiện lỗi thật cần một bài quá tải nhỏ, thống nhất trước khi chạy.

## Bước 5. Khi tắt hệ thống

Chỉ làm khi đã đủ ảnh và video minh chứng và nhóm đã chốt ngày tắt.

```powershell
terraform plan -destroy
terraform destroy
powershell -ExecutionPolicy Bypass -File .\verify_cleanup.ps1
```

Script kết thúc bằng dòng `SACH` mới là đã dọn xong. `CON SOT` là còn tài nguyên, `CHUA KET LUAN DUOC` hoặc `DUNG LAI` là chưa kiểm tra được.

## Nguồn tham khảo

- [AWS — SetAlarmState](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_SetAlarmState.html)
- [AWS — Amazon SNS email subscription](https://docs.aws.amazon.com/sns/latest/dg/sns-email-notifications.html)
