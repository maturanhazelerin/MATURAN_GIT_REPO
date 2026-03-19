using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;      // pang-connect sa database
using System.Configuration;        // para mabasa yung connection string sa web.config

namespace WebPortal
{
    public partial class BarangayClearance : System.Web.UI.Page
    {
        // Ito teh yung connection string galing sa web.config
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // para gumana yung required field validation
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // chinecheck kung may error sa validation
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int lengthOfStay = 0;
                if (!string.IsNullOrEmpty(txtLengthOfStay.Text))
                {
                    int.TryParse(txtLengthOfStay.Text, out lengthOfStay);
                }

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    // sql command eto para makapag insert ng data
                    string strcmd = @"INSERT INTO BarangayClearance 
                                    (Name, DateOfBirth, PlaceOfBirth, Gender, Address, LengthOfStay, 
                                     CivilStatus, Citizenship, PhoneNumber, PurposeOfCertificate, Email, Status) 
                                    VALUES (@Name, @DateOfBirth, @PlaceOfBirth, @Gender, @Address, @LengthOfStay, 
                                            @CivilStatus, @Citizenship, @PhoneNumber, @Purpose, @Email, @Status)";

                    SqlCommand cmd = new SqlCommand(strcmd, con);

                    cmd.Parameters.AddWithValue("@Name", txtName.Text);
                    // kung may date of birth, i-ssave niya pero kung wala, ilalagay niya is NULL
                    if (!string.IsNullOrEmpty(txtDOB.Text))
                        cmd.Parameters.AddWithValue("@DateOfBirth", DateTime.Parse(txtDOB.Text));
                    else
                        cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);

                    cmd.Parameters.AddWithValue("@PlaceOfBirth", txtPlaceOfBirth.Text);
                    cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);     
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                    cmd.Parameters.AddWithValue("@LengthOfStay", lengthOfStay);
                    cmd.Parameters.AddWithValue("@CivilStatus", ddlCivilStatus.SelectedValue);  
                    cmd.Parameters.AddWithValue("@Citizenship", txtCitizenship.Text);
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text);
                    cmd.Parameters.AddWithValue("@Purpose", txtPurpose.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Status", "Pending");  // pending muna sa status parang ito yung default kapag napunta sa loob ng sql

                    cmd.ExecuteNonQuery();  // para malagay na siya sa database natin
                }

                ClearForm();  // i-cclear lang yung form after malagay
                Response.Redirect("~/Confirmation.aspx");  // mapupunta dito sa page nato kapag nag submit
            }
            catch (Exception ex)
            {
                // Alert pag may error lang
                Response.Write("<script>alert('May error: " + ex.Message + "');</script>");
            }
        }

        // eto yung naglilinis ng lahat ng fields
        private void ClearForm()
        {
            txtName.Text = "";
            txtDOB.Text = "";
            txtPlaceOfBirth.Text = "";
            ddlGender.SelectedIndex = 0;      
            txtAddress.Text = "";
            txtLengthOfStay.Text = "";
            ddlCivilStatus.SelectedIndex = 0;  
            txtCitizenship.Text = "";
            txtPhone.Text = "";
            txtPurpose.Text = "";
            txtEmail.Text = "";
        }
    }
}