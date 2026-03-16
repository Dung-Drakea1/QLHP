using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLHP
{
    public partial class DescriptionCourses : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["QLHP_CTH"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Lấy mã học phần từ QueryString [cite: 5, 9, 31]
                string maHp = Request.QueryString["ID"];
                if (!string.IsNullOrEmpty(maHp))
                {
                    TaiDuLieuDeCuong(maHp);
                }
            }
        }
        private void TaiDuLieuDeCuong(string maHp)
        {
            // Lấy chuỗi kết nối từ Web.config [cite: 3, 39, 71]
            //string chuoiKetNoi = ConfigurationManager.AppSettings["MyCNN"].ToString();

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Truy vấn thông tin từ bảng HocPhan dựa trên mã [cite: 73, 102]
                string truyVan = "SELECT * FROM HocPhan WHERE IDHocPhan = @MaHP";
                SqlCommand lenh = new SqlCommand(truyVan, conn);
                lenh.Parameters.AddWithValue("@MaHP", maHp);

                try
                {
                    conn.Open();
                    SqlDataReader doc = lenh.ExecuteReader(); // Sử dụng DataReader để tối ưu [cite: 1075]

                    if (doc.Read())
                    {
                        // Đổ dữ liệu vào các Label [cite: 80, 214]
                        lblTenHocPhanTieuDe.Text = doc["TenHocPhan"].ToString().ToUpper();
                        lblTenVn.Text = doc["TenHocPhan"].ToString();
                        lblMaHp.Text = doc["IDHocPhan"].ToString();
                        lblTrinhDo.Text = doc["TrinhDoDT"].ToString();
                        lblStc.Text = doc["SoTinChi"].ToString().PadLeft(2, '0');
                        lblKhoaQl.Text = doc["Khoa_VienQL"].ToString();
                        litMoTa.Text = doc["MoTaHP"].ToString();
                    }
                    doc.Close();
                }
                catch (Exception ex)
                {
                    // Hiển thị thông báo lỗi nếu có [cite: 87, 199]
                    Response.Write("<script>alert('Lỗi: " + ex.Message + "');</script>");
                }
            }
        }

        protected void btnQuayLai_Click(object sender, EventArgs e)
        {
            Response.Redirect("ProgramList.aspx");
        }
    }
}