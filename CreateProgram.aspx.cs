using System;
using System.Configuration;
using System.Data.SqlClient;

namespace QLHP
{
    public partial class CreateProgram : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config
        string strConn = ConfigurationManager.ConnectionStrings["QLHP_CTH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Kiểm tra nếu có tham số id trên URL để nạp dữ liệu cũ (chế độ sửa)
                if (Request.QueryString["id"] != null)
                {
                    string id = Request.QueryString["id"];
                    LoadData(id);
                    txtID.Enabled = false; // Không cho sửa mã học phần
                    lblTitle.Text = "Cập nhật học phần";
                }
            }
        }

        private void LoadData(string id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM HocPhan WHERE IDHocPhan=@id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtID.Text = dr["IDHocPhan"].ToString();
                    txtTen.Text = dr["TenHocPhan"].ToString();
                    txtSTC.Text = dr["SoTinChi"].ToString();
                    ddlTrinhDo.SelectedValue = dr["TrinhDoDT"].ToString();
                    txtKhoa.Text = dr["Khoa_VienQL"].ToString();
                    txtMoTa.Text = dr["MoTaHP"].ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Sử dụng lệnh IF EXISTS để tự động quyết định Thêm hay Sửa
                string sql = @"
                    IF EXISTS (SELECT 1 FROM HocPhan WHERE IDHocPhan=@id)
                    BEGIN
                        UPDATE HocPhan SET TenHocPhan=@ten, SoTinChi=@stc, TrinhDoDT=@td, Khoa_VienQL=@khoa, MoTaHP=@mota WHERE IDHocPhan=@id
                    END
                    ELSE
                    BEGIN
                        INSERT INTO HocPhan (IDHocPhan, TenHocPhan, SoTinChi, TrinhDoDT, Khoa_VienQL, MoTaHP) VALUES (@id, @ten, @stc, @td, @khoa, @mota)
                    END";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", txtID.Text.Trim());
                cmd.Parameters.AddWithValue("@ten", txtTen.Text.Trim());
                cmd.Parameters.AddWithValue("@stc", txtSTC.Text.Trim());
                cmd.Parameters.AddWithValue("@td", ddlTrinhDo.SelectedValue);
                cmd.Parameters.AddWithValue("@khoa", txtKhoa.Text.Trim());
                cmd.Parameters.AddWithValue("@mota", txtMoTa.Text.Trim());

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Lưu dữ liệu thành công!";
                    lblMsg.ForeColor = System.Drawing.Color.Blue;
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Có lỗi xảy ra: " + ex.Message;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}