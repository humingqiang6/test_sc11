#!/usr/bin/env elixir

# Demonstração de concorrência com processos em Elixir

# Função para simular trabalho em um processo
defmodule Worker do
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("#{name}: Trabalho #{i}")
      :timer.sleep(500)  # Espera 500ms para simular trabalho
    end)
    IO.puts("#{name}: Finalizado!")
  end
end

# Função para demonstrar spawn (criação de processo)
defmodule ProcessDemo do
  def basic_spawn do
    IO.puts("=== Demonstração básica de spawn ===")
    
    # Criando um processo
    pid = spawn(fn -> 
      :timer.sleep(1000)
      IO.puts("Processo filho finalizado!")
    end)
    
    IO.puts("PID do processo filho: #{inspect(pid)}")
    IO.puts("Processo pai continuando...")
    :timer.sleep(1500)
    IO.puts("Processo pai finalizado!")
  end
  
  def message_passing do
    IO.puts("\n=== Demonstração de passagem de mensagens ===")
    
    # Criando um processo que recebe mensagens
    receiver = spawn(fn ->
      loop(0)
    end)
    
    # Enviando mensagens para o processo
    send(receiver, {:msg, "Mensagem 1", self()})
    send(receiver, {:msg, "Mensagem 2", self()})
    send(receiver, {:msg, "Mensagem 3", self()})
    
    # Enviando mensagem para finalizar
    send(receiver, :stop)
    
    IO.puts("Mensagens enviadas!")
  end
  
  defp loop(count) do
    receive do
      {:msg, content, sender} ->
        IO.puts("Recebido: #{content} (mensagem #{count + 1})")
        send(sender, {:reply, "Resposta para mensagem #{count + 1}"})
        loop(count + 1)
      :stop ->
        IO.puts("Receptor finalizado, total de mensagens: #{count}")
    end
  end
  
  def concurrent_workers do
    IO.puts("\n=== Demonstração de workers concorrentes ===")
    
    # Iniciando múltiplos processos concorrentes
    processes = [
      spawn(Worker, :work, ["Worker-1", 3]),
      spawn(Worker, :work, ["Worker-2", 2]),
      spawn(Worker, :work, ["Worker-3", 4])
    ]
    
    # Esperando todos os processos finalizarem
    wait_for_processes(processes, 5000)
  end
  
  defp wait_for_processes([], _timeout), do: :ok
  defp wait_for_processes([_head|tail], timeout) do
    receive do
      :done -> wait_for_processes(tail, timeout)
    after
      timeout -> IO.puts("Timeout esperando por processo")
    end
  end
  
  def task_demo do
    IO.puts("\n=== Demonstração com Task (abstração de processo) ===")
    
    # Criando tasks (processos Elixir mais convenientes)
    task1 = Task.async(fn -> 
      :timer.sleep(1000)
      "Resultado da Task 1"
    end)
    
    task2 = Task.async(fn -> 
      :timer.sleep(1500)
      "Resultado da Task 2"
    end)
    
    # Coletando resultados
    result1 = Task.await(task1)
    result2 = Task.await(task2)
    
    IO.puts("Resultado 1: #{result1}")
    IO.puts("Resultado 2: #{result2}")
  end
  
  def link_demo do
    IO.puts("\n=== Demonstração de processos linkados ===")
    
    # Criando processo linkado
    parent = self()
    
    linked_process = spawn_link(fn ->
      :timer.sleep(500)
      # Este processo irá falhar, o que afetará o processo pai se estiverem linkados
      raise "Erro no processo linkado!"
    end)
    
    IO.puts("PID do processo linkado: #{inspect(linked_process)}")
    
    # Recebendo mensagem de saída do processo linkado
    receive do
      msg -> IO.inspect(msg, label: "Mensagem recebida")
    after
      2000 -> IO.puts("Nenhuma mensagem recebida")
    end
  end
end

# Executando demonstrações
IO.puts("Iniciando demonstração de concorrência em Elixir!\n")

ProcessDemo.basic_spawn()
ProcessDemo.message_passing()
ProcessDemo.concurrent_workers()
ProcessDemo.task_demo()

# A demonstração de link será comentada para evitar que o script termine com erro
# ProcessDemo.link_demo()

IO.puts("\nDemonstração concluída!")