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
    public partial class Residency : System.Web.UI.Page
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

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return; 
            }

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open(); // connection sa database

                    // sql command para makapag-insert ng bagong residency request sa database
                    string strcmd = @"INSERT INTO Residency 
                                    (Name, DateOfBirth, PlaceOfBirth, Gender, Address, LengthOfStay, 
                                     CivilStatus, Citizenship, PhoneNumber, PurposeOfCertificate, Email, Status) 
                                    VALUES (@Name, @DateOfBirth, @PlaceOfBirth, @Gender, @Address, @LengthOfStay, 
                                            @CivilStatus, @Citizenship, @PhoneNumber, @Purpose, @Email, @Status)";

                    SqlCommand cmd = new SqlCommand(strcmd, con);

                    // nilalagay neto yung mga value galing form papunta sa SQL (para safe sa SQL daw injection)
                    cmd.Parameters.AddWithValue("@Name", txtName.Text);

                    if (!string.IsNullOrEmpty(txtDOB.Text))
                        cmd.Parameters.AddWithValue("@DateOfBirth", DateTime.Parse(txtDOB.Text));
                    else
                        cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);

                    cmd.Parameters.AddWithValue("@PlaceOfBirth", txtPlaceOfBirth.Text);
                    cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue); 
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                    cmd.Parameters.AddWithValue("@LengthOfStay", txtLengthOfStay.Text);
                    cmd.Parameters.AddWithValue("@CivilStatus", ddlCivilStatus.SelectedValue); 
                    cmd.Parameters.AddWithValue("@Citizenship", txtCitizenship.Text);
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text);
                    cmd.Parameters.AddWithValue("@Purpose", txtPurpose.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Status", "Pending"); 

                    cmd.ExecuteNonQuery(); // para ma-save na sa database manaych
                }

                ClearForm(); 
                Response.Redirect("~/Confirmation.aspx"); // para ma redirect 
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('May error: " + ex.Message + "');</script>");
            }
        }

        // para ma-clear 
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