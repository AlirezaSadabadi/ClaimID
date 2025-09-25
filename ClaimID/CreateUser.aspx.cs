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
using System.Security.Cryptography;

public partial class CreateUser : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (TextBox1.Text != null)
        {
            if (TextBox1.Text == Label1.Text )
                Label2.Text = "xh12398";            
        }        
        Label1.Text = RandomNumberGenerator.Create().GetHashCode().ToString();
    }

    protected void btnCreate_Click(object sender, EventArgs e)
    {
        if (Label2.Text == "xh12398")
        {
            Label2.Text = "a";
            if (txtConfirmPassword.Text == txtPassword.Text)
            {
                string userName = txtUserId.Text;
                string password = txtPassword.Text;
                string email = txtEmail.Text;
                string passwordQuestion = ddlPasswordQuestion.SelectedValue;
                string passwordAnswer = txtPasswordAnswer.Text;

                MembershipCreateStatus result;
                Membership.CreateUser(userName, password, email, passwordQuestion, passwordAnswer, true, out result);
                lblResults.Visible = true;
                switch (result)
                {
                    case MembershipCreateStatus.Success:
                        Roles.AddUserToRole(userName, "user");
                        txtUserId.Text = null;
                        txtPassword.Text = null;
                        txtEmail.Text = null;
                        ddlPasswordQuestion.SelectedIndex = -1;
                        txtPasswordAnswer.Text = null;
                        TextBox1.Text = null;
                        lblResults.Text = "ثبت نام شما موفقیت آمیز بود.لطفا بر روی لینک بازگشت کلیک کنید.";
                        
                        break;
                    case MembershipCreateStatus.InvalidUserName:
                        lblResults.Text = "نام کاربری مورد نظر شما فاقد اعتبار می باشد. لطفا نام کاربری دیگری انتخاب کنید.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.InvalidPassword:
                        lblResults.Text = "کلمه عبور مورد نظر فاقد اعتبار می باشد. برای امنیت بیشتر لازم است کلمه عبور شامل دست کم هفت کاراکتر بوده و در آن از کاراکترهایی نظیر .،@،!،؟،%و... نیز استفاده شده باشد.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.InvalidEmail:
                        lblResults.Text = "آدرس ایمیل شما فاقد قالب استاندارد می باشد.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.InvalidQuestion:
                        lblResults.Text = "لطفا سوال امنیتی مناسبی را انتخاب کنید.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.InvalidAnswer:
                        lblResults.Text = "لطفا فیلد مربوط به پاسخ سوال امنیتی را پر کنید.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.DuplicateUserName:
                        lblResults.Text = "نام کاربری مورد نظر شما قبلا توسط فرد دیگری انتخاب شده است.لطفا نام کاربری دیگری انتخاب کنید.";
                        TextBox1.Text = null;
                        
                        break;
                    case MembershipCreateStatus.DuplicateEmail:
                        lblResults.Text = "آدرس ایمیل مورد نظر در سیستم وجود دارد.لطفا آدرس دیگری را وارد نمایید.";
                        TextBox1.Text = null;
                        
                        break;
                    default:
                        lblResults.Text = "متاسفانه در هنگام ساخته شدن کاربر جدید مشکلی رخ داد.لطفا دوباره تلاش کنید.";
                        TextBox1.Text = null;
                        
                        break;
                }
                
            }
            else
            {
                lblResults.Visible = true;
                lblResults.Text = "کلمه عبور را درست تایید نکرده اید  .";
                txtPassword.Text = null;
                txtConfirmPassword.Text = null;
                TextBox1.Text = null;
                
            }
        }
        else 
        {
            lblResults.Visible = true;
            lblResults.Text = " کد امنیتی را اشتباه وارد کرده اید .";
            TextBox1.Text = null;  
        }
    }
}
