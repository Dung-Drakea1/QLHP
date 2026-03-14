using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace QLHP
{
    public partial class ProgramList : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["QLHP_CTH"].ConnectionString;

        // Biến để JavaScript nhận biết khi nào hiện Modal
        public string ShowModal = "false";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["saved"] != null)
                {
                    lblSaved.Text = "Đã lưu chương trình: " + Request.QueryString["saved"];
                }
                BindPrograms("");
            }
        }

        private void BindPrograms(string kw)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = @"SELECT ct.IDChuongTrinh, ct.TenChuongTrinh, 
                               COUNT(cd.IDHocPhan) as SoHP, SUM(cd.SoTinChi) as TongTC
                               FROM ChuongTrinh ct
                               LEFT JOIN ChuongTrinh_ChiTiet cd ON ct.IDChuongTrinh = cd.IDChuongTrinh
                               WHERE ct.TenChuongTrinh LIKE @kw OR ct.IDChuongTrinh LIKE @kw
                               GROUP BY ct.IDChuongTrinh, ct.TenChuongTrinh";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@kw", "%" + kw + "%");
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptPrograms.DataSource = dt;
                rptPrograms.DataBind();
                lblEmpty.Visible = (dt.Rows.Count == 0);
            }
        }

        protected void btnLoadDetail_Click(object sender, EventArgs e)
        {
            string id = hfCurrentCT.Value;
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = @"SELECT cd.HocKy, cd.IDHocPhan, hp.TenHocPhan, hp.SoTinChi, cd.LoaiHocPhan
                               FROM ChuongTrinh_ChiTiet cd
                               JOIN HocPhan hp ON cd.IDHocPhan = hp.IDHocPhan
                               WHERE cd.IDChuongTrinh = @id";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", id);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvDetail.DataSource = dt;
                gvDetail.DataBind();

                lblModalTitle.Text = "Chương trình: " + id;
                hlEdit.NavigateUrl = "CreateProgram.aspx?edit=" + id;

                // Tính tổng tín chỉ
                int total = 0;
                foreach (DataRow row in dt.Rows) total += Convert.ToInt32(row["SoTinChi"]);
                lblDetailTotal.Text = total.ToString() + " tín chỉ";

                ShowModal = "true"; // Bật cờ hiện modal
                BindPrograms(txtSearchCT.Text); // Giữ lại danh sách bên dưới
            }
        }

        protected void btnSearchCT_Click(object sender, EventArgs e)
        {
            BindPrograms(txtSearchCT.Text.Trim());
        }

        protected void btnResetCT_Click(object sender, EventArgs e)
        {
            txtSearchCT.Text = "";
            BindPrograms("");
        }

        protected void rptPrograms_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e) { }
    }
}