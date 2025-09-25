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

public partial class Problems : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Text = User.Identity.Name;
        try
        {
            Label5.Text = DateTime.Now.Date.ToString();
            ((TextBox)DetailsView1.FindControl("TextBox3")).Text = Label5.Text;
        }

        catch
        { }
    }
    
    
    protected void DetailsView1_ItemUpdating(object sender, DetailsViewUpdateEventArgs e)
    {
        Label5.Text = DateTime.Now.ToString();
    }
    protected void DetailsView1_ItemCreated(object sender, EventArgs e)
    {
        try
         {        
           ((TextBox)DetailsView1.FindControl("TextBox4")).Text = Label5.Text;
         }
         catch
         { }
    }
    protected void LinkButton1_Click1(object sender, EventArgs e)
    {
        DetailsView1.ChangeMode(DetailsViewMode.Insert);
            
    }
}
