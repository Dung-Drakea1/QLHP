<%@ Page Title="Tra cứu chương trình" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SearchCourse.aspx.cs" Inherits="QLHP.SearchCourse" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>
        <asp:Label ID="LabelHeader" runat="server" Text="Quản lý học phần"></asp:Label>
    </h2>
    <br />

    <%-- PHẦN TÌM KIẾM --%>
    <asp:Label ID="lb1" runat="server" Text="Tìm kiếm học phần: "></asp:Label>
    <asp:TextBox ID="txtSearch" runat="server" Width="300px"></asp:TextBox>
    <br />


    <asp:Label ID="lb2" runat="server" Text=" Khoa/Viện: "></asp:Label>
    <asp:DropDownList ID="ddlKhoa" runat="server">
        <asp:ListItem Value="">— Tất cả —</asp:ListItem>
    </asp:DropDownList>
    <br />

    <asp:Label ID="lb3" runat="server" Text=" Trình độ: "></asp:Label>
    <asp:DropDownList ID="ddlTrinhDo" runat="server">
        <asp:ListItem Value="">— Tất cả —</asp:ListItem>
        <asp:ListItem Value="Đại học">Đại học</asp:ListItem>
        <asp:ListItem Value="Cao học">Cao học</asp:ListItem>
    </asp:DropDownList>
    <br />

    <asp:Button ID="btnSearch" runat="server" Text="Tìm kiếm" OnClick="btnSearch_Click" />
    <asp:Button ID="btnReset" runat="server" Text="Đặt lại" OnClick="btnReset_Click" />
     <br /><br />

    <%-- NÚT THÊM MỚI --%>
    <asp:Button ID="btnAddNew" runat="server" Text="Thêm học phần mới" OnClick="btnAddNew_Click" />
    <asp:Label ID="lblResultCount" runat="server" Text="" Style="margin-left: 20px; color: blue;"></asp:Label>
    <br /><br />

    <%-- GRIDVIEW HIỂN THỊ DỮ LIỆU --%>
    <asp:GridView ID="gvHocPhan" runat="server" AutoGenerateColumns="False" 
        DataKeyNames="IDHocPhan" AllowPaging="True" PageSize="10"
        OnPageIndexChanging="gvHocPhan_PageIndexChanging" 
        OnRowCommand="gvHocPhan_RowCommand" Width="100%" BorderWidth="1px" CellPadding="5">
        
        <Columns>
            <asp:BoundField DataField="IDHocPhan" HeaderText="Mã HP" />
            <asp:BoundField DataField="TenHocPhan" HeaderText="Tên học phần" />
            <asp:BoundField DataField="TrinhDoDT" HeaderText="Trình độ" />
            <asp:BoundField DataField="SoTinChi" HeaderText="STC" />
            <asp:BoundField DataField="Khoa_VienQL" HeaderText="Đơn vị quản lý" />
            
            <asp:TemplateField HeaderText="Thao tác">
                <ItemTemplate>
                    <asp:LinkButton ID="lbEdit" runat="server" CommandName="EditHP" 
                        CommandArgument='<%# Eval("IDHocPhan") %>'>Sửa</asp:LinkButton>
                    |
                    <asp:LinkButton ID="lbDelete" runat="server" CommandName="DeleteHP" 
                        CommandArgument='<%# Eval("IDHocPhan") %>' 
                        OnClientClick="return confirm('Xác nhận xóa học phần này?')">Xóa</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <br />

    <%-- FORM NHẬP LIỆU (ẨN HIỆN QUA PANEL) --%>
    <asp:Panel ID="pnlForm" runat="server" Visible="false" BackColor="#f9f9f9" BorderStyle="Solid" BorderWidth="1px" Style="padding: 20px;">
        <h3>
            <asp:Label ID="lblFormTitle" runat="server" Text="Thông tin học phần"></asp:Label>
        </h3>
        <asp:HiddenField ID="hfEditID" runat="server" />
        <br />

        <asp:Label ID="lb4" runat="server" Text="Mã học phần: "></asp:Label>
        <asp:TextBox ID="txtID" runat="server"></asp:TextBox>
        <br /><br />

        <asp:Label ID="lb5" runat="server" Text="Tên học phần: "></asp:Label>
        <asp:TextBox ID="txtTen" runat="server" Width="350px"></asp:TextBox>
        <br /><br />

        <asp:Label ID="lb6" runat="server" Text="Trình độ đào tạo: "></asp:Label>
        <asp:DropDownList ID="ddlTrinhDoForm" runat="server">
            <asp:ListItem Value="Đại học">Đại học</asp:ListItem>
            <asp:ListItem Value="Cao học">Cao học</asp:ListItem>
        </asp:DropDownList>
        <br /><br />

        <asp:Label ID="lb7" runat="server" Text="Số tín chỉ: "></asp:Label>
        <asp:TextBox ID="txtSoTC" runat="server" TextMode="Number"></asp:TextBox>
        <br /><br />

        <asp:Label ID="lb8" runat="server" Text="Khoa quản lý: "></asp:Label>
        <asp:TextBox ID="txtKhoa" runat="server" Width="250px"></asp:TextBox>
        <br /><br />

        <asp:Label ID="lb9" runat="server" Text="Mô tả học phần: "></asp:Label>
        <br />
        <asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" Rows="4" Width="100%"></asp:TextBox>
        <br /><br />

        <asp:Button ID="btnSave" runat="server" Text="Lưu học phần" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Hủy bỏ" OnClick="btnCancel_Click" />
        <br /><br />
        <asp:Label ID="lblMsg" runat="server" Text="" ForeColor="Red"></asp:Label>
    </asp:Panel>

</asp:Content>