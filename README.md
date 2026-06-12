# Báo cáo Kết quả & Bằng chứng Hoàn thành Lab Cài đặt CloudWatch Agent trên EC2

Báo cáo này lưu lại toàn bộ các bước thực hiện thực tế và bằng chứng (ảnh chụp màn hình) chứng minh quá trình cấu hình và kích hoạt thành công CloudWatch Agent trên máy ảo AWS EC2.

---

### 1️⃣ Kết nối vào EC2 Instance qua SSM Session Manager
* **Mô tả ngắn**: Kết nối an toàn đến máy chủ EC2 thông qua AWS Systems Manager Session Manager trực tiếp từ trình duyệt và chuyển sang quyền của user `ec2-user` để quản trị.
* **Bằng chứng thực hiện**:
  ![Kết nối thành công Session Manager](image/image.png)

---

### 2️⃣ Cài đặt gói CloudWatch Agent
* **Mô tả ngắn**: Chạy lệnh cài đặt gói dịch vụ `amazon-cloudwatch-agent` chính thức từ hệ thống repository của AWS thông qua trình quản lý gói `yum` trên hệ điều hành Amazon Linux 2.
* **Bằng chứng thực hiện**:
  ![Cài đặt thành công gói CloudWatch Agent](image/image%20copy.png)

---

### 3️⃣ Cấu hình và Khởi chạy CloudWatch Agent
* **Mô tả ngắn**: Nạp file cấu hình JSON (đã tạo từ Configuration Wizard để thu thập RAM, Disk) và thực hiện khởi chạy dịch vụ CloudWatch Agent thông qua công cụ điều khiển `amazon-cloudwatch-agent-ctl`.
* **Bằng chứng thực hiện**:
  ![Khởi chạy CloudWatch Agent thành công](image/image%20copy%202.png)

---

### 4️⃣ Kiểm tra và Xác minh trạng thái hoạt động
* **Mô tả ngắn**: Chạy lệnh kiểm tra trạng thái hoạt động thực tế của Agent trên EC2. Kết quả phản hồi hiển thị rõ trạng thái `"status": "running"` biểu thị dịch vụ đang hoạt động ổn định.
* **Bằng chứng thực hiện**:
  ![Trạng thái CloudWatch Agent running](image/image%20copy%203.png)

---

### 5️⃣ Dữ liệu Metrics hiển thị trên CloudWatch Console
* **Mô tả ngắn**: Kiểm tra trực tiếp trên AWS CloudWatch Console, hệ thống đã nhận được dữ liệu gửi lên từ EC2 và tự động khởi tạo một Namespace chỉ số mới tên là **`CWAgent`** chứa các thông số đo đạc chi tiết.
* **Bằng chứng thực hiện**:
  ![Dữ liệu CWAgent hiển thị trên CloudWatch Console](image/image%20copy%204.png)
