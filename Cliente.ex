defmodule Cliente do

  def iniciar do
    crear_archivo()
    ingresar_datos()
    mostrar_csv()
  end

  def crear_archivo do
    if !File.exists?("clientes.csv") do
      File.write("clientes.csv", "nombre,edad,altura\n")
    end
  end

  def ingresar_datos do
    IO.puts("\n--- Nuevo cliente ---")

    nombre = IO.gets("Nombre: ") |> String.trim()
    edad = IO.gets("Edad: ") |> String.trim()
    altura = IO.gets("Altura: ") |> String.trim()

    linea = "#{nombre},#{edad},#{altura}\n"
    File.write("clientes.csv", linea, [:append])

    continuar = IO.gets("¿Otro cliente? (s/n): ") |> String.trim()

    if continuar == "s" do
      ingresar_datos()
    else
      IO.puts("\nDatos guardados.")
    end
  end

  def mostrar_csv do
    {:ok, contenido} = File.read("clientes.csv")
    IO.puts("\n Contenido del archivo:")
    IO.puts(contenido)
  end

end

# 👇 ESTO HACE QUE SE EJECUTE SOLO
Cliente.iniciar()
