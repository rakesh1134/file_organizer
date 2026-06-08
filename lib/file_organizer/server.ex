defmodule FileOrganizer.Server do
  use GenServer

  # External API
  def start_link(input_dir) do
    GenServer.start_link(__MODULE__,input_dir, name: __MODULE__)
  end

  def organize_files() do
    GenServer.call __MODULE__, :organize
  end

  # Implementation
  def init(input_dir) do
    {:ok, input_dir}
  end

  def handle_call(:organize,_, state) do
      {:reply,organize_files_internal(state),state}
  end

  defp organize_files_internal(d) do
    pwd = File.cwd!()
    File.cd(d)
    {:ok, files_list} =  File.ls d
    files_list = Enum.filter(files_list, fn x -> File.dir?(x) == false end)

    files_list = Enum.map(files_list, fn x -> "#{d}\\#{x}" end)

    Enum.each(files_list, fn f ->
          file_name = Path.basename(f)
          extn = Path.extname(f)
          extn = String.trim(extn,".")
          File.mkdir(extn)
          File.rename(f,"#{d}\\#{extn}\\#{file_name}")
         end)
    File.cd(pwd)
  end
end
