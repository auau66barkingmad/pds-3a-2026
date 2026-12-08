using AppWebExemplo.Configs;
using AppWebExemplo.Model;

namespace AppWebExemplo.DAO
{
    public class VeiculoDAO
    {
        private readonly Conexao _conexao;

    
        public VeiculoDAO(Conexao conexao)
        {
            _conexao = conexao;
        }

        public List<Veiculo> ListarTodos()
        {
            var lista = new List<Veiculo>();

            using var con = _conexao.GetConnection();

            string sql = "SELECT * FROM veiculos";

            using var comando = con.CreateCommand();
            comando.CommandText = sql;

            using var leitor = comando.ExecuteReader();

            while (leitor.Read())
            {
                var veiculo = new Veiculo();

                veiculo.Id = leitor.GetInt32("id_vei");
                veiculo.Placa = leitor.GetString("placa_vei");
                veiculo.Marca = leitor.GetString("marca_vei");
                veiculo.Modelo = leitor.GetString("modelo_vei");
                veiculo.Ano = leitor.GetInt32("ano_vei");
                veiculo.Cor = leitor.GetString("cor_vei");
                veiculo.Combustivel = leitor.GetString("combustivel_vei");
                veiculo.Quilometragem = leitor.GetInt32("quilometragem_vei");
                veiculo.Valor = leitor.GetDecimal("valor_vei");

                lista.Add(veiculo);
            }

            return lista;
        }

 
        public Veiculo? BuscarPorId(int id)
        {
            using var con = _conexao.GetConnection();

            string sql = "SELECT * FROM veiculos WHERE id_vei = @id";

            using var comando = con.CreateCommand();
            comando.CommandText = sql;
            comando.Parameters.AddWithValue("@id", id);

            using var leitor = comando.ExecuteReader();

            if (leitor.Read())
            {
                var veiculo = new Veiculo();

                veiculo.Id = leitor.GetInt32("id_vei");
                veiculo.Placa = leitor.GetString("placa_vei");
                veiculo.Marca = leitor.GetString("marca_vei");
                veiculo.Modelo = leitor.GetString("modelo_vei");
                veiculo.Ano = leitor.GetInt32("ano_vei");
                veiculo.Cor = leitor.GetString("cor_vei");
                veiculo.Combustivel = leitor.GetString("combustivel_vei");
                veiculo.Quilometragem = leitor.GetInt32("quilometragem_vei");
                veiculo.Valor = leitor.GetDecimal("valor_vei");

                return veiculo;
            }

            return null;
        }

        public void Inserir(Veiculo veiculo)
        {
            using var con = _conexao.GetConnection();

            string sql = @"INSERT INTO veiculos
                (placa_vei, marca_vei, modelo_vei, ano_vei,
                cor_vei, combustivel_vei, quilometragem_vei, valor_vei)
                VALUES
                (@placa, @marca, @modelo, @ano,
                @cor, @combustivel, @quilometragem, @valor)";

            using var comando = con.CreateCommand();

            comando.CommandText = sql;

            AdicionarParametros(comando, veiculo);

            comando.ExecuteNonQuery();
        }


        public void Atualizar(Veiculo veiculo)
        {
            using var con = _conexao.GetConnection();

            string sql = @"UPDATE veiculos SET
                placa_vei = @placa,
                marca_vei = @marca,
                modelo_vei = @modelo,
                ano_vei = @ano,
                cor_vei = @cor,
                combustivel_vei = @combustivel,
                quilometragem_vei = @quilometragem,
                valor_vei = @valor
                WHERE id_vei = @id";

            using var comando = con.CreateCommand();

            comando.CommandText = sql;

            AdicionarParametros(comando, veiculo);

            comando.Parameters.AddWithValue("@id", veiculo.Id);

            comando.ExecuteNonQuery();
        }


        public void Excluir(int id)
        {
            using var con = _conexao.GetConnection();

            string sql = "DELETE FROM veiculos WHERE id_vei = @id";

            using var comando = con.CreateCommand();

            comando.CommandText = sql;
            comando.Parameters.AddWithValue("@id", id);

            comando.ExecuteNonQuery();
        }
        private static void AdicionarParametros(
            MySql.Data.MySqlClient.MySqlCommand comando,
            Veiculo veiculo)
        {
            comando.Parameters.AddWithValue("@placa", veiculo.Placa.Trim().ToUpper());
            comando.Parameters.AddWithValue("@marca", veiculo.Marca.Trim());
            comando.Parameters.AddWithValue("@modelo", veiculo.Modelo.Trim());
            comando.Parameters.AddWithValue("@ano", veiculo.Ano!.Value);
            comando.Parameters.AddWithValue("@cor", veiculo.Cor.Trim());
            comando.Parameters.AddWithValue("@combustivel", veiculo.Combustivel.Trim());
            comando.Parameters.AddWithValue("@quilometragem", veiculo.Quilometragem!.Value);
            comando.Parameters.AddWithValue("@valor", veiculo.Valor!.Value);
        }
    }
}