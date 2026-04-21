defmodule Util do
  def mostrar_mensaje(mensaje) do
    IO.puts(mensaje)
  end

  def ingresar(mensaje, tipo) do
    IO.write(mensaje)
    valor = IO.gets("") |> String.trim()

    case tipo do
      :texto -> valor
      :entero -> String.to_integer(valor)
      :real -> String.to_float(valor)
    end
  end

  def ingresar(mensaje, :boolean) do
    valor = mensaje |> ingresar(:texto) |> String.downcase()
    Enum.member?(["si", "sí", "s"], valor)
  end
end
