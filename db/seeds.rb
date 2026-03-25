Booking.destroy_all
Room.destroy_all
Hotel.destroy_all

hotel1 = Hotel.create!(name: "Le Grand Paris", address: "10 Rue de Rivoli, 75001 Paris")
hotel2 = Hotel.create!(name: "Hotel Marseille Vieux-Port", address: "45 Quai du Port, 13002 Marseille")
hotel3 = Hotel.create!(name: "Nice Promenade Hotel", address: "12 Promenade des Anglais, 06000 Nice")

hotel1.rooms.create!(capacity: 2, price_per_night: 120)
hotel1.rooms.create!(capacity: 1, price_per_night: 80)
hotel1.rooms.create!(capacity: 4, price_per_night: 200)

hotel2.rooms.create!(capacity: 2, price_per_night: 95)
hotel2.rooms.create!(capacity: 3, price_per_night: 150)
hotel2.rooms.create!(capacity: 1, price_per_night: 65)

hotel3.rooms.create!(capacity: 2, price_per_night: 110)
hotel3.rooms.create!(capacity: 4, price_per_night: 250)
hotel3.rooms.create!(capacity: 1, price_per_night: 70)

puts "Created #{Hotel.count} hotels and #{Room.count} rooms"
