using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Drawing;
using System.Configuration;

namespace WebPortal
{
    public partial class ResidencyRecords : System.Web.UI.Page
    {
        // connection string galing sa web.config
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            string editId = Request.QueryString["edit"];
            if (!string.IsNullOrEmpty(editId) && !IsPostBack)
            {
                ShowEditForm(editId); 
            }

            LoadRecords(); 
        }

        private void LoadRecords()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                con.Open();

                // kukunin neto te yung records sa database tapos naka order by again
                string query = "SELECT * FROM Residency ORDER BY RI_ID DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataReader reader = cmd.ExecuteReader();

                string rows = "";

                while (reader.Read())
                {
                    rows += "<tr>";
                    rows += "<td>" + reader["RI_ID"] + "</td>";
                    rows += "<td>" + reader["Name"] + "</td>";

                    string dob = "";
                    if (reader["DateOfBirth"] != DBNull.Value)
                    {
                        dob = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                    }
                    rows += "<td>" + dob + "</td>";

                    rows += "<td>" + reader["PlaceOfBirth"] + "</td>";

                    string gender = reader["Gender"] != DBNull.Value ? reader["Gender"].ToString() : "";
                    rows += "<td>" + gender + "</td>";

                    rows += "<td>" + reader["Address"] + "</td>";
                    rows += "<td>" + reader["LengthOfStay"] + "</td>";
                    rows += "<td>" + reader["CivilStatus"] + "</td>";
                    rows += "<td>" + reader["Citizenship"] + "</td>";
                    rows += "<td>" + reader["PhoneNumber"] + "</td>";
                    rows += "<td>" + reader["PurposeOfCertificate"] + "</td>";
                    rows += "<td>" + reader["Email"] + "</td>";

                    string status = reader["Status"] != DBNull.Value ? reader["Status"].ToString() : "Pending";
                    string statusClass = GetStatusClass(status);
                    rows += "<td><span class='status-badge " + statusClass + "'>" + status + "</span></td>";

                    rows += "<td class='action-buttons'>";
                    rows += "<a href='?edit=" + reader["RI_ID"] + "' class='edit-btn'>Edit</a>";
                    rows += "</td>";

                    rows += "</tr>";
                }

                reader.Close();

                if (rows == "")
                {
                    recordsBody.InnerHtml = "<tr><td colspan='14' class='no-records'>No records found.</td></tr>";
                }
                else
                {
                    recordsBody.InnerHtml = rows; 
                }
            }
        }

        private string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Pending": return "status-pending";
                case "Processing": return "status-processing";
                case "For Release": return "status-forrelease";
                case "Released": return "status-released";
                case "Rejected": return "status-rejected";
                default: return "status-pending";
            }
        }

        private void ShowEditForm(string id)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    // para mahanap yung record based sa ID
                    string query = "SELECT * FROM Residency WHERE RI_ID = @id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        hfUpdateID.Value = reader["RI_ID"].ToString(); 
                        lblUpdateID.Text = reader["RI_ID"].ToString(); 
                        txtName.Text = reader["Name"].ToString();

                        if (reader["DateOfBirth"] != DBNull.Value)
                        {
                            txtDOB.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                        }

                        txtPlaceOfBirth.Text = reader["PlaceOfBirth"]?.ToString() ?? "";

                        if (reader["Gender"] != DBNull.Value)
                        {
                            ddlGender.SelectedValue = reader["Gender"].ToString();
                        }
                        else
                        {
                            ddlGender.SelectedIndex = 0;
                        }

                        txtAddress.Text = reader["Address"]?.ToString() ?? "";
                        txtLengthOfStay.Text = reader["LengthOfStay"]?.ToString() ?? "";
                        ddlCivilStatus.SelectedValue = reader["CivilStatus"]?.ToString() ?? "Single";
                        txtCitizenship.Text = reader["Citizenship"]?.ToString() ?? "";
                        txtPhone.Text = reader["PhoneNumber"]?.ToString() ?? "";
                        txtPurpose.Text = reader["PurposeOfCertificate"]?.ToString() ?? "";
                        txtEmail.Text = reader["Email"]?.ToString() ?? "";

                        if (reader["Status"] != DBNull.Value)
                        {
                            ddlStatus.SelectedValue = reader["Status"].ToString();
                        }
                        else
                        {
                            ddlStatus.SelectedValue = "Pending";
                        }

                        pnlUpdate.Visible = true; 
                        lblUpdateMessage.Text = ""; // i-cclear yung messages
                    }

                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                // pag may error
                lblUpdateMessage.Text = "Error loading record: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    string query = @"UPDATE Residency SET 
                        Name = @Name, DateOfBirth = @DateOfBirth, PlaceOfBirth = @PlaceOfBirth, 
                        Gender = @Gender, Address = @Address, LengthOfStay = @LengthOfStay, 
                        CivilStatus = @CivilStatus, Citizenship = @Citizenship, PhoneNumber = @PhoneNumber, 
                        PurposeOfCertificate = @Purpose, Email = @Email, Status = @Status
                        WHERE RI_ID = @id";

                    SqlCommand cmd = new SqlCommand(query, con);

                    // ilalagay neto yung mga data galing sa form sa database
                    cmd.Parameters.AddWithValue("@Name", txtName.Text);

                    if (!string.IsNullOrEmpty(txtDOB.Text))
                    {
                        cmd.Parameters.AddWithValue("@DateOfBirth", DateTime.Parse(txtDOB.Text));
                    }
                    else
                    {
                        cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);
                    }

                    cmd.Parameters.AddWithValue("@PlaceOfBirth", txtPlaceOfBirth.Text);
                    cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue); 
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                    cmd.Parameters.AddWithValue("@LengthOfStay", txtLengthOfStay.Text);
                    cmd.Parameters.AddWithValue("@CivilStatus", ddlCivilStatus.SelectedValue); 
                    cmd.Parameters.AddWithValue("@Citizenship", txtCitizenship.Text);
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text);
                    cmd.Parameters.AddWithValue("@Purpose", txtPurpose.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue); 
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(hfUpdateID.Value));

                    cmd.ExecuteNonQuery(); // para ma-update na sa database


                    // para ma-update yung handledBy sa DocumentUpdates sa database
                    try
                    {
                        // kukunin lang neto kung sino yung staff na naka-login
                        int currentStaffId = 0;
                        if (Session["StaffID"] != null)
                        {
                            currentStaffId = Convert.ToInt32(Session["StaffID"]);
                        }

                        // hinahanap neto yung UpdateID sa DocumentUpdates para sa record
                        string getUpdateIdQuery = @"
                            SELECT UpdateID 
                            FROM DocumentUpdates 
                            WHERE ServiceCode = 'B' AND SourceID = @SourceID";

                        SqlCommand getCmd = new SqlCommand(getUpdateIdQuery, con);
                        getCmd.Parameters.AddWithValue("@SourceID", Convert.ToInt32(hfUpdateID.Value));

                        object result = getCmd.ExecuteScalar();

                        if (result != null && currentStaffId > 0)
                        {
                            int updateId = Convert.ToInt32(result);

                            string updateHandledQuery = @"
                                UPDATE DocumentUpdates 
                                SET HandledBy = @StaffID, 
                                    HandledDate = GETDATE() 
                                WHERE UpdateID = @UpdateID";

                            SqlCommand handledCmd = new SqlCommand(updateHandledQuery, con);
                            handledCmd.Parameters.AddWithValue("@StaffID", currentStaffId);
                            handledCmd.Parameters.AddWithValue("@UpdateID", updateId);
                            handledCmd.ExecuteNonQuery(); 
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Error updating HandledBy: " + ex.Message);
                    }
                }

                lblUpdateMessage.Text = "Record updated successfully! Refreshing...";
                lblUpdateMessage.ForeColor = Color.Green;

                ClientScript.RegisterStartupScript(this.GetType(), "refresh",
                    "setTimeout(function(){ window.location.href='ResidencyRecords.aspx'; }, 2000);", true);
            }
            catch (Exception ex)
            {
                lblUpdateMessage.Text = "Error updating record: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        // eto yung nagha-handle pag clinick yung CANCEL button
        protected void btnCancelUpdate_Click(object sender, EventArgs e)
        {
            pnlUpdate.Visible = false; // para matago ulit yung panel
        }
    }
}