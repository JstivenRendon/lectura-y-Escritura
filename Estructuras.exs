defmodule Estructuras do
  def main do
    crear_lista_clientes()
    |> Cliente.escribir_csv("clientes.csv")

    mostrar_csv()
  end

  def crear_lista_clientes() do
    [
      Cliente.crear("Ana", 16, 1.70),
      Cliente.crear("Juan", 9, 1.72),
      Cliente.crear("Diana", 48, 1.71),
      Cliente.crear("Julian", 51, 1.73),
      Cliente.crear("Isbella", 6, 1.00),
      Cliente.crear("Sara", 8, 1.30)
    ]
  end

  def mostrar_csv do
    {:ok, contenido} = File.read("clientes.csv")
    IO.puts("\n CSV generado:")
    IO.puts(contenido)
  end
end
Estructuras.main()
