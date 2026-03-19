using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Drawing;
using System.Configuration;
using System.Data; // para sa CommandType

namespace WebPortal
{
    public partial class BarangayClearanceRecords : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // chinecheck lang kung may "edit" ba sa URL (example: ?edit=5)
            string editId = Request.QueryString["edit"];
            if (!string.IsNullOrEmpty(editId) && !IsPostBack)
            {
                ShowEditForm(editId);
            }

            LoadRecords(); 
        }

        // eto yung naglo-load ng lahat ng records galing sa database
        private void LoadRecords()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                con.Open();

                // kukunin neto te yung records sa database tapos naka order by sa pinaka bago
                string query = "SELECT * FROM BarangayClearance ORDER BY BR_ID DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataReader reader = cmd.ExecuteReader();

                string rows = "";

                while (reader.Read())
                {
                    rows += "<tr>";
                    rows += "<td>" + reader["BR_ID"] + "</td>";
                    rows += "<td>" + reader["Name"] + "</td>";

                    string dob = "";
                    if (reader["DateOfBirth"] != DBNull.Value)
                    {
                        dob = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                    }
                    rows += "<td>" + dob + "</td>";

                    rows += "<td>" + reader["PlaceOfBirth"] + "</td>";
                    rows += "<td>" + reader["Gender"] + "</td>";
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

                    // edit button to na kapag clinick may lalabas na ?edit=ID sa URL
                    rows += "<td class='action-buttons'>";
                    rows += "<a href='?edit=" + reader["BR_ID"] + "' class='edit-btn'>Edit</a>";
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
                    recordsBody.InnerHtml = rows; // ilalagay lang neto yung binuong rows sa table
                }
            }
        }

        // eto yung nagbibigay ng CSS class para sa status badge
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

                    // para lang mahanap yung record based sa ID
                    string query = "SELECT * FROM BarangayClearance WHERE BR_ID = @id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // lagay lahat ng values sa form fields
                        hfUpdateID.Value = reader["BR_ID"].ToString(); 
                        lblUpdateID.Text = reader["BR_ID"].ToString(); 
                        txtName.Text = reader["Name"].ToString();

                        if (reader["DateOfBirth"] != DBNull.Value)
                        {
                            txtDOB.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                        }

                        txtPlaceOfBirth.Text = reader["PlaceOfBirth"].ToString();

                        if (reader["Gender"] != DBNull.Value)
                        {
                            ddlGender.SelectedValue = reader["Gender"].ToString();
                        }

                        txtAddress.Text = reader["Address"].ToString();
                        txtLengthOfStay.Text = reader["LengthOfStay"].ToString();
                        ddlCivilStatus.SelectedValue = reader["CivilStatus"].ToString();
                        txtCitizenship.Text = reader["Citizenship"].ToString();
                        txtPhone.Text = reader["PhoneNumber"].ToString();
                        txtPurpose.Text = reader["PurposeOfCertificate"].ToString();
                        txtEmail.Text = reader["Email"].ToString();

                        if (reader["Status"] != DBNull.Value)
                        {
                            ddlStatus.SelectedValue = reader["Status"].ToString();
                        }
                        else
                        {
                            ddlStatus.SelectedValue = "Pending";
                        }

                        pnlUpdate.Visible = true; 
                        lblUpdateMessage.Text = ""; 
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

        // eto yung nagha-handle pag clinick yung UPDATE RECORD button
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    string query = @"UPDATE BarangayClearance SET 
                        Name = @Name, DateOfBirth = @DateOfBirth, PlaceOfBirth = @PlaceOfBirth, 
                        Gender = @Gender, Address = @Address, LengthOfStay = @LengthOfStay, 
                        CivilStatus = @CivilStatus, Citizenship = @Citizenship, PhoneNumber = @PhoneNumber, 
                        PurposeOfCertificate = @Purpose, Email = @Email, Status = @Status
                        WHERE BR_ID = @id";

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

                    // i-cconvert sa number yung length of stay neto
                    int lengthOfStay = 0;
                    int.TryParse(txtLengthOfStay.Text, out lengthOfStay);
                    cmd.Parameters.AddWithValue("@LengthOfStay", lengthOfStay);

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
                            WHERE ServiceCode = 'A' AND SourceID = @SourceID";

                        SqlCommand getCmd = new SqlCommand(getUpdateIdQuery, con);
                        getCmd.Parameters.AddWithValue("@SourceID", Convert.ToInt32(hfUpdateID.Value));

                        object result = getCmd.ExecuteScalar();

                        if (result != null && currentStaffId > 0)
                        {
                            int updateId = Convert.ToInt32(result);

                            // iu-update lang kung sino yung gumawa tapos anong date niya ginawa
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

                // ni-rrefresh neto yung page ng 2 seconds para makita yung update
                ClientScript.RegisterStartupScript(this.GetType(), "refresh",
                    "setTimeout(function(){ window.location.href='BarangayClearanceRecords.aspx'; }, 2000);", true);
            }
            catch (Exception ex)
            {
                lblUpdateMessage.Text = "Error updating record: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        protected void btnCancelUpdate_Click(object sender, EventArgs e)
        {
            pnlUpdate.Visible = false; // para matago yung update panel
        }
    }
}