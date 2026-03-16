<%@ Page Title="Tạo mới chương trình" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CreateProgram.aspx.cs" Inherits="QLHP.CreateProgram" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>
        <asp:Label ID="lblTitle" runat="server" Text="Thêm/Sửa học phần"></asp:Label>
    </h2>
    <br />

    <asp:Label ID="Label1" runat="server" Text="Mã học phần: "></asp:Label>
    <asp:TextBox ID="txtID" runat="server"></asp:TextBox>
    <br />

    <asp:Label ID="Label2" runat="server" Text="Tên học phần: "></asp:Label>
    <asp:TextBox ID="txtTen" runat="server"></asp:TextBox>
    <br />

    <asp:Label ID="Label3" runat="server" Text="Số tín chỉ: "></asp:Label>
    <asp:TextBox ID="txtSTC" runat="server" TextMode="Number"></asp:TextBox>
    <br />

    <asp:Label ID="Label4" runat="server" Text="Trình độ đào tạo: "></asp:Label>
    <asp:DropDownList ID="ddlTrinhDo" runat="server">
        <asp:ListItem Value="Đại học">Đại học</asp:ListItem>
        <asp:ListItem Value="Cao đẳng">Cao đẳng</asp:ListItem>
    </asp:DropDownList>
    <br />

    <asp:Label ID="Label5" runat="server" Text="Khoa/Viện quản lý: "></asp:Label>
    <asp:TextBox ID="txtKhoa" runat="server"></asp:TextBox>
    <br />

    <asp:Label ID="Label6" runat="server" Text="Mô tả học phần: "></asp:Label>
    <asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
    <br />

    <asp:Button ID="btnSave" runat="server" Text="Lưu dữ liệu" OnClick="btnSave_Click" />
    <br />

    <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>
</asp:Content>