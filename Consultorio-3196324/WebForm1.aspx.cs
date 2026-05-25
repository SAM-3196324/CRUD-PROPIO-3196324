using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Consultorio_3196324
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        // 1. Recuperar la cadena de conexión que configuramos en tu Web.config
        private string strConexion = ConfigurationManager.ConnectionStrings["ConsultorioBD-3196324"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LlenarGrid();
            }
        }
        private void LlenarGrid()
        {
            using (OleDbConnection con = new OleDbConnection(strConexion))
            {
                // Cambia 'Pacientes' por el nombre exacto de tu tabla en Access
                string query = "SELECT IdPaciente, Nombre, Apellido, Telefono, MotivoConsulta FROM Pacientes";

                using (OleDbCommand cmd = new OleDbCommand(query, con))
                {
                    using (OleDbDataAdapter da = new OleDbDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvPacientes.DataSource = dt;
                        gvPacientes.DataBind(); // Esto hace que aparezca en pantalla
                    }
                }
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            using (OleDbConnection con = new OleDbConnection(strConexion))
            {
                string query = "INSERT INTO Pacientes (Nombre, Apellido, Telefono, MotivoConsulta) VALUES (?, ?, ?, ?)";
                using (OleDbCommand cmd = new OleDbCommand(query, con))
                {
                    // OLEDB usa parámetros por posición (?), añade en el mismo orden del query
                    cmd.Parameters.AddWithValue("@Nombre", txtNombre.Text);
                    cmd.Parameters.AddWithValue("@Apellido", txtApellido.Text);
                    cmd.Parameters.AddWithValue("@Telefono", txtTelefono.Text);
                    cmd.Parameters.AddWithValue("@Motivo", txtMotivoConsulta.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Al terminar, limpias el formulario y vuelves a llamar al Grid para ver el nuevo registro
            LimpiarCampos();
            LlenarGrid();
        }

        protected void btnModificar_Click(object sender, EventArgs e)
        {
            // Verificamos que realmente se haya seleccionado un paciente para modificar
            if (hfIdPaciente.Value == "0" || string.IsNullOrEmpty(hfIdPaciente.Value))
            {
                lblMensaje.Text = "⚠ Por favor, seleccione un paciente de la lista para modificar.";
                lblMensaje.CssClass = "alerta alerta-error";
                lblMensaje.Visible = true;
                return;
            }

            using (OleDbConnection con = new OleDbConnection(strConexion))
            {// Verificamos que realmente se haya seleccionado un paciente para modificar
                if (hfIdPaciente.Value == "0" || string.IsNullOrEmpty(hfIdPaciente.Value))
                {
                    lblMensaje.Text = "⚠ Por favor, seleccione un paciente de la lista para modificar.";
                    lblMensaje.CssClass = "alerta alerta-error";
                    lblMensaje.Visible = true;
                    return;
                }

                    string query = "UPDATE Pacientes SET Nombre = ?, Apellido = ?, Telefono = ?, MotivoConsulta = ? WHERE IdPaciente = ?";

                    using (OleDbCommand cmd = new OleDbCommand(query, con))
                    {
                        // OLEDB requiere los parámetros estrictamente en el mismo orden que aparecen en el query (?)
                        cmd.Parameters.AddWithValue("@Nombre", txtNombre.Text.Trim());
                        cmd.Parameters.AddWithValue("@Apellido", txtApellido.Text.Trim());
                        cmd.Parameters.AddWithValue("@Telefono", txtTelefono.Text.Trim());
                        cmd.Parameters.AddWithValue("@MotivoConsulta", txtMotivoConsulta.Text.Trim());
                        cmd.Parameters.AddWithValue("@IdPaciente", Convert.ToInt32(hfIdPaciente.Value));

                        con.Open();
                        int filasAfectadas = cmd.ExecuteNonQuery();

                        if (filasAfectadas > 0)
                        {
                            lblMensaje.Text = "✅ Paciente actualizado correctamente.";
                            lblMensaje.CssClass = "alerta alerta-exito";
                        }
                        else
                        {
                            lblMensaje.Text = "⚠ No se pudo actualizar el registro.";
                            lblMensaje.CssClass = "alerta alerta-error";
                        }
                        lblMensaje.Visible = true;
                    }
                }

                // Refrescar la pantalla
                LimpiarCampos();
                LlenarGrid();
            }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (hfIdPaciente.Value == "0" || string.IsNullOrEmpty(hfIdPaciente.Value))
            {
                lblMensaje.Text = "⚠ Seleccione un paciente del listado para poder eliminarlo.";
                lblMensaje.CssClass = "alerta alerta-error";
                lblMensaje.Visible = true;
                return;
            }

            EliminarRegistro(hfIdPaciente.Value);
        }

        // ACCIÓN: LIMPIAR FORMULARIO
        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            LimpiarCampos();
        }

        private void LimpiarCampos()
        {
            lblIdPaciente.Text = "— Auto —";
            hfIdPaciente.Value = "0";
            txtNombre.Text = "";
            txtApellido.Text = "";
            txtTelefono.Text = "";
            txtMotivoConsulta.Text = "";
        }
        protected void gvPacientes_RowCommand(object sender, GridViewCommandEventArgs e)
        {// Filtro para ignorar comandos del sistema (como cambiar de página)
            if (e.CommandName == "Page" || e.CommandName == "Sort") return;

            // 1. Aquí sí funciona el CommandArgument perfectamente
            int index = Convert.ToInt32(e.CommandArgument);

            // 2. Extraemos el ID real usando el DataKey de la fila
            string idPaciente = gvPacientes.DataKeys[index].Value.ToString();

            // Evaluar qué botón presionó el usuario
            if (e.CommandName == "Seleccionar")
            {
                using (OleDbConnection con = new OleDbConnection(strConexion))
                {
                    string query = "SELECT IdPaciente, Nombre, Apellido, Telefono, MotivoConsulta FROM Pacientes WHERE IdPaciente = ?";
                    using (OleDbCommand cmd = new OleDbCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@IdPaciente", Convert.ToInt32(idPaciente));
                        con.Open();

                        using (OleDbDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblIdPaciente.Text = reader["IdPaciente"].ToString();
                                hfIdPaciente.Value = reader["IdPaciente"].ToString();
                                txtNombre.Text = reader["Nombre"].ToString();
                                txtApellido.Text = reader["Apellido"].ToString();
                                txtTelefono.Text = reader["Telefono"].ToString();
                                txtMotivoConsulta.Text = reader["MotivoConsulta"].ToString();

                                lblMensaje.Visible = false;
                            }
                        }
                    }
                }
            }
            else if (e.CommandName == "EliminarFila")
            {
                EliminarRegistro(idPaciente);
            }
        }

        // Método auxiliar para eliminar
        private void EliminarRegistro(string id)
        {
            using (OleDbConnection con = new OleDbConnection(strConexion))
            {
                string query = "DELETE FROM Pacientes WHERE IdPaciente = ?";
                using (OleDbCommand cmd = new OleDbCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@IdPaciente", Convert.ToInt32(id));

                    con.Open();
                    cmd.ExecuteNonQuery();

                    lblMensaje.Text = "🗑 Paciente eliminado con éxito.";
                    lblMensaje.CssClass = "alerta alerta-exito";
                    lblMensaje.Visible = true;
                }
            }

            LimpiarCampos();
            LlenarGrid();
        }
    }
}