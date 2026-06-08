# FileOrganizer

This project is a file organizer built in Elixir using the GenServer OTP behavior.

Given a directory containing files of various types, the application automatically organizes them by file extension. For each unique extension, it creates a corresponding subdirectory within the input directory and moves all matching files into that folder.

For example, files with the .txt extension are moved into a txt/ directory, while .jpg files are moved into a jpg/ directory, resulting in a cleaner and more structured file system organization.

## Running the Application

Follow the steps below to start and run the file organizer:

1. Navigate to the project directory:

```bash
cd file_organizer
```

2. Load and compile the project:

```bash
iex -S mix
```

3. Start the server by providing the path to the directory containing the files to be organized:

```elixir
FileOrganizer.Server.start_link("C:\\test")
```

> Replace `C:\\test` with the path to the directory containing the files you want to organize.

4. Organize the files into their respective directories:

```elixir
FileOrganizer.Server.organize_files()
```

This will move files from the input directory into folders based on their file types.

