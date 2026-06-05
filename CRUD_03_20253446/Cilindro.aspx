<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cilindro.aspx.cs" Inherits="CRUD_03_20253446.Cilindro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Cilindro - Área y Volumen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container mt-5">

            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">Cálculo de Área y Volumen de un Cilindro</h3>
                </div>
                <div class="card-body">

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Radio:</label>
                            <asp:TextBox ID="txtRadio" runat="server" 
                                CssClass="form-control" 
                                placeholder="Ingrese el radio"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Altura:</label>
                            <asp:TextBox ID="txtAltura" runat="server" 
                                CssClass="form-control" 
                                placeholder="Ingrese la altura"/>
                        </div>
                    </div>

                    <div class="d-grid gap-2 mb-4">
                        <asp:Button ID="btnCalcular" runat="server" 
                            Text="Calcular" 
                            CssClass="btn btn-primary"
                            OnClick="btnCalcular_Click"/>
                    </div>

                    <asp:Panel ID="pnlResultados" runat="server" Visible="false">
                        <div class="card border-success">
                            <div class="card-header bg-success text-white">
                                <h5 class="mb-0">Resultados</h5>
                            </div>
                            <div class="card-body">
                                <table class="table table-bordered table-striped">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Dato</th>
                                            <th>Valor</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>Radio</td>
                                            <td><asp:Label ID="lblRadio" runat="server"/></td>
                                        </tr>
                                        <tr>
                                            <td>Altura</td>
                                            <td><asp:Label ID="lblAltura" runat="server"/></td>
                                        </tr>
                                        <tr class="table-info">
                                            <td><strong>Área Total</strong></td>
                                            <td><asp:Label ID="lblArea" runat="server"/></td>
                                        </tr>
                                        <tr class="table-success">
                                            <td><strong>Volumen</strong></td>
                                            <td><asp:Label ID="lblVolumen" runat="server"/></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </asp:Panel>

                    <asp:Label ID="lblError" runat="server" 
                        CssClass="text-danger fw-bold" 
                        Visible="false"/>

                </div>
            </div>

        </div>
    </form>
</body>
</html>
