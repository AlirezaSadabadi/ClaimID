<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Help.aspx.cs" Inherits="Help" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>Help مدیریت هویت،طبقه بندی اطلاعات manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table style="width: 100%">
            <tr>
                <td style="width: 53px; height: 630px">
                </td>
                <td style="font-weight: bold; font-size: 5mm; color: #002b56; height: 630px; background-color: #eeffff;">
                    ثبت اطلاعات<br />
                    &nbsp;&nbsp; کافی است بر روی لینک
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/EnterInformation.aspx">وارد کردن اطلاعات</asp:HyperLink>
                    کلیک کنید تا برای اولین بار اطلاعات مربوط به خود را وارد کنید. البته شما می توانید
                    اطلاعات وارد شده را بعدا نیز ویرایش کنید ولی این کار را بر روی نام ونام خانوادگی
                    خود نمی توانید انجام دهید.<br />
                    <br />
                    دفاع از نقل قول ها<br />
                    &nbsp;&nbsp; اگر در جایی از اینترنت ابراز نظر کردید کافی است نام کاربری manageID
                    خود را زیر گفته خود درج کنید ولینک مربوط به آن صفحه را در لینک های مربوط به خود
                    در manageID قرار دهید.<br />
                    &nbsp;&nbsp; حال اگر شخصی بخواهد در مورد گفته شما مطمئن شود کافی است به manageID
                    شما مراجعه کرده ولینک مورد نظر را در آنجا چک کند.<br />
                    <br />
                    تکذیب اطلاعات غلط<br />
                    &nbsp;&nbsp; شما می توانید لینک های مربوط به اطلاعاتی که به اشتباه به شما نسبت داده
                    شده است را در قسمت مربوط به لینک های تکذیب شده قرار دهید تا اطلاعاتی که مربوط به
                    شما نیستند نیز برای دیگران مشخص گردد.<br />
                    <br />
                    ارتباط با شما<br />
                    &nbsp;&nbsp; شما می توانید آدرس یا آدرس های ایمیل خود را در قسمت مربوط به آدرس ایمیل
                    قرار داده تا زمینه ارتباط دیگران با شما فراهم گردد.<br />
                    <br />
                    توضیحات<br />
                    &nbsp;&nbsp; قسمتی نیز برای توضیحات بیشتر در مورد بیوگرافی وچیزهای دیگری که مایلید
                    دیگران در رابطه با شما بدانند تعبیه شده است تا به جهانیان بهتر شناسانده شوید.<br />
                    <br />
                    &nbsp;&nbsp; شما می توانید شناسه کاربری خود را در اختیار هر شخصی که مایلید اطلاعاتی
                    در مورد شما کسب کند قرار دهید تا آن شخص بتواند در بخش جستجوی سایت، اطلاعات طبقه بندی
                    شده به سلیقه خودتان را مشاهده نماید.<br />
                    <br />
                    &nbsp;&nbsp; البته لازم به ذکر می باشد که بخش جستجوی سایت به گونه ای طراحی شده است
                    که امنیت اطلاعات شما کاملا حفظ می گردد وجای هیچگونه نگرانی برای شما نمی گذارد.&nbsp;</td>
                <td style="font-weight: bold; font-size: 5mm; width: 38px; height: 630px">
                </td>
            </tr>
        </table>
    
    </div>
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px; height: 21px">
                    <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Default.aspx">بازگشت</asp:HyperLink>&nbsp;
                    &nbsp;<asp:LoginStatus ID="LoginStatus2" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
