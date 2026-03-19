using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Drawing;
using System.Configuration;

namespace WebPortal
{
    public partial class StaffHome : System.Web.UI.Page
    {
        // connection string galing sa web.config
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            // chinecheck if naka login ka pero kapag hindi pa mapupunta ka sa login page
            if (Session["StaffLoggedIn"] == null || (bool)Session["StaffLoggedIn"] != true)
                Response.Redirect("~/StaffAccount.aspx");

            string deleteId = Request.QueryString["delete"];
            if (!string.IsNullOrEmpty(deleteId))
            {
                DeleteAnnouncement(deleteId); 
                Response.Redirect("StaffHome.aspx"); // ni-rrefresh yung page para mawala yung ?delete sa URL
            }

            string editId = Request.QueryString["edit"];
            if (!string.IsNullOrEmpty(editId) && !IsPostBack)
            {
                ShowEditForm(editId); // para makita yung edit form sa announcement
            }

            LoadAnnouncements(); 
        }

        private void LoadAnnouncements()
        {
            try
            {
                DataTable dt = new DataTable(); 

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();
                    // kinukuha lahat ng announcements tapos naka order by sa pinaka newest
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Announcements ORDER BY DatePosted DESC", con);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    adapter.Fill(dt); // para malagay sa DataTable yung nakuha sa database
                }

                announcementContent.Controls.Clear();

                if (dt.Rows.Count == 0)
                {
                    announcementContent.Controls.Add(new Literal { Text = "<p style='text-align:center;color:#666;'>No announcements yet.</p>" });
                    return;
                }

                string html = "";

                foreach (DataRow row in dt.Rows)
                {
                    string id = row["AN_ID"].ToString();
                    string title = row["Title"].ToString();
                    string content = row["Content"].ToString();
                    DateTime datePosted = Convert.ToDateTime(row["DatePosted"]);

                    html += $@"
                    <div class='announcement-card'>
                        <h3>{title}</h3>
                        <p>{content}</p>
                        <div class='announcement-footer'>
                            <span class='announcement-date'>Posted: {datePosted:MMMM dd, yyyy}</span>
                            <div class='announcement-actions'>
                                <a href='?edit={id}' class='announcement-edit'>Edit</a>
                                <a href='?delete={id}' class='announcement-delete' onclick='return confirm(""Are you sure you want to delete this announcement?"")'>Delete</a>
                            </div>
                        </div>
                    </div>";
                }

                announcementContent.Controls.Add(new Literal { Text = html });
            }
            catch (Exception ex)
            {
                // pag may error
                announcementContent.Controls.Add(new Literal { Text = $"<p style='color:red;text-align:center;'>Error loading announcements: {ex.Message}</p>" });
            }
        }

        private void ShowEditForm(string id)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();
                    // para lang mahanap yung announcement based dun sa ID
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Announcements WHERE AN_ID = @id", con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        hfUpdateAnnouncementID.Value = reader["AN_ID"].ToString(); 
                        lblUpdateAnnouncementID.Text = reader["AN_ID"].ToString(); 
                        txtUpdateTitle.Text = reader["Title"].ToString();
                        txtUpdateContent.Text = reader["Content"].ToString();

                        pnlUpdateAnnouncement.Visible = true; 
                        lblUpdateMessage.Text = ""; 
                    }
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                lblUpdateMessage.Text = "Error loading announcement: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        // Dito nabubura announcement
        private void DeleteAnnouncement(string id)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("DELETE FROM Announcements WHERE AN_ID = @id", con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));
                    cmd.ExecuteNonQuery(); // para mabura na sa database
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Delete error: " + ex.Message);
            }
        }

        protected void btnAddAnnouncement_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return; // para sa validation

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO Announcements (Title, Content, DatePosted) VALUES (@title, @content, @datePosted)", con);
                    cmd.Parameters.AddWithValue("@title", txtNewTitle.Text);
                    cmd.Parameters.AddWithValue("@content", txtNewContent.Text);
                    cmd.Parameters.AddWithValue("@datePosted", DateTime.Now); 
                    cmd.ExecuteNonQuery(); // para ma-save na sa database
                }

                txtNewTitle.Text = "";
                txtNewContent.Text = "";

                Response.Redirect("~/StaffHome.aspx");
            }
            catch (Exception ex)
            {
                // pag may error
                ShowAlert($"Error: {ex.Message}");
            }
        }

        protected void btnUpdateAnnouncement_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return; // oara sa validation

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE Announcements SET Title = @title, Content = @content WHERE AN_ID = @id", con);
                    cmd.Parameters.AddWithValue("@title", txtUpdateTitle.Text);
                    cmd.Parameters.AddWithValue("@content", txtUpdateContent.Text);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(hfUpdateAnnouncementID.Value));

                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("StaffHome.aspx");
            }
            catch (Exception ex)
            {
                // pag may error
                lblUpdateMessage.Text = "Error updating announcement: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        protected void btnCancelUpdateAnnouncement_Click(object sender, EventArgs e)
        {
            pnlUpdateAnnouncement.Visible = false; // para matago yung panel niya
        }

        private void ShowAlert(string message)
        {
            string script = $"alert('{message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
        }
    }
}