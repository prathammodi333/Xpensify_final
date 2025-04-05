# db/seeds.rb

# Create users
user1 = User.create(name: "Alice", email: "alice@example.com", password: "Password@123")
user2 = User.create(name: "Bob", email: "bob@example.com", password: "Password@123")
user3 = User.create(name: "Charlie", email: "charlie@example.com", password: "Password@123")

# Create groups
group1 = Group.create(name: "Group A", created_by: user1.id, invite_token: "tokenA123")
group2 = Group.create(name: "Group B", created_by: user2.id, invite_token: "tokenB123")

# Add users to groups through group_memberships
GroupMembership.create(user_id: user1.id, group_id: group1.id)
GroupMembership.create(user_id: user2.id, group_id: group1.id)
GroupMembership.create(user_id: user3.id, group_id: group1.id)
GroupMembership.create(user_id: user1.id, group_id: group2.id)

# Create friendships between users
Friendship.create(user_id: user1.id, friend_id: user2.id)
Friendship.create(user_id: user2.id, friend_id: user3.id)

# Create expenses
expense1 = Expense.create(paid_by_id: user1.id, group_id: group1.id, amount: 50.00, description: "Dinner")
expense2 = Expense.create(paid_by_id: user2.id, group_id: group1.id, amount: 30.00, description: "Movie tickets")

# Share expenses with users (expense_shares)
ExpenseShare.create(expense_id: expense1.id, user_id: user1.id, amount_owed: 10.00)
ExpenseShare.create(expense_id: expense1.id, user_id: user2.id, amount_owed: 20.00)
ExpenseShare.create(expense_id: expense1.id, user_id: user3.id, amount_owed: 20.00)

ExpenseShare.create(expense_id: expense2.id, user_id: user1.id, amount_owed: 15.00)
ExpenseShare.create(expense_id: expense2.id, user_id: user2.id, amount_owed: 10.00)
ExpenseShare.create(expense_id: expense2.id, user_id: user3.id, amount_owed: 5.00)

# Create settlements
Settlement.create(payer_id: user1.id, payee_id: user2.id, group_id: group1.id, amount: 30.00)
Settlement.create(payer_id: user2.id, payee_id: user3.id, group_id: group1.id, amount: 10.00)

puts "Seed data created!"
