using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebPortal
{
    public partial class VehicleBookingRecords : System.Web.UI.Page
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
            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    string query = "SELECT * FROM VehicleBooking ORDER BY VB_ID DESC";
                    SqlCommand cmd = new SqlCommand(query, con);
                    SqlDataReader reader = cmd.ExecuteReader();

                    string rows = "";

                    while (reader.Read())
                    {
                        string id = reader["VB_ID"].ToString();

                        string eventTime = "";
                        if (reader["EventTime"] != DBNull.Value)
                        {
                            TimeSpan time = (TimeSpan)reader["EventTime"];
                            eventTime = DateTime.Today.Add(time).ToString("hh:mm tt"); // para ma convert sa 12hr format
                        }

                        string status = reader["Status"] != DBNull.Value ? reader["Status"].ToString() : "Pending";
                        string statusClass = GetStatusClass(status); // para sa kulay
                        string email = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                        string phone = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";
                        string eventDate = "";
                        if (reader["EventDate"] != DBNull.Value)
                        {
                            eventDate = Convert.ToDateTime(reader["EventDate"]).ToString("yyyy-MM-dd");
                        }
                        string dateBooked = "";
                        if (reader["DateBooked"] != DBNull.Value)
                        {
                            dateBooked = Convert.ToDateTime(reader["DateBooked"]).ToString("yyyy-MM-dd");
                        }

                        // HTML rows para sa table
                        rows += "<tr>";
                        rows += "<td>" + id + "</td>";
                        rows += "<td>" + reader["RequesterName"] + "</td>";
                        rows += "<td>" + reader["EventType"] + "</td>";
                        rows += "<td>" + eventDate + "</td>";
                        rows += "<td>" + eventTime + "</td>";
                        rows += "<td>" + reader["EventLocation"] + "</td>";
                        rows += "<td>" + reader["VehicleType"] + "</td>";
                        rows += "<td>" + reader["Duration"] + "</td>";
                        rows += "<td>" + reader["Participants"] + "</td>";
                        rows += "<td>" + phone + "</td>";
                        rows += "<td>" + email + "</td>";
                        rows += "<td><span class='status-badge " + statusClass + "'>" + status + "</span></td>";
                        rows += "<td>" + dateBooked + "</td>";

                        // edit button to na kapag clinick may lalabas na ?edit=ID sa URL
                        rows += "<td class='action-buttons'>";
                        rows += "<a href='?edit=" + id + "' class='edit-btn'>Edit</a>";
                        rows += "</td>";

                        rows += "</tr>";
                    }

                    reader.Close();

                    // magpapakita lang to teh kung walang records
                    if (rows == "")
                        recordsBody.InnerHtml = "<tr><td colspan='14' class='no-records'>No records found.</td></tr>";
                    else
                        recordsBody.InnerHtml = rows; // ilalagay lang neto yung binuong rows sa table
                }
            }
            catch (Exception ex)
            {
                // pag may error
                recordsBody.InnerHtml = "<tr><td colspan='14' style='color:red; text-align:center;'>Error: " + ex.Message + "</td></tr>";
            }
        }

        // eto yung nagbibigay ng CSS class
        private string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Pending": return "status-pending";
                case "Approved": return "status-approved";
                case "Ongoing": return "status-ongoing";
                case "Completed": return "status-completed";
                case "Cancelled": return "status-cancelled";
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

                    // para lang mahanap yung record based ulit sa ID
                    string query = "SELECT * FROM VehicleBooking WHERE VB_ID = @id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // ilalagay lang neto yung lahat ng values sa form fields
                        hfUpdateID.Value = reader["VB_ID"].ToString();
                        lblUpdateID.Text = reader["VB_ID"].ToString();
                        txtRequesterName.Text = reader["RequesterName"].ToString();
                        txtEventType.Text = reader["EventType"].ToString();

                        if (reader["EventDate"] != DBNull.Value)
                        {
                            DateTime eventDate = Convert.ToDateTime(reader["EventDate"]);
                            txtEventDate.Text = eventDate.ToString("yyyy-MM-dd");
                        }
                        else
                        {
                            txtEventDate.Text = "";
                        }

                        if (reader["EventTime"] != DBNull.Value)
                        {
                            TimeSpan time = (TimeSpan)reader["EventTime"];
                            txtEventTime.Text = time.ToString(@"hh\:mm");
                        }
                        else
                        {
                            txtEventTime.Text = "";
                        }

                        txtEventLocation.Text = reader["EventLocation"].ToString();

                        string vehicleType = reader["VehicleType"] != DBNull.Value ? reader["VehicleType"].ToString() : "";

                        ListItem item = ddlVehicleType.Items.FindByValue(vehicleType);
                        if (item != null)
                        {
                            ddlVehicleType.SelectedValue = vehicleType; // kung may match pipiliin neto yun
                        }
                        else
                        {
                            ddlVehicleType.SelectedIndex = 0; // kung wala ang pipiliin niya is yung default
                            System.Diagnostics.Debug.WriteLine("Vehicle type '" + vehicleType + "' not found in dropdown list");
                        }

                        txtPurpose.Text = reader["Purpose"] != DBNull.Value ? reader["Purpose"].ToString() : "";
                        txtDuration.Text = reader["Duration"] != DBNull.Value ? reader["Duration"].ToString() : "";
                        txtParticipants.Text = reader["Participants"] != DBNull.Value ? reader["Participants"].ToString() : "";

                        txtContactNumber.Text = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";

                        if (reader["Email"] != DBNull.Value)
                        {
                            txtEmail.Text = reader["Email"].ToString();
                        }
                        else
                        {
                            txtEmail.Text = "";
                        }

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

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtRequesterName.Text))
                {
                    lblUpdateMessage.Text = "Requester name is required.";
                    lblUpdateMessage.ForeColor = Color.Red;
                    return;
                }

                if (ddlVehicleType.SelectedItem == null || string.IsNullOrEmpty(ddlVehicleType.SelectedValue))
                {
                    lblUpdateMessage.Text = "Please select a vehicle type.";
                    lblUpdateMessage.ForeColor = Color.Red;
                    return;
                }

                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    string query = @"UPDATE VehicleBooking SET 
                        RequesterName = @RequesterName, 
                        EventType = @EventType, 
                        EventDate = @EventDate, 
                        EventTime = @EventTime, 
                        EventLocation = @EventLocation, 
                        VehicleType = @VehicleType,
                        VehicleCode = @VehicleCode,   /* FIXED: Added missing VehicleCode */
                        Purpose = @Purpose, 
                        Duration = @Duration, 
                        Participants = @Participants, 
                        PhoneNumber = @PhoneNumber,
                        Email = @Email,
                        Status = @Status
                        WHERE VB_ID = @id";

                    SqlCommand cmd = new SqlCommand(query, con);

                    // ilalagay neto yung mga data na galing sa form doon sa database
                    cmd.Parameters.AddWithValue("@RequesterName", txtRequesterName.Text);
                    cmd.Parameters.AddWithValue("@EventType", txtEventType.Text);

                    if (!string.IsNullOrEmpty(txtEventDate.Text))
                    {
                        try
                        {
                            DateTime eventDate = DateTime.ParseExact(txtEventDate.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture);
                            cmd.Parameters.AddWithValue("@EventDate", eventDate);
                        }
                        catch
                        {
                            cmd.Parameters.AddWithValue("@EventDate", DBNull.Value);
                        }
                    }
                    else
                    {
                        cmd.Parameters.AddWithValue("@EventDate", DBNull.Value);
                    }

                    if (!string.IsNullOrEmpty(txtEventTime.Text))
                    {
                        try
                        {
                            TimeSpan time = TimeSpan.Parse(txtEventTime.Text);
                            cmd.Parameters.AddWithValue("@EventTime", time);
                        }
                        catch
                        {
                            cmd.Parameters.AddWithValue("@EventTime", DBNull.Value);
                        }
                    }
                    else
                    {
                        cmd.Parameters.AddWithValue("@EventTime", DBNull.Value);
                    }

                    cmd.Parameters.AddWithValue("@EventLocation", txtEventLocation.Text);
                    cmd.Parameters.AddWithValue("@VehicleType", ddlVehicleType.SelectedValue);

                    string vehicleCode = GetVehicleCodeFromType(ddlVehicleType.SelectedValue);
                    cmd.Parameters.AddWithValue("@VehicleCode", vehicleCode);

                    cmd.Parameters.AddWithValue("@Purpose", txtPurpose.Text);

                    // para ma convert sa number yung duration at participants
                    int duration = 0;
                    int.TryParse(txtDuration.Text, out duration);
                    cmd.Parameters.AddWithValue("@Duration", duration);

                    int participants = 0;
                    int.TryParse(txtParticipants.Text, out participants);
                    cmd.Parameters.AddWithValue("@Participants", participants);

                    cmd.Parameters.AddWithValue("@PhoneNumber", txtContactNumber.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue); 
                    cmd.Parameters.AddWithValue("@id", Convert.ToInt32(hfUpdateID.Value));

                    cmd.ExecuteNonQuery(); // para ma-update na sa database

                    // para ma update yung handledby sa serviceupdates sa database
                    try
                    {
                        // para sa gumagamit na staff
                        int currentStaffId = 0;
                        if (Session["StaffID"] != null)
                        {
                            currentStaffId = Convert.ToInt32(Session["StaffID"]);
                        }

                        string getUpdateIdQuery = @"
                            SELECT UpdateID 
                            FROM ServiceUpdates 
                            WHERE ServiceCode = 'C' AND SourceID = @SourceID";

                        SqlCommand getCmd = new SqlCommand(getUpdateIdQuery, con);
                        getCmd.Parameters.AddWithValue("@SourceID", Convert.ToInt32(hfUpdateID.Value));

                        object result = getCmd.ExecuteScalar();

                        if (result != null && currentStaffId > 0)
                        {
                            int updateId = Convert.ToInt32(result);

                            string updateHandledQuery = @"
                                UPDATE ServiceUpdates 
                                SET HandledBy = @StaffID, 
                                    HandledDate = GETDATE() 
                                WHERE UpdateID = @UpdateID";

                            SqlCommand handledCmd = new SqlCommand(updateHandledQuery, con);
                            handledCmd.Parameters.AddWithValue("@StaffID", currentStaffId);
                            handledCmd.Parameters.AddWithValue("@UpdateID", updateId);
                            handledCmd.ExecuteNonQuery(); // para ma-update na sa database
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Error updating HandledBy: " + ex.Message);
                    }

                    int rowsAffected = 1; // pag nag-update na siya baks

                    if (rowsAffected > 0)
                    {
                        lblUpdateMessage.Text = "Record updated successfully! Refreshing...";
                        lblUpdateMessage.ForeColor = Color.Green;

                        ClientScript.RegisterStartupScript(this.GetType(), "refresh",
                            "setTimeout(function(){ window.location.href='VehicleBookingRecords.aspx'; }, 2000);", true);
                    }
                    else
                    {
                        lblUpdateMessage.Text = "No records were updated.";
                        lblUpdateMessage.ForeColor = Color.Orange;
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                // pag may error sa database
                lblUpdateMessage.Text = "Database error: " + sqlEx.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
            catch (Exception ex)
            {
                // pag may error sa records
                lblUpdateMessage.Text = "Error updating record: " + ex.Message;
                lblUpdateMessage.ForeColor = Color.Red;
            }
        }

        // para ma convert yung vehicletype to vehiclecode sa database
        private string GetVehicleCodeFromType(string vehicleType)
        {
            switch (vehicleType)
            {
                case "Ambulance":
                    return "A";
                case "Fire Truck":
                    return "B";
                case "Patrol Car":
                    return "C";
                case "Utility Vehicle":
                    return "D";
                case "Multi-Purpose Vehicle":
                    return "E";
                default:
                    return null;
            }
        }

        protected void btnCancelUpdate_Click(object sender, EventArgs e)
        {
            pnlUpdate.Visible = false;
        }
    }
}