using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient; // pang-connect sa database
using System.Data;
using System.Configuration; // para mabasa yung connection string sa web.config

namespace WebPortal
{
    public partial class Default : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAnnouncements();
            }
        }

        private void LoadAnnouncements()
        {
            try
            {
                DataTable dt = new DataTable(); // table ng data galing database

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    // kukunin neto te yung announcements sa database tapos naka order by sa pinaka newest
                    SqlCommand cmd = new SqlCommand("SELECT Title, Content, DatePosted FROM Announcements ORDER BY DatePosted DESC", con);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    adapter.Fill(dt); // ilalagay sa Table yung nakuha sa database
                }

                // burahin muna yung laman ng announcement
                announcementContent.Controls.Clear();

                // magpapakita lang to kapag wala ka pang announcement
                if (dt.Rows.Count == 0)
                {
                    announcementContent.Controls.Add(new Literal { Text = "<p style='text-align:center;color:#666;'>No announcements at this time.</p>" });
                    return;
                }

                string html = "";

                foreach (DataRow row in dt.Rows)
                {
                    string title = row["Title"].ToString();
                    string content = row["Content"].ToString();
                    DateTime datePosted = Convert.ToDateTime(row["DatePosted"]);

                    html += $@"
                    <div class='announcement-card'>
                        <h3>{title}</h3>
                        <p>{content}</p>
                        <div class='announcement-date'>Posted: {datePosted:MMMM dd, yyyy}</div>
                    </div>";
                }

                announcementContent.Controls.Add(new Literal { Text = html });
            }
            catch (Exception ex)
            {
                announcementContent.Controls.Add(new Literal { Text = $"<p style='color:red;text-align:center;'>Error loading announcements: {ex.Message}</p>" });
            }
        }
    }
}