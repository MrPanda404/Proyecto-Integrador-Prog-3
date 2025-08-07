using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Entidades;

namespace GRUPO7_TPINTEGRADOR
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["Usuario"] != null)
            {
                Usuario user = (Usuario)Session["Usuario"];
                if (user.Admin)
                {
                    Server.Transfer("~/webFormsADMIN/HomeADMIN.aspx");
                }
                else
                {
                    Server.Transfer("~/webFormsUSER/HomeUSUARIO.aspx");
                }
            }
            else
                Server.Transfer("~/webFormsUSER/HomeUSUARIO.aspx");
        }
    }
}