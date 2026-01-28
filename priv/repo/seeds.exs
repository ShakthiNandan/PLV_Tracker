alias HourlyTracker.Accounts
alias HourlyTracker.Repo

# Create users
users = [
  %{
    name: "Shakthi",
    email: "shakthinandanp@gmail.com",
    username: "shakthin",
    password: "shakthin",
    role: "user"
  },
  %{
    name: "Nandan",
    email: "nandan@gmail.com",
    username: "nandans",
    password: "nandans",
    role: "user"
  },
  %{
    name: "Admin",
    email: "admin@chronolog.com",
    username: "admin",
    password: "ADMIN$",
    role: "admin"
  }
]

for user_attrs <- users do
  case Accounts.register_user(user_attrs) do
    {:ok, user} ->
      IO.puts("Created user #{user_attrs.username}")
      {:ok, _} = HourlyTracker.Accounts.User.confirm_changeset(user) |> HourlyTracker.Repo.update()

    {:error, changeset} ->
      IO.inspect(changeset.errors, label: "Failed to create #{user_attrs.username}")
      IO.inspect(changeset.changes, label: "Changes")
  end
end
