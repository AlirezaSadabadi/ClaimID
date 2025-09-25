<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WhatID.aspx.cs" Inherits="WhatID" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>What manage ID? مدیریت هویت،دسته بندی اطلاعات</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="width: 40px; font-size: 2cm; color: #1e90ff;">
                </td>
                <td align="left" style="font-weight: bold; font-size: 2cm; color: lime; background-color: #f7ffff;">
                    ?
                    ID</td>
                <td align="left" style="font-size: 2cm; color: silver; background-color: #f7ffff;">
                    manage&nbsp;
                </td>
                <td align="left" colspan="1" style="font-size: 2cm; color: #1e90ff; background-color: #f7ffff">
                    what is</td>
            </tr>
        </table>
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 40px">
                </td>
                <td style="font-weight: bold; background-color: #aee1ff;">
                    &nbsp;&nbsp; فرض کنید فردی به هر دلیلی خواستار دریافت اطلاعاتی در مورد شما از طریق
                    اینترنت باشد. راحت ترین راه ممکن جستجو از طریق موتورهای جستجو می باشد. اما چند
                    مشکل وجود دارد:<br />
                    <br />
                    &nbsp; &nbsp; 1. اطلاعاتی که این موتورها بر می گردانند ممکن است به علت تشابه اسمی
                    و یا مشکلاتی از این قبیل، به اشتباه به شما انتساب داده شده باشد. این مساله ایجاد
                    نگرانی برای شما می کند چرا که ممکن است اطلاعات اشتباه شخص دیگریِ، حق شما را ضایع
                    کند.<br />
                    &nbsp;&nbsp; 2 . ممکن است اطلاعات برگردانده شده توسط این موتورها بسیار طولانی و
                    بدون طبقه بندی صحیح باشد. که موجب گمراه شدن فرد جستجو کننده می گردد.<br />
                    <br />
                    &nbsp;&nbsp; manageID این مشکلات را مرتفع ساخته است. manageID امکان پی گیری، بررسی
                    صحت، دسته بندی وتفسیر اطلاعات شخصی شما دراینترنت را فراهم می کند.<br />
                    <br />
                    &nbsp;&nbsp; بنابراین مردم به سادگی می توانند اطلاعات مرتبط با شما را از طریق اینترنت
                    دریافت نمایند.</td>
            </tr>
        </table>
        <table id="TABLE1" style="width: 100%" onclick="return TABLE1_onclick()">
            <tr>
                <td style="width: 50px; height: 107px">
                </td>
                <td style="width: 344px; height: 107px; font-weight: bold; background-color: #e4f8ff;">
                </td>
                <td style="font-weight: bold; font-size: 7mm; width: 533px; color: #6699cc; height: 107px;">
                    manageID امکان پی گیری، بررسی صحت، دسته بندی وتفسیر اطلاعات شخصی شما را در اینترنت
                    فراهم می کند.</td>
                <td style="font-weight: bold; font-size: 8mm; color: navy; width: 301px; height: 107px; background-color: #e4f8ff;">
                </td>
            </tr>
        </table>
    
    </div>
        <table style="width: 100%">
            <tr>
                <td style="width: 40px; height: 216px;">
                </td>
                <td style="font-weight: bold; height: 216px; background-color: #aee1ff;">
                    &nbsp;&nbsp; از دیگر موارد مهم استفاده از manageID، دفاع از نقل قول های شخصی در
                    وب می باشد. که از آن تحت عنوان "مدیریت هویت در وب" یاد می شود.<br />
                    <br />
                    &nbsp;&nbsp; برای این منظور کافی است در زیر نقل قول خود در هر جای اینترنت که باشد،
                    نام کاربری مربوط به manageID خود را قرار دهید ولینک مربوط به آن صفحه بخصوص در اینترنت
                    را در manageID خود تصدیق کنید. حال اگر شخصی بخواهد در مورد گفته شما مطمئن شود کافی
                    است به manageID شما مراجعه کرده وصدق گفته شما را دریابد.<br />
                    <br />
                    &nbsp;&nbsp; چیزی شبیه به امضا دیجیتال، با این تفاوت که اکثر امضاهای دیجیتال را
                    می توان به راحتی جعل کرد.</td>
            </tr>
        </table>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Login.aspx">بازگشت</asp:HyperLink></td>
            </tr>
        </table>
    </form>
</body>
</html>
