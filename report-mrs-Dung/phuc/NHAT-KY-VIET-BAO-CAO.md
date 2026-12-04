# Nhật ký viết báo cáo thực tập — Phúc

File ghi nhớ cho mọi cửa sổ chat cùng viết báo cáo. **Đọc file này trước khi làm tiếp.** Cập nhật mục 4, 5 và 6 sau mỗi phiên.

---

## 1. Mục tiêu và phạm vi

- **Mục tiêu chung:** viết báo cáo thực tập doanh nghiệp của Trương Trọng Phúc (MSSV 23521225), nộp cho cô Trần Thị Dung (GVHD) và bảo vệ trước hội đồng khoa MMT&TT, UIT, **ngay học kỳ này**.
- **Mục tiêu phiên hiện tại:** hoàn thành nội dung theo dàn ý của cô Dung trong [BAN-NHAP-BAO-CAO.md](BAN-NHAP-BAO-CAO.md). Bản nháp là nguyên liệu để sau đó chuyển sang Word.
- **Không thuộc phạm vi phiên này:** định dạng Word, slide bảo vệ, video demo.

## 2. Bối cảnh và quyết định đã chốt

| Ngày | Quyết định |
| --- | --- |
| 04/12/2026 | Báo cáo **cá nhân**. Lê Anh Quân không đăng ký môn kỳ này, sẽ báo cáo kỳ sau với cuốn riêng. Báo cáo của Phúc ghi rõ đây là **dự án nhóm 2 người**, có bảng phân công. |
| 04/12/2026 | Viết nháp bằng Markdown trước, bám sát dàn ý trong [mrs-dung-note](../mrs-dung-note). Sau đó mới chuyển vào mẫu [BaoCaoTTDN.docx](BaoCaoTTDN.docx). |
| 04/12/2026 | Thư mục `phuc/` dành cho báo cáo của Phúc. Thư mục `quan/` để Quân dùng kỳ sau. |
| 04/12/2026 | **Bản nháp chỉ chứa các mục nội dung I–IV trong ghi chú của cô Dung.** Trang bìa và mục lục để khi chuyển sang Word. Không đưa vào bản nháp các phần của mẫu Word (phiếu xác nhận, ngày sinh, lời cảm ơn, danh mục, tài liệu tham khảo), không ghi nhãn, nguồn hay câu hỏi. Chỗ chưa có dữ liệu để "…". Nguồn và câu hỏi ghi ở file này. Chương III đi theo từng dòng (từng tuần) của bảng nhật ký. |
| 04/12/2026 | **Phân công:** hai thành viên cùng lên ý tưởng, cùng đề xuất và cùng thực hiện, mỗi người một máy nhưng ngồi cạnh nhau, làm việc chung, nên không chia đầu mối. Cột Phân công ghi **"Cả hai"** cho mọi công việc dự án; chỉ hoạt động cá nhân (blog, sự kiện) ghi riêng tên. Commit đứng tên người đang thao tác trên máy đó, không dùng làm căn cứ phân công. |
| 04/12/2026 | **Văn phong:** gần gũi, dễ hiểu như học sinh cấp 3 tập viết báo cáo, không quá học thuật nhưng nghiêm túc. Viết khách quan, không có yếu tố con người (xem mục 7). |

**Dàn ý của cô Dung:** Trang bìa → Mục lục → I. Giới thiệu công ty (giới thiệu chung, lĩnh vực; cơ cấu tổ chức) → II. Giới thiệu công việc thực tập (vị trí, phòng ban, nhiệm vụ chính, bảng nhật ký gồm thời gian / nội dung / kết quả / phân công) → III. Nội dung chi tiết (mỗi mục nhật ký: nội dung chính, quá trình, kết quả) → IV. Kết luận.

**Quy định của khoa** (quy trình MMT&TT năm 2019, có thể đã đổi; yêu cầu của cô Dung là chuẩn):

- Điểm: 40% điểm quá trình (GVHD và CBHD) + 60% điểm hội đồng.
- Buổi bảo vệ: slide tối đa 15 phút, khuyến khích demo, sau đó vấn đáp.
- Phiếu đánh giá của công ty và của GVHD kẹp sau cuốn báo cáo.
- Nội dung thực tập phải liên quan tới ngành MMT&TT. Nên nhấn vào phần mạng và bảo mật: CDN, HTTPS, OAC, CORS, CSRF, IAM, rate limit, giám sát.

## 3. Nguồn dữ liệu

| Nguồn | Dùng cho |
| --- | --- |
| [project-worklog/WORKLOG.md](../../project-worklog/WORKLOG.md) | Công việc dự án theo ngày, số liệu kiểm thử, tài liệu tham khảo |
| [project-worklog/PROJECT_CONTEXT.md](../../project-worklog/PROJECT_CONTEXT.md) | Kiến trúc, trạng thái, hạn chế còn lại |
| Worklog FCAJ của Phúc: `D:\You Are Here\HK_VII\FCAJ - Internship\Report Template\fcj-workshop-template\content\` | Bảng nhật ký theo tuần, blog, sự kiện |
| [docs/](../../docs/) | API contract, data model, bảo mật, kế hoạch AWS, báo cáo triển khai 04/11 |
| Lịch sử git (`git log`) | Đối chiếu phân công: Phúc là `Phuctt205dev`, Quân là `leanhquan0211` |
| Mẫu [BaoCaoTTDN.docx](BaoCaoTTDN.docx) (do Quân tạo) | Định dạng cuối: bìa, phiếu xác nhận, phiếu nhận xét GVHD, mục lục, IEEE |

### Nguồn cho từng mục của bản nháp

| Mục | Nguồn |
| --- | --- |
| I.1 đoạn 1 (AWS) | Nhóm dịch vụ: menu trang https://aws.amazon.com/what-is-aws/ (Compute, Storage, Databases, Networking & Content Delivery, Security & Identity, Analytics, Artificial Intelligence) · Tính phí theo mức dùng: https://aws.amazon.com/pricing/ ("pay-as-you-go approach for pricing for the vast majority of our cloud services") |
| I.1 đoạn 2 (AWS Việt Nam) | Edge location, đăng 26/08/2022: https://aws.amazon.com/about-aws/whats-new/2022/08/aws-new-edge-locations-vietnam/ · Local Zone Hà Nội, 19/06/2026, "the first in Vietnam": https://www.aboutamazon.sg/news/aws/amazon-web-services-launches-local-zone-in-hanoi-vietnam · AWS Academy, AWS re/Start 12 tuần (bài phỏng vấn VIR ngày 19/04/2023): https://vir.com.vn/aws-dreaming-big-for-vietnams-cloud-aspirations-101255.html |
| I.1 đoạn 3 (pháp nhân, FCAJ) | Tên pháp nhân: https://aws.amazon.com/legal/marketingentities/ (bản tiếng Anh) và mẫu báo cáo chính thức https://workshop-sample.awsfcaj.com/ ("Amazon Web Services Viet Nam Company Limited", vị trí "Workforce Bootcamp - First Cloud AI Journey") · Mô tả FCAJ, sáu học phần, phi lợi nhuận, tự học trực tuyến, gặp mặt hằng tháng, địa điểm tầng 26 Bitexco: trang chính thức https://awsfcaj.com/ (phần Roadmap và FAQ) |
| I.1 (ghi chú) | Phúc yêu cầu I.1 chỉ viết tổng quan, 2 đoạn ngắn. Các chi tiết đã kiểm chứng ở trên (ngày 26/08/2022, sáu học phần, AWS Academy, re/Start, địa điểm tầng 26) để dành, dùng khi hội đồng hỏi hoặc đưa vào slide. |
| I.2 cơ cấu | Danh sách đội ngũ, chức danh: phần "Meet the FCAJ team" trên https://awsfcaj.com/ (Hung Gia – Head of Solutions Architecture, AWS Vietnam; Thien Lu – Program Manager; Phong Pham – Program Manager; Chau Bao – Media Manager & Content Designer) · Tên đầy đủ "Nguyen Gia Hung", trực tiếp giới thiệu chương trình: bài của Đại học Văn Lang ngày 23/03/2025 https://www.vlu.edu.vn/en/news/students-from-the-faculty-of-information-technology-explore-real-world-experiences-at-aws-vietnam · Mentor và đội tình nguyện (hỗ trợ khi gặp khó, góp ý tiết kiệm chi phí theo Well-Architected, giới thiệu thực tập/việc làm): FAQ trên awsfcaj.com · Lữ Hoàn Thiện là người hướng dẫn: mẫu Word của nhóm |
| I.2 (ghi chú) | Sơ đồ vẽ dạng danh sách vai trò ngang hàng, **không vẽ quan hệ cấp trên – cấp dưới** vì nguồn không nói ai báo cáo cho ai. Tên người giữ nguyên cách viết không dấu như trên nguồn, trừ Lữ Hoàn Thiện. |
| II.1 vị trí | Tên vị trí "Workforce Bootcamp - First Cloud AI Journey": mẫu Word của nhóm và mẫu báo cáo https://workshop-sample.awsfcaj.com/ · Nội dung công việc: WORKLOG dự án, [infra/](../../infra/), [docs/security.md](../../docs/security.md). Đã bỏ cụm "hướng Cloud/DevOps" vì không phải tên chính thức; FAQ awsfcaj.com có chia track nhưng chưa rõ nhóm có đăng ký track nào. |
| II.2 phòng ban | Nêu ngắn ý không chia phòng ban, rồi liệt kê xác định đơn vị, người hướng dẫn, nhóm, nơi làm việc. Người hướng dẫn: mẫu Word; vai trò Program Manager: awsfcaj.com. Nơi làm việc tầng 26 Bitexco: Phúc xác nhận 04/12, địa chỉ ghi theo awsfcaj.com. |
| II.3 nhiệm vụ | 6 nhiệm vụ tổng hợp từ bảng nhật ký II.4 và WORKLOG. Không ghi cách nhóm ngồi làm việc (hai máy, ngồi cạnh nhau) vì quá chi tiết; chỉ ghi "sinh viên cùng nhóm". |
| II.4 bảng nhật ký | Viết lại 04/12 cho người ngoài ngành đọc hiểu: mô tả việc làm ra sản phẩm, bỏ số bài kiểm thử (45/2, 75/75, 63), phiên bản API 4.1, 7/7 nhóm tài nguyên. Chỉ giữ số dễ hiểu: 100/500 người, 10 USD. "Khoảng một nửa" = 13.084/26.514 yêu cầu lỗi 503 (WORKLOG 13/11). Số liệu kỹ thuật chi tiết để dành cho chương III hoặc vấn đáp. |
| III tuần 1–8 (ghi chú) | Nội dung lấy từ worklog site tuần 1–8 và WORKLOG dự án. Thiết kế lại giao diện tuần 5: git log 30/10 (`redesign Sakura liquid glass interface`, chỉnh màu, bo góc, lưu tùy chọn). Lỗi triển khai tuần 6: bảng 6 sự cố trong báo cáo triển khai 04/11 (nêu 2 ví dụ dễ hiểu). Tuần 7: kiểm thử đặt vé có lượt 20 người/2 vé bị 8 lỗi 503 nhưng số vé đúng; cảnh báo chưa có hành động SNS; quota Lambda 10 có thể xin tăng (Adjustable=true), người dùng quyết định giữ. |
| Đã loại khỏi I.1 | "Chương trình phát triển kỹ năng AI" (VIR chỉ nói về cloud) · "dịch vụ giám sát" (trang AWS không có nhóm tên này) · "nhằm phát triển đội ngũ kỹ sư…" (chỉ thấy trong kết quả tìm kiếm của cloudjourney.awsstudygroup.com, trang này không truy cập được) · "theo hình thức bootcamp" (chỉ là tên vị trí) |
| II.4 bảng nhật ký | Worklog FCAJ `content/1-Worklog/1.x-WeekX/_index.vi.md`; WORKLOG dự án mục 16/10, 23/10, 30/10, 04/11, 13/11, 20/11 |
| III tuần 1–2 | Worklog tuần 1–2; quyết định đổi EC2/ALB sang serverless vì chi phí |
| III tuần 3 | WORKLOG 16/10; [docs/security.md](../../docs/security.md) |
| III tuần 4 | WORKLOG 23/10; [docs/api-contract.md](../../docs/api-contract.md); [docs/data-model.md](../../docs/data-model.md); [references/test-lab-local.md](../../project-worklog/references/test-lab-local.md); Event 2 trên worklog site |
| III tuần 5 | WORKLOG 30/10; [docs/aws-deployment-plan.md](../../docs/aws-deployment-plan.md); [docs/aws-environment-setup.md](../../docs/aws-environment-setup.md); [frontend/DESIGN.md](../../frontend/DESIGN.md) |
| III tuần 6 | WORKLOG 04/11; [docs/aws-deployment-report-2026-11-04.md](../../docs/aws-deployment-report-2026-11-04.md) (bảng 6 sự cố); [infra/](../../infra/) |
| III tuần 7 | WORKLOG 13/11 (bảng run ID, chẩn đoán throttling); [infra/cloudwatch.tf](../../infra/cloudwatch.tf); [tests/AWS-TEST-PLAN.md](../../tests/AWS-TEST-PLAN.md) |
| III tuần 8 | Blog 1 trên worklog site; `Storage/nhat-ky-cong-viec-ecs-gateway.md` |
| IV kết luận | [PROJECT_CONTEXT.md](../../project-worklog/PROJECT_CONTEXT.md) mục 6–8: hạn chế còn lại (Lambda 10 luồng, alarm chưa có SNS, CORS `*`, Scan) |

## 4. Các khối công việc

Trạng thái: ⬜ chưa làm · 🟨 đang làm hoặc có bản thô · ✅ xong · ⏸ chờ thông tin.

| Khối | Nội dung | Trạng thái | Ghi chú |
| --- | --- | --- | --- |
| K0 | Lập bản nháp và nhật ký viết báo cáo | ✅ | 04/12 |
| K2 | I. Giới thiệu công ty: giới thiệu chung, lĩnh vực; cơ cấu tổ chức | 🟨 | Có bản thô; cần xác nhận cơ cấu FCAJ, thông tin chương trình |
| K3 | II.1–3 Vị trí, phòng ban, nhiệm vụ chính | 🟨 | Có bản thô |
| K4 | II.4 Bảng nhật ký tuần 1–13 | 🟨 | Có tuần 1–8; thiếu tuần 9–13 |
| K5.1 – K5.8 | III. Chi tiết tuần 1 đến tuần 8 (nội dung chính, quá trình, kết quả) | 🟨 | Bản đầu 04/12, chờ Phúc rà |
| K5.9 – K5.13 | III. Chi tiết tuần 9 đến tuần 13 | ⏸ | Chờ dữ liệu tuần 9–13 |
| K6 | IV. Kết luận | ⏸ | Phúc chốt 04/12: chỉ viết khi worklog tuần 9–13 và chương III đã đầy đủ |
| K7 | Rà soát chéo số liệu với nguồn | ⬜ | Làm cuối |
| K8 | Chuyển sang Word theo mẫu (thêm trang bìa, mục lục, phiếu, lời cảm ơn, tài liệu tham khảo…) | 🟨 | 04/12: đã đưa I–IV vào [BaoCaoTTDN.docx](BaoCaoTTDN.docx), đổi thông tin bìa/phiếu sang Phúc, thêm danh mục từ viết tắt, 7 tài liệu tham khảo IEEE (trích dẫn [1]–[7] ở chương 1–2, chỉ có trong bản Word). Còn trống: lớp, ngày sinh, Mở đầu/Lời cảm ơn, tuần 9–13, Kết luận. Sửa bản nháp xong thì cập nhật lại Word; trong Word nhấn chuột phải vào mục lục → Update Field. |

**Thứ tự đề xuất:** K4 → K5 (theo thứ tự tuần) → K3 → K2 → K6 → K7. Bảng nhật ký là xương sống cho chương III.

## 5. Nhật ký các phiên

### 04/12/2026 — Phiên 1

- Rà soát repo, project-worklog, worklog FCAJ và mẫu docx của Quân. Mẫu có bìa cho một người; ghi lớp không thống nhất; thời gian thực tập trong mẫu là 26/09–26/12/2026.
- Tìm hiểu quy trình thực tập của khoa MMT&TT (bản 2019): cùng đề tài thì nộp chung một cuốn. Vì Quân báo cáo kỳ sau, chốt **báo cáo cá nhân**.
- Tạo [BAN-NHAP-BAO-CAO.md](BAN-NHAP-BAO-CAO.md) theo dàn ý của cô Dung. Đã điền bản thô K1, K3, K4 (tuần 1–8) và khung K2, K5, K6.
- Chốt cách ghi phân công: cả hai cùng lên ý tưởng, đề xuất và thực hiện, nên mọi công việc dự án ghi "Cả hai". Đã viết lại đoạn "Phương thức làm việc của nhóm", bỏ bảng phân công theo đầu mối, cập nhật cột Phân công trong bảng nhật ký.
- Viết lại bản nháp chỉ còn các mục của cô Dung; bỏ nhãn, nguồn, câu hỏi và các phần của mẫu Word. Chương III đổi sang theo từng tuần của bảng nhật ký (13 mục). Chuyển nguồn và câu hỏi sang file này. Theo yêu cầu, bỏ luôn trang bìa và mục lục khỏi bản nháp (làm ở bước Word).
- Chốt văn phong (mục 7). Kiểm chứng nguồn cho I.1, sau đó rút gọn I.1 thành phần tổng quan. Viết lại I.2 theo danh sách đội ngũ trên awsfcaj.com, kèm sơ đồ vai trò. Viết chương III tuần 1–8. Đưa bản nháp vào file Word (K8). Sửa lại thông tin làm việc: hai máy, ngồi cạnh nhau, không phải chung một máy.
- Chưa commit các file trong `report-mrs-Dung/phuc/`.

## 6. Việc tiếp theo và câu hỏi chờ trả lời

**Cần Phúc cung cấp hoặc xác nhận**

1. Lớp (cho trang bìa bản Word); ngày bắt đầu và kết thúc thực tập chính thức (mẫu Word ghi 26/09–26/12/2026; bảng nhật ký đang để tuần 13 kết thúc 26/12).
2. ~~Quân có tham gia FCAJ Meet Up 24/10 không~~ → Đã trả lời 04/12: cả hai cùng tham gia, tuần 4 giữ "Cả hai".
3. Công việc tuần 9 và 10, cùng kế hoạch tuần 11–13.
4. Chương I: (a) I.2 — tên tiếng Việt có dấu của Nguyen Gia Hung, Phong Pham, Chau Bao; quan hệ cấp trên – cấp dưới trong FCAJ, nếu muốn vẽ sơ đồ dạng cây; có nên ghi tên người hay chỉ ghi vai trò. (b) tên pháp nhân: trang pháp lý AWS bản tiếng Anh ghi "Amazon Web Services Vietnam Company Limited" (khớp mẫu FCAJ, đang dùng), nhưng bản tiếng Việt cùng trang ghi "Amazon Data Services Vietnam Company Limited"; nên đối chiếu với giấy xác nhận thực tập công ty cấp. Địa chỉ pháp nhân là tầng 36 Bitexco; tầng 26 Bitexco là nơi FCAJ gặp mặt (theo awsfcaj.com). Nếu có nội quy hoặc tài liệu onboarding thì gửi để bổ sung.
5. Hạn nộp báo cáo và ngày bảo vệ.

**Hỏi cô Dung**

- Báo cáo cá nhân, ghi rõ là dự án nhóm kèm phân công, có được không?

**Lưu ý dài hạn**

- Hẹn Quân quay video demo trên AWS trước khi dừng dùng AWS (sau 12/2026). Terraform state nằm trên máy Quân.

## 7. Quy tắc làm việc

- **Phân công:** công việc dự án ghi "Cả hai", viết chi tiết như nhau. Phúc cần tự giải thích được mọi phần trước hội đồng, kể cả Terraform, CloudWatch, kiểm thử tải.
- **Số liệu phải có nguồn:** lấy từ WORKLOG hoặc tài liệu dự án, không tự suy diễn. Kết quả "không đạt" (ví dụ tải 500 người) trình bày thẳng, kèm nguyên nhân.
- **Không ghi thông tin nhạy cảm:** Account ID, ARN đầy đủ, mật khẩu, access key.
- **Git:** không thêm dòng `Co-Authored-By` vào commit. Chỉ commit hoặc push khi Phúc yêu cầu.
- **Văn phong:**
  - Câu ngắn, từ ngữ quen thuộc, giải thích thuật ngữ bằng lời đơn giản. Tránh văn học thuật nặng nề, câu dài nhiều mệnh đề.
  - Vẫn nghiêm túc: không văn nói, không từ lóng, không cường điệu.
  - Không có yếu tố con người: không xưng "tôi", "em", "chúng em"; không kể cảm xúc, cảm nghĩ cá nhân. Dùng chủ ngữ khách quan như "nhóm", "sinh viên", "hệ thống", hoặc câu không chủ ngữ.
  - Không dùng "anh", "chị" trước tên người; ghi tên kèm vai trò.
  - Viết cho người ngoài ngành đọc hiểu: tả việc và kết quả theo sản phẩm, không liệt kê số bài kiểm thử, phiên bản, mã lỗi; thuật ngữ cần thì giải thích ngắn trong ngoặc.
  - Mỗi mục viết độc lập, không dẫn chiếu sang mục khác (không "như đã trình bày ở mục…", "xem mục…").
  - Tên chức năng trong giao diện (ví dụ trang "Vé của tôi") đặt trong ngoặc kép.
- **Bản nháp chỉ chứa các mục I–IV của cô Dung** (không trang bìa, mục lục). Nhãn, nguồn, câu hỏi để ở file này; chỗ trống để "…".
