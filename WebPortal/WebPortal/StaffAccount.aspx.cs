using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebPortal
{
    public partial class StaffAccount : System.Web.UI.Page
    {
        // connection string galing sa web.config
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return; 
            }

            // gineget lang neto yung username at password na nilagay sa form then tatanggalin yung extra spaces
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open(); 

                    // para makita if nag match ba yung username at password
                    string query = @"
                        SELECT 
                            s.StaffID,
                            s.EmployeeID,
                            s.EmployeeFullName,
                            ep.PositionTitle AS EmployeePosition,
                            s.PhoneNumber,
                            s.Username
                        FROM Staff s
                        INNER JOIN EmployeePosition ep ON s.PositionID = ep.PositionID
                        WHERE s.Username = @Username 
                        AND s.Password = @Password";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password);

                    SqlDataReader reader = cmd.ExecuteReader();

                    // kapag nag match yung username at password magproceed siya
                    if (reader.Read())
                    {
                        Session["StaffLoggedIn"] = true;          
                        Session["StaffID"] = reader["StaffID"];       
                        Session["EmployeeID"] = reader["EmployeeID"]; 
                        Session["EmployeeFullName"] = reader["EmployeeFullName"]; 
                        Session["EmployeePosition"] = reader["EmployeePosition"]; 
                        Session["PhoneNumber"] = reader["PhoneNumber"]; 
                        Session["Username"] = reader["Username"];     

                        reader.Close();

                        // para lang ma redirect dito sa page ng staffhome
                        Response.Redirect("~/StaffHome.aspx");
                    }
                    else
                    {
                        // mag-aalert kapag may mali or hindi mahanap
                        ClientScript.RegisterStartupScript(this.GetType(), "alert",
                            "alert('Invalid username or password!');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                // error sa database
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    $"alert('Error: {ex.Message}');", true);
            }
        }
    }
}