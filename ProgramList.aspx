<%@ Page Title="Quản lý chương trình đào tạo" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProgramList.aspx.cs" Inherits="QLHP.ProgramList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>
        <asp:Label ID="Label1" runat="server" Text="DANH SÁCH CHƯƠNG TRÌNH HỌC"></asp:Label>
    </h2>
    <br />

    <%-- THÔNG BÁO --%>
    <asp:Label ID="lblSaved" runat="server" Text="" ForeColor="Blue" Font-Bold="true"></asp:Label>
    <br />

    <%-- TÌM KIẾM --%>
    <asp:Label ID="Label2" runat="server" Text="Tìm chương trình: "></asp:Label>
    <asp:TextBox ID="txtSearchCT" runat="server" Width="300px"></asp:TextBox>
    
    <asp:Button ID="btnSearchCT" runat="server" Text="Tìm kiếm" OnClick="btnSearchCT_Click" />
    <asp:Button ID="btnResetCT" runat="server" Text="Đặt lại" OnClick="btnResetCT_Click" />
    
    <a href="CreateProgram.aspx" style="margin-left:10px;">[+ Tạo mới chương trình]</a>
    <br /><br />

    <%-- DANH SÁCH CHƯƠNG TRÌNH --%>
    <asp:Repeater ID="rptPrograms" runat="server">
        <ItemTemplate>
            <div style="border: 1px solid #ccc; padding: 15px; margin-bottom: 10px; width: 400px; display: inline-block; vertical-align: top; margin-right: 10px;">
                <asp:Label ID="Label3" runat="server" Text='<%# Eval("IDChuongTrinh") %>' Font-Size="Small" ForeColor="Gray"></asp:Label>
                <br />
                <asp:LinkButton ID="lnkView" runat="server" Font-Bold="true" Font-Size="Large" 
                    OnClientClick='<%# "showDetail(\"" + Eval("IDChuongTrinh") + "\"); return false;" %>'>
                    <%# Eval("TenChuongTrinh") %>
                </asp:LinkButton>
                <br />
                <asp:Label ID="Label4" runat="server" Text='<%# Eval("SoHP") + " học phần - " + Eval("TongTC") + " tín chỉ" %>'></asp:Label>
            </div>
        </ItemTemplate>
    </asp:Repeater>
    <br />

    <asp:Label ID="lblEmpty" runat="server" Text="Không tìm thấy chương trình nào." Visible="false"></asp:Label>
    <br />

    <%-- MODAL CHI TIẾT --%>
    <asp:Panel ID="pnlModal" runat="server" style="display:none; position:fixed; top:10%; left:15%; width:70%; background:#fff; border:2px solid #000; padding:20px; z-index:999;">
        <h3 style="margin-top:0;">
            <asp:Label ID="lblModalTitle" runat="server" Text="Chi tiết chương trình"></asp:Label>
            <button type="button" onclick="closeModal()" style="float:right;">X</button>
        </h3>
        <br />

        <asp:GridView ID="gvDetail" runat="server" AutoGenerateColumns="false" Width="100%" CellPadding="5">
            <Columns>
                <asp:BoundField DataField="HocKy" HeaderText="Kỳ" />
                <asp:BoundField DataField="IDHocPhan" HeaderText="Mã HP" />
                <asp:HyperLinkField 
    DataTextField="TenHocPhan" 
    HeaderText="Tên môn học" 
    DataNavigateUrlFields="IDHocPhan" 
    DataNavigateUrlFormatString="DescriptionCourses.aspx?ID={0}" 
    ItemStyle-ForeColor="Blue" 
    ItemStyle-Font-Bold="true" />
                <asp:BoundField DataField="SoTinChi" HeaderText="STC" />
                <asp:BoundField DataField="LoaiHocPhan" HeaderText="Loại" />
            </Columns>
        </asp:GridView>
        <br />

        <asp:Label ID="Label5" runat="server" Text="Tổng cộng: "></asp:Label>
        <asp:Label ID="lblDetailTotal" runat="server" Font-Bold="true"></asp:Label>
        <br /><br />
        <asp:HyperLink ID="hlEdit" runat="server" Text="[Chỉnh sửa chương trình này]"></asp:HyperLink>
    </asp:Panel>

    <%-- BACKGROUND MỜ KHI HIỆN MODAL --%>
    <div id="overlay" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:998;"></div>


    <asp:HiddenField ID="hfCurrentCT" runat="server" />
    <asp:Button ID="btnLoadDetail" runat="server" OnClick="btnLoadDetail_Click" style="display:none" />

    <script type="text/javascript">
        function showDetail(id) {
            document.getElementById('<%= hfCurrentCT.ClientID %>').value = id;
            document.getElementById('<%= btnLoadDetail.ClientID %>').click();
        }

        function closeModal() {
            document.getElementById('<%= pnlModal.ClientID %>').style.display = 'none';
            document.getElementById('overlay').style.display = 'none';
        }

        // Tự động hiện sau postback
        window.onload = function () {
            var show = '<%= ShowModal %>';
            if (show === 'true') {
                document.getElementById('<%= pnlModal.ClientID %>').style.display = 'block';
                document.getElementById('overlay').style.display = 'block';
            }
        };
    </script>
</asp:Content>