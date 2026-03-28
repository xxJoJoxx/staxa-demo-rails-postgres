if Contact.count.zero?
  Contact.create!([
    {
      name: "Alice Johnson",
      email: "alice@example.com",
      phone: "555-0101",
      notes: "Met at the Rails conference"
    },
    {
      name: "Bob Smith",
      email: "bob@example.com",
      phone: "555-0102",
      notes: "Project collaborator"
    },
    {
      name: "Carol Williams",
      email: "carol@example.com",
      phone: "555-0103",
      notes: "Design team lead"
    }
  ])

  puts "Seeded 3 sample contacts."
end
