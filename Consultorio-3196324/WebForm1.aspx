<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Consultorio_3196324.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Consultorio 3196324</title>
    <style>
        /* ============================================================
           ESTILOS GENERALES
        ============================================================ */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #0d1f0d;
            color: #e8f5e9;
            min-height: 100vh;
        }

        /* ============================================================
           ENCABEZADO
        ============================================================ */
        .header {
            background: linear-gradient(135deg, #1b5e20, #2e7d32);
            padding: 20px 40px;
            display: flex;
            align-items: center;
            gap: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.5);
            border-bottom: 3px solid #4caf50;
        }

        .header-icon {
            font-size: 40px;
        }

        .header h1 {
            font-size: 26px;
            font-weight: 700;
            color: #a5d6a7;
            letter-spacing: 1px;
        }

        .header p {
            font-size: 13px;
            color: #81c784;
            margin-top: 3px;
        }

        /* ============================================================
           CONTENEDOR PRINCIPAL
        ============================================================ */
        .main-container {
            max-width: 1100px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* ============================================================
           PANEL / TARJETA
        ============================================================ */
        .card {
            background: #1a2e1a;
            border: 1px solid #2e7d32;
            border-radius: 10px;
            padding: 28px;
            margin-bottom: 30px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.4);
        }

        .card-title {
            font-size: 16px;
            font-weight: 700;
            color: #66bb6a;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            border-bottom: 2px solid #2e7d32;
            padding-bottom: 10px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ============================================================
           ALERTAS
        ============================================================ */
        .alerta {
            padding: 12px 18px;
            border-radius: 7px;
            font-size: 14px;
            margin-bottom: 18px;
            border-left: 4px solid;
        }

        .alerta-exito {
            background-color: #1b3a1b;
            border-color: #4caf50;
            color: #a5d6a7;
        }

        .alerta-error {
            background-color: #3a1b1b;
            border-color: #f44336;
            color: #ef9a9a;
        }

        /* ============================================================
           FORMULARIO
        ============================================================ */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            font-size: 13px;
            font-weight: 600;
            color: #81c784;
            text-transform: uppercase;
            letter-spacing: 0.8px;
        }

        .form-group label span.requerido {
            color: #ef5350;
            margin-left: 3px;
        }

        .form-group input[type="text"],
        .form-group textarea {
            width: 100%;
            padding: 10px 14px;
            background-color: #0d2b0d;
            border: 1px solid #388e3c;
            border-radius: 6px;
            color: #e8f5e9;
            font-size: 14px;
            transition: border-color 0.25s, box-shadow 0.25s;
        }

        .form-group input[type="text"]:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #66bb6a;
            box-shadow: 0 0 0 3px rgba(76,175,80,0.2);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }

        /* ============================================================
           VALIDADORES
        ============================================================ */
        .validador {
            font-size: 12px;
            color: #ff7043;
            margin-top: 2px;
            font-weight: 500;
        }

        .validation-summary-box {
            background: #3a1b1b;
            border: 1px solid #e53935;
            border-radius: 7px;
            padding: 14px 18px;
            margin-bottom: 16px;
            color: #ef9a9a;
            font-size: 13px;
        }

        .validation-summary-box ul {
            padding-left: 18px;
        }

        .validation-summary-box li {
            margin-bottom: 4px;
        }

        /* ============================================================
           BOTONES
        ============================================================ */
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 22px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 10px 24px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            letter-spacing: 0.5px;
            transition: transform 0.15s, box-shadow 0.15s, background 0.2s;
        }

        .btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 14px rgba(0,0,0,0.4);
        }

        .btn:active {
            transform: translateY(0);
        }

        .btn-guardar {
            background: linear-gradient(135deg, #2e7d32, #43a047);
            color: #fff;
        }

        .btn-guardar:hover {
            background: linear-gradient(135deg, #388e3c, #4caf50);
        }

        .btn-modificar {
            background: linear-gradient(135deg, #1565c0, #1976d2);
            color: #fff;
        }

        .btn-modificar:hover {
            background: linear-gradient(135deg, #1976d2, #2196f3);
        }

        .btn-eliminar {
            background: linear-gradient(135deg, #b71c1c, #c62828);
            color: #fff;
        }

        .btn-eliminar:hover {
            background: linear-gradient(135deg, #c62828, #e53935);
        }

        .btn-limpiar {
            background: linear-gradient(135deg, #4e342e, #5d4037);
            color: #d7ccc8;
        }

        .btn-limpiar:hover {
            background: linear-gradient(135deg, #5d4037, #6d4c41);
        }

        /* ============================================================
           CAMPO ID (solo lectura)
        ============================================================ */
        .id-badge {
            display: inline-block;
            background: #0d2b0d;
            border: 1px dashed #4caf50;
            border-radius: 6px;
            padding: 9px 14px;
            font-size: 14px;
            color: #69f0ae;
            min-width: 100px;
            font-weight: 700;
        }

        /* ============================================================
           GRIDVIEW (TABLA)
        ============================================================ */
        .table-wrapper {
            overflow-x: auto;
        }

        table.grid-tabla {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        table.grid-tabla th {
            background: linear-gradient(135deg, #1b5e20, #2e7d32);
            color: #c8e6c9;
            padding: 12px 14px;
            text-align: left;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            font-size: 12px;
            white-space: nowrap;
        }

        table.grid-tabla td {
            padding: 11px 14px;
            border-bottom: 1px solid #1e3e1e;
            color: #c8e6c9;
            vertical-align: middle;
        }

        table.grid-tabla tr:nth-child(even) td {
            background-color: #152b15;
        }

        table.grid-tabla tr:hover td {
            background-color: #1e4620;
            transition: background 0.2s;
        }

        table.grid-tabla tr.selected-row td {
            background-color: #1a5c1a !important;
            border-left: 3px solid #69f0ae;
        }

        /* Botones dentro de la tabla */
        .btn-tabla-sel {
            padding: 5px 14px;
            border: 1px solid #4caf50;
            border-radius: 4px;
            background: transparent;
            color: #a5d6a7;
            font-size: 12px;
            cursor: pointer;
            transition: background 0.2s;
            margin-right: 4px;
        }

        .btn-tabla-sel:hover {
            background: #2e7d32;
        }

        .btn-tabla-del {
            padding: 5px 14px;
            border: 1px solid #e53935;
            border-radius: 4px;
            background: transparent;
            color: #ef9a9a;
            font-size: 12px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-tabla-del:hover {
            background: #b71c1c;
        }

        /* Sin registros */
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #4caf50;
            font-size: 15px;
        }

        /* ============================================================
           FOOTER
        ============================================================ */
        .footer {
            text-align: center;
            padding: 20px;
            color: #388e3c;
            font-size: 12px;
            border-top: 1px solid #1b3a1b;
            margin-top: 20px;
        }

        /* ============================================================
           RESPONSIVE
        ============================================================ */
        @media (max-width: 650px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full-width {
                grid-column: 1;
            }

            .header h1 {
                font-size: 18px;
            }

            .btn-group {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- ============================================================
             ENCABEZADO
        ============================================================ -->
        <div class="header">
            <span class="header-icon">🏥</span>
            <div>
                <h1>Consultorio Médico</h1>
                <p>Sistema de Gestión de Pacientes &mdash; ID: 3196324</p>
            </div>
        </div>

        <div class="main-container">

            <!-- ============================================================
                 MENSAJES DE ESTADO
            ============================================================ -->
            <asp:Label ID="lblMensaje" runat="server" Visible="false" />

            <!-- ============================================================
                 TARJETA: FORMULARIO
            ============================================================ -->
            <div class="card">
                <div class="card-title">
                    📋 Datos del Paciente
                </div>

                <!-- RESUMEN DE VALIDACIONES -->
                <asp:ValidationSummary
                    ID="vsResumen"
                    runat="server"
                    CssClass="validation-summary-box"
                    HeaderText="Por favor corrija los siguientes errores:"
                    DisplayMode="BulletList"
                    ShowSummary="true"
                    ShowMessageBox="false" />

                <div class="form-grid">

                    <!-- ID (solo lectura) -->
                    <div class="form-group">
                        <label>ID Paciente</label>
                        <span class="id-badge">
                            <asp:Label ID="lblIdPaciente" runat="server" Text="— AutoNumerico —" />
                        </span>
                        <asp:HiddenField ID="hfIdPaciente" runat="server" Value="0" />
                    </div>

                    <!-- Teléfono -->
                    <div class="form-group">
                        <label>Teléfono <span class="requerido">*</span></label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="" MaxLength="15" />
                        <asp:RegularExpressionValidator
                            ID="revTelefono"
                            runat="server"
                            ControlToValidate="txtTelefono"
                            ValidationExpression="^\d+$"
                            ErrorMessage="El teléfono debe contener únicamente dígitos."
                            Text="⚠ Solo se permiten números."
                            CssClass="validador"
                            Display="Dynamic" />
                    </div>

                    <!-- Nombre -->
                    <div class="form-group">
                        <label>Nombre <span class="requerido">*</span></label>
                        <asp:TextBox ID="txtNombre" runat="server" MaxLength="80" />
                        <asp:RequiredFieldValidator
                            ID="rfvNombre"
                            runat="server"
                            ControlToValidate="txtNombre"
                            ErrorMessage="El Nombre es obligatorio."
                            Text="⚠ El nombre es obligatorio."
                            CssClass="validador"
                            Display="Dynamic" />
                    </div>

                    <!-- Apellido -->
                    <div class="form-group">
                        <label>Apellido <span class="requerido">*</span></label>
                        <asp:TextBox ID="txtApellido" runat="server" MaxLength="80" />
                        <asp:RequiredFieldValidator
                            ID="rfvApellido"
                            runat="server"
                            ControlToValidate="txtApellido"
                            ErrorMessage="El Apellido es obligatorio."
                            Text="⚠ El apellido es obligatorio."
                            CssClass="validador"
                            Display="Dynamic" />
                    </div>

                    <!-- Motivo Consulta (ancho completo) -->
                    <div class="form-group full-width">
                        <label>Motivo de Consulta</label>
                        <asp:TextBox
                            ID="txtMotivoConsulta"
                            runat="server"
                            TextMode="MultiLine"
                            Rows="3"
                            MaxLength="500" />
                    </div>

                </div><!-- fin form-grid -->

                <!-- BOTONES DE ACCIÓN -->
                <div class="btn-group">
                    <asp:Button
                        ID="btnGuardar"
                        runat="server"
                        Text="💾  Guardar"
                        CssClass="btn btn-guardar"
                        OnClick="btnGuardar_Click" />

                    <asp:Button
                        ID="btnModificar"
                        runat="server"
                        Text="✏  Modificar"
                        CssClass="btn btn-modificar"
                        OnClick="btnModificar_Click"
                        CausesValidation="true" />

                    <asp:Button
                        ID="btnEliminar"
                        runat="server"
                        Text="🗑  Eliminar"
                        CssClass="btn btn-eliminar"
                        OnClick="btnEliminar_Click"
                        CausesValidation="false"
                        OnClientClick="return confirm('¿Está seguro de eliminar este paciente?');" />

                    <asp:Button
                        ID="btnLimpiar"
                        runat="server"
                        Text="🔄  Limpiar"
                        CssClass="btn btn-limpiar"
                        OnClick="btnLimpiar_Click"
                        CausesValidation="false" />
                </div>

            </div><!-- fin card formulario -->

            <!-- ============================================================
                 TARJETA: LISTADO
            ============================================================ -->
            <div class="card">
                <div class="card-title">
                    📊 Lista de Pacientes Registrados
                </div>

                <div class="table-wrapper">
                    <asp:GridView
                        ID="gvPacientes"
                        runat="server"
                        AutoGenerateColumns="false"
                        CssClass="grid-tabla"
                        EmptyDataText=""
                        OnRowCommand="gvPacientes_RowCommand"
                        DataKeyNames="IdPaciente" OnSelectedIndexChanged="Page_Load">

                        <Columns>
                            <asp:BoundField DataField="IdPaciente"       HeaderText="ID"              ItemStyle-Width="60px" />
                            <asp:BoundField DataField="Nombre"           HeaderText="Nombre"          />
                            <asp:BoundField DataField="Apellido"         HeaderText="Apellido"        />
                            <asp:BoundField DataField="Telefono"         HeaderText="Teléfono"        />
                            <asp:BoundField DataField="MotivoConsulta"   HeaderText="Motivo Consulta" ItemStyle-Width="220px" />

                            <asp:ButtonField
                                ButtonType="Button"
                                Text="✏ Seleccionar"
                                CommandName="Seleccionar"
                                ItemStyle-Width="120px"
                                ControlStyle-CssClass="btn-tabla-sel" />

                            <asp:ButtonField
                                ButtonType="Button"
                                Text="🗑 Eliminar"
                                CommandName="EliminarFila"
                                ItemStyle-Width="100px"
                                ControlStyle-CssClass="btn-tabla-del" />
                        </Columns>

                        <EmptyDataTemplate>
                            <div class="empty-state">
                                🩺 No hay pacientes registrados aún.
                            </div>
                        </EmptyDataTemplate>

                    </asp:GridView>
                </div>

            </div><!-- fin card listado -->

        </div>
        <div class="footer">
            SAMUEL MENDOZA-3196324</div>
    </form>
</body>
</html>
