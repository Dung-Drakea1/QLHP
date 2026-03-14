using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLHP
{
    public partial class SearchCourse : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config
        string strConn = ConfigurationManager.ConnectionStrings["QLHP_CTH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
                PopulateKhoaDropdown();
            }
        }

        // 1. NẠP DỮ LIỆU LÊN GRIDVIEW
        private void LoadData()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Câu lệnh SQL động để kết hợp tìm kiếm và lọc
                string sql = @"SELECT * FROM HocPhan WHERE 
                               (@search = '' OR IDHocPhan LIKE '%' + @search + '%' OR TenHocPhan LIKE '%' + @search + '%') AND
                               (@khoa = '' OR Khoa_VienQL = @khoa) AND
                               (@trinhdo = '' OR TrinhDoDT = @trinhdo)
                               ORDER BY IDHocPhan DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@search", txtSearch.Text.Trim());
                cmd.Parameters.AddWithValue("@khoa", ddlKhoa.SelectedValue);
                cmd.Parameters.AddWithValue("@trinhdo", ddlTrinhDo.SelectedValue);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvHocPhan.DataSource = dt;
                gvHocPhan.DataBind();

                lblResultCount.Text = $"Tìm thấy {dt.Rows.Count} học phần";
            }
        }

        // 2. NẠP DANH SÁCH KHOA VÀO DROPDOWN (Lấy từ dữ liệu thực tế)
        private void PopulateKhoaDropdown()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT DISTINCT Khoa_VienQL FROM HocPhan WHERE Khoa_VienQL IS NOT NULL AND Khoa_VienQL <> ''";
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    ddlKhoa.Items.Add(new ListItem(dr["Khoa_VienQL"].ToString(), dr["Khoa_VienQL"].ToString()));
                }
            }
        }

        // 3. XỬ LÝ TÌM KIẾM & RESET
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvHocPhan.PageIndex = 0; // Về trang đầu khi tìm kiếm
            LoadData();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlKhoa.SelectedIndex = 0;
            ddlTrinhDo.SelectedIndex = 0;
            LoadData();
        }

        // 4. PHÂN TRANG
        protected void gvHocPhan_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvHocPhan.PageIndex = e.NewPageIndex;
            LoadData();
        }

        // 5. XỬ LÝ CÁC NÚT TRÊN DÒNG (SỬA / XÓA)
        protected void gvHocPhan_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();

            if (e.CommandName == "EditHP")
            {
                FillForm(id);
            }
            else if (e.CommandName == "DeleteHP")
            {
                DeleteHocPhan(id);
            }
        }

        // 6. THAO TÁC VỚI FORM (HIỆN/ẨN/LƯU)
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlForm.Visible = true;
            lblFormTitle.Text = "Thêm học phần mới";
            txtID.ReadOnly = false;
        }

        private void FillForm(string id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM HocPhan WHERE IDHocPhan = @id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    pnlForm.Visible = true;
                    lblFormTitle.Text = "Cập nhật học phần: " + id;
                    hfEditID.Value = id; // Lưu ID gốc để sửa
                    txtID.Text = dr["IDHocPhan"].ToString();
                    txtID.ReadOnly = true; // Không cho sửa mã khi đang ở mode Edit
                    txtTen.Text = dr["TenHocPhan"].ToString();
                    ddlTrinhDoForm.SelectedValue = dr["TrinhDoDT"].ToString();
                    txtSoTC.Text = dr["SoTinChi"].ToString();
                    txtKhoa.Text = dr["Khoa_VienQL"].ToString();
                    txtMoTa.Text = dr["MoTaHP"].ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "";
                // Nếu hfEditID trống -> INSERT, ngược lại -> UPDATE
                if (string.IsNullOrEmpty(hfEditID.Value))
                {
                    sql = @"INSERT INTO HocPhan (IDHocPhan, TenHocPhan, TrinhDoDT, SoTinChi, Khoa_VienQL, MoTaHP) 
                            VALUES (@id, @ten, @td, @stc, @khoa, @mota)";
                }
                else
                {
                    sql = @"UPDATE HocPhan SET TenHocPhan=@ten, TrinhDoDT=@td, SoTinChi=@stc, Khoa_VienQL=@khoa, MoTaHP=@mota 
                            WHERE IDHocPhan=@id";
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", txtID.Text.Trim());
                cmd.Parameters.AddWithValue("@ten", txtTen.Text.Trim());
                cmd.Parameters.AddWithValue("@td", ddlTrinhDoForm.SelectedValue);
                cmd.Parameters.AddWithValue("@stc", txtSoTC.Text.Trim());
                cmd.Parameters.AddWithValue("@khoa", txtKhoa.Text.Trim());
                cmd.Parameters.AddWithValue("@mota", txtMoTa.Text.Trim());

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    pnlForm.Visible = false;
                    LoadData();
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Lưu thành công!');", true);
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Lỗi: " + ex.Message;
                }
            }
        }

        private void DeleteHocPhan(string id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Lưu ý: Cần xóa trong bảng ChuongTrinh_ChiTiet trước nếu có ràng buộc khóa ngoại
                string sql = "DELETE FROM ChuongTrinh_ChiTiet WHERE IDHocPhan=@id; DELETE FROM HocPhan WHERE IDHocPhan=@id;";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();
                cmd.ExecuteNonQuery();
                LoadData();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlForm.Visible = false;
        }

        private void ClearForm()
        {
            hfEditID.Value = "";
            txtID.Text = "";
            txtTen.Text = "";
            txtSoTC.Text = "3";
            txtKhoa.Text = "";
            txtMoTa.Text = "";
            lblMsg.Text = "";
        }
    }
}