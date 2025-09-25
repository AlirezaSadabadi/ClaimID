using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class RoleManagement : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void ButtonCreateRole_Click(object sender, EventArgs e)
    {
        if (Roles.RoleExists(TextBoxCreateRole.Text))
        {
            lblResult.Visible = true;
            lblResult.Text = "این نقش وجود دارد.";
        }
        else
        {
            Roles.CreateRole(TextBoxCreateRole.Text);
            lblResult.Visible = true;
            lblResult.Text = "نقش ایجاد گردید.";
        }
    }
    protected void ButtonDeleteRole_Click(object sender, EventArgs e)
    {
        if (Roles.RoleExists(TextBoxDeleteRole.Text))
        {
            Roles.DeleteRole(TextBoxDeleteRole.Text);
            lblResult.Visible = true;
            lblResult.Text = "نقش حذف گردید.";
        }
        else
        {
            lblResult.Visible = true;
            lblResult.Text = "نقشی با این نام در سیستم وجود ندارد.";
        }
    }
    protected void ButtonAssignRole_Click(object sender, EventArgs e)
    {
        if (Roles.RoleExists(TextBoxAssignRoleRole.Text))
        {
            if (Roles.IsUserInRole(TextBoxAssignRoleUser.Text, TextBoxAssignRoleRole.Text))
            {
                lblResult.Visible = true;
                lblResult.Text = " این کاربر از قبل نیز در این نقش وجود داشته است.";
            }
            else
            {
                Roles.AddUserToRole(TextBoxAssignRoleUser.Text, TextBoxAssignRoleRole.Text);
                lblResult.Visible = true;
                lblResult.Text = " نقش به کاربر مورد نظر انتساب داده شد.";
            }
        }
        else 
        {
            lblResult.Visible = true;
            lblResult.Text = "نقشی با این نام در سیستم وجود ندارد.";
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (Roles.IsUserInRole(TextBoxGetRoleUser.Text, TextBoxGetRoleRole.Text))
        {
            Roles.RemoveUserFromRole(TextBoxGetRoleUser.Text, TextBoxGetRoleRole.Text);
            lblResult.Visible = true;
            lblResult.Text = " نقش از کاربر مورد نظر گرفته شد.";
        }
        else 
        {
            lblResult.Visible = true;
            lblResult.Text = " این کاربر از قبل نیز در این نقش نبوده است.";
        }
    }
}
