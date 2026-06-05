using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUD_03_20253446
{
    public partial class Cilindro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            double radio, altura;

            if (double.TryParse(txtRadio.Text, out radio) && double.TryParse(txtAltura.Text, out altura))
            {
                if (radio > 0 && altura > 0)
                {
                    double area = 2 * Math.PI * radio * radio + 2 * Math.PI * radio * altura;
                    double volumen = Math.PI * radio * radio * altura;

                    lblRadio.Text = radio.ToString("F2");
                    lblAltura.Text = altura.ToString("F2");
                    lblArea.Text = area.ToString("F2");
                    lblVolumen.Text = volumen.ToString("F2");

                    pnlResultados.Visible = true;
                    lblError.Visible = false;
                }
                else
                {
                    lblError.Text = "El radio y la altura deben ser mayores a 0.";
                    lblError.Visible = true;
                    pnlResultados.Visible = false;
                }
            }
            else
            {
                lblError.Text = "Por favor ingrese valores numéricos válidos.";
                lblError.Visible = true;
                pnlResultados.Visible = false;
            }
        }
    }
}