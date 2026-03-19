using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Configuration;

namespace WebPortal
{
    public partial class VehicleBooking : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // para gumana yung required field validation
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // connection string galing sa web.config
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["WebPortalDB"].ConnectionString;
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
                    con.Open(); 

                    string query = @"INSERT INTO VehicleBooking 
                                    (RequesterName, EventType, EventDate, EventTime, EventLocation, 
                                     VehicleType, VehicleCode, Purpose, Duration, Participants, PhoneNumber, 
                                     Email, Status, DateBooked) 
                                    VALUES (@RequesterName, @EventType, @EventDate, @EventTime, @EventLocation, 
                                            @VehicleType, @VehicleCode, @Purpose, @Duration, @Participants, @PhoneNumber, 
                                            @Email, @Status, @DateBooked)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    // nilalagay neto yung mga value galing sa form papunta sa SQL parameters
                    cmd.Parameters.AddWithValue("@RequesterName", txtRequesterName.Text);
                    cmd.Parameters.AddWithValue("@EventType", txtEventType.Text);

                    if (!string.IsNullOrEmpty(txtEventDate.Text))
                        cmd.Parameters.AddWithValue("@EventDate", DateTime.Parse(txtEventDate.Text));
                    else
                        cmd.Parameters.AddWithValue("@EventDate", DBNull.Value);

                    if (!string.IsNullOrEmpty(txtEventTime.Text))
                        cmd.Parameters.AddWithValue("@EventTime", TimeSpan.Parse(txtEventTime.Text));
                    else
                        cmd.Parameters.AddWithValue("@EventTime", DBNull.Value);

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
                    cmd.Parameters.AddWithValue("@Status", "Pending"); 
                    cmd.Parameters.AddWithValue("@DateBooked", DateTime.Now); 

                    cmd.ExecuteNonQuery(); 
                }

                ClearForm();
                Response.Redirect("~/BookingConfirmation.aspx");
            }
            catch (Exception ex)
            {
                ShowAlert($"Error: {ex.Message}");
            }
        }

        // para maconvert yung VehicleType sa VehicleCode sa database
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

        private void ClearForm()
        {
            txtRequesterName.Text = "";
            txtEventType.Text = "";
            txtEventDate.Text = "";
            txtEventTime.Text = "";
            txtEventLocation.Text = "";
            ddlVehicleType.SelectedIndex = 0; 
            txtPurpose.Text = "";
            txtDuration.Text = "";
            txtParticipants.Text = "";
            txtContactNumber.Text = "";
            txtEmail.Text = "";
        }

        private void ShowAlert(string message)
        {
            string script = $"alert('{message.Replace("'", "\\'")}');";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
        }
    }
}