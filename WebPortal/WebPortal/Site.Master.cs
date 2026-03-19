using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebPortal
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // eto yung nagchecheck kung may naka login na staff
            if (Session["StaffLoggedIn"] != null && (bool)Session["StaffLoggedIn"] == true)
            {
                // eto yung nakikita kapag naka-login yung staff
                btnStaffPublish.Visible = true;           // Publish button - visible para makapag-add ng announcements
                btnPendingRequests.Visible = true;        // Pending Requests button - visible para makita mga requests
                btnStaffProfile.Visible = true;            // Profile button - visible para makita profile ng staff
                btnServices.Visible = false;              // Services button - para matago kasi hindi naman kailangan
                btnFooterAction.Text = "LOGOUT";          // papalitan yung footer button text to LOGOUT
                btnFooterAction.PostBackUrl = null;       // tatanggalin neto yung PostBackUrl para magamit yung button
            }
            else
            {
                // eto naman yung sa user view
                btnStaffPublish.Visible = false;          // Publish button - nakatago kasi for staff lang to
                btnPendingRequests.Visible = false;       // Pending Requests button - ito rin
                btnStaffProfile.Visible = false;           // Profile button - ito rin
                btnServices.Visible = true;               // Services button - need nila to kasi para sa request
                btnFooterAction.Text = "EMPLOYEE LOGIN";   // footer button text - LOGIN
                btnFooterAction.PostBackUrl = "~/StaffAccount.aspx";  // para mapunta sa login page
            }
        }

        protected void btnFooterAction_Click(object sender, EventArgs e)
        {
            // kung may naka-login or kung may nag-click ng LOGOUT
            if (Session["StaffLoggedIn"] != null && (bool)Session["StaffLoggedIn"] == true)
            {
                Session.Clear();
                Session.Abandon();  
                Response.Redirect("~/Default.aspx");
            }
            else
            {
                // kung wala naka login then dadalhin ka neto don
                Response.Redirect("~/StaffAccount.aspx");
            }
        }
    }
}