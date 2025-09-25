using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class _Default : System.Web.UI.Page 
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = User.Identity.Name;
        if (Roles.IsUserInRole(Label1.Text,"administrator"))
        {
            HyperLinkRoleManagement.Visible = true;
            HyperLinkUserManagement.Visible = true;
            HyperLinkProblemManagement.Visible = true;
        }
        if (Roles.IsUserInRole(Label1.Text,"manager"))
        {
            HyperLinkProblemManagement.Visible = true;
        }
    }
    protected void LinkLogout_Click(object sender, EventArgs e)
    {
        FormsAuthentication.SignOut();
        Roles.DeleteCookie();
        FormsAuthentication.RedirectToLoginPage();
    }
    protected void DetailsView1_PageIndexChanging(object sender, DetailsViewPageEventArgs e)
    {

    }
}
