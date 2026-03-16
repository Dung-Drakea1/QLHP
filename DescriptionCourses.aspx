<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DescriptionCourses.aspx.cs" Inherits="QLHP.DescriptionCourses" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
    .khung-de-cuong { background: white; padding: 40px; border: 1px solid #ddd; box-shadow: 0 0 10px rgba(0,0,0,0.1); font-family: 'Segoe UI', Arial; line-height: 1.6; max-width: 900px; margin: 20px auto; }
    .tieu-de-dau { display: flex; justify-content: space-between; text-align: center; margin-bottom: 20px; font-weight: bold; font-size: 0.9em; }
    .tieu-de-chinh { text-align: center; color: #0056b3; margin-bottom: 5px; text-transform: uppercase; font-weight: bold; }
    .dong-tieu-de { font-weight: bold; margin-top: 25px; border-bottom: 1px solid #0056b3; color: #0056b3; text-transform: uppercase; }
    .danh-sach-info { list-style: none; padding-left: 0; }
    .danh-sach-info li { margin-bottom: 8px; }
    .danh-sach-info b { min-width: 220px; display: inline-block; }
    .bang-giang-vien { width: 100%; border-collapse: collapse; margin-top: 10px; }
    .bang-giang-vien th { background: #0056b3; color: white; padding: 10px; border: 1px solid #ddd; }
    .bang-giang-vien td { border: 1px solid #ddd; padding: 8px; text-align: center; }
</style>

<div class="khung-de-cuong">
    <div class="tieu-de-dau">
        <div>BỘ GIÁO DỤC VÀ ĐÀO TẠO<br /> ĐẠI HỌC KINH TẾ QUỐC DÂN</div>
        <div>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br />Độc lập - Tự do - Hạnh phúc</div>
    </div>

    <h2 class="tieu-de-chinh">ĐỀ CƯƠNG CHI TIẾT HỌC PHẦN</h2>
    <h3 class="text-center" style="margin-bottom: 20px; font-weight: bold;">
        <asp:Label ID="lblTenHocPhanTieuDe" runat="server" />
    </h3>
    <p class="text-center" style="font-style: italic;">(Ban hành theo Quyết định số 628/QĐ-ĐHKTQD ngày 17 tháng 3 năm 2026)</p>

    <div class="dong-tieu-de">1. THÔNG TIN CHUNG (General Information)</div>
    <ul class="danh-sach-info">
        <li><b>Tên học phần (tiếng Việt):</b> <asp:Label ID="lblTenVn" runat="server" Font-Bold="true" /></li>
        <li><b>Mã học phần:</b> <asp:Label ID="lblMaHp" runat="server" /></li>
        <li><b>Trình độ đào tạo:</b> <asp:Label ID="lblTrinhDo" runat="server" /></li>
        <li><b>Số tín chỉ:</b> <asp:Label ID="lblStc" runat="server" Font-Bold="true" /></li>
        <li>
            <b>Cấu trúc giờ tín chỉ:</b>
            <ul>
                <li>Số giờ trên lớp: 45</li>
                <li>Số giờ tự học: 105</li>
            </ul>
        </li>
    </ul>

    <div class="dong-tieu-de">2. KHOA/VIỆN QUẢN LÝ VÀ GIẢNG VIÊN GIẢNG DẠY</div>
    <ul class="danh-sach-info">
        <li><b>Khoa/Viện quản lý học phần:</b> <asp:Label ID="lblKhoaQl" runat="server" /></li>
        <li><b>Địa chỉ:</b> Tòa nhà A1,&nbsp; ĐH Kinh tế Quốc dân</li>
    </ul>
    
    <p><b>Giảng viên giảng dạy học phần:</b></p>
    <table class="bang-giang-vien">
        <thead>
            <tr>
                <th>STT</th>
                <th>Họ và tên</th>
                <th>Email NEU</th>
            </tr>
        </thead>
        <tbody>
            <tr><td>1</td><td>TS.A</td><td>A@neu.edu.vn</td></tr>
            <tr><td>2</td><td>ThS.B</td><td>B@neu.edu.vn</td></tr>
            <tr><td>3</td><td>TS.C</td><td>C@neu.edu.vn</td></tr>
        </tbody>
    </table>

    <div class="dong-tieu-de">3. MÔ TẢ HỌC PHẦN (Course Descriptions)</div>
    <div style="margin-top:10px; text-align: justify;">
        <asp:Literal ID="litMoTa" runat="server" />
    </div>

    <div class="dong-tieu-de">4. TÀI LIỆU HỌC TẬP (Learning Resources)</div>
    <p style="margin-top: 10px;"><b>4.1 Giáo trình môn học</p>
    <p style="margin-top: 10px;"><b></b>4.2 Tìm trên mạng</p>

    <div class="dong-tieu-de">10. QUY ĐỊNH CỦA HỌC PHẦN (Course Requirements)</div>
    <ul style="margin-top:10px;">
        <li>Sinh viên có trách nhiệm tham dự đầy đủ các buổi học.</li>
        <li>Sinh viên thực hiện theo đúng quy định của Nhà trường.</li>
        <li>Laptop, máy tính bảng chỉ được dùng cho mục đích học tập.</li>
    </ul>
    
    <div class="text-center" style="margin-top: 30px;">
        <asp:Button ID="btnQuayLai" runat="server" Text="Quay Lại Danh Sách" CssClass="btn btn-secondary" OnClick="btnQuayLai_Click" />
    </div>
</div>

</asp:Content>
