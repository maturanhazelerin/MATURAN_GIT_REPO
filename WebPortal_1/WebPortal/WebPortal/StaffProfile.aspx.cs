using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebPortal
{
    public partial class StaffProfile : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // chinecheck if naka login ka pero kapag hindi pa mapupunta ka sa login page
            if (Session["StaffLoggedIn"] == null || (bool)Session["StaffLoggedIn"] != true)
            {
                Response.Redirect("~/StaffAccount.aspx");
            }

            if (!IsPostBack)
            {
                LoadProfileData(); 
            }
        }

        // eto yung taga load ng profile data ng staff galing database
        private void LoadProfileData()
        {
            try
            {
                // kunukuha neto yung StaffID na naka save sa session nung naka login
                int staffId = Convert.ToInt32(Session["StaffID"]);

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    // query para kunin yung details ng staff
                    // yung LEFT JOIN sa EmployeePosition para makuha yung position title
                    string query = @"
                        SELECT 
                            s.EmployeeID,
                            s.EmployeeFullName,
                            ep.PositionTitle AS EmployeePosition,
                            s.PhoneNumber
                        FROM Staff s
                        LEFT JOIN EmployeePosition ep ON s.PositionID = ep.PositionID
                        WHERE s.StaffID = @StaffID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@StaffID", staffId);

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        lblEmployeeID.Text = reader["EmployeeID"].ToString();
                        lblFullName.Text = reader["EmployeeFullName"].ToString();
                        lblPosition.Text = reader["EmployeePosition"].ToString();

                        // tinitignan kung may laman yung PhoneNumber pero kung wala edi ilalagay don is "Not provided"
                        lblPhoneNumber.Text = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "Not provided";
                    }
                    else
                    {
                        // kung walang mahanap edi dun sa far away babalik sa staffhome
                        Response.Redirect("~/StaffHome.aspx");
                    }

                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                // pag may error
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error loading profile: {ex.Message}');", true);
            }
        }
    }
}