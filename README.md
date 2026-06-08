# FileOrganizer

This project is a file organizer built in Elixir using the GenServer OTP behavior.

Given a directory containing files of various types, the application automatically organizes them by file extension. For each unique extension, it creates a corresponding subdirectory within the input directory and moves all matching files into that folder.

For example, files with the .txt extension are moved into a txt/ directory, while .jpg files are moved into a jpg/ directory, resulting in a cleaner and more structured file system organization.


