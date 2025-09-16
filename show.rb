class BankAccount
  def initialize(owner)
    @owner = owner
    @balance = 0
    @transactions = []
  end

  def start
    loop do
      puts "\n===== Welcome, #{@owner}! ====="
      puts "1. Show Balance"
      puts "2. Deposit"
      puts "3. Withdraw"
      puts "4. View Passbook"
      puts "5. Exit"
      print "Enter your choice: "
      choice = gets.chomp

      case choice
      when "1"
        show_balance
      when "2"
        print "Enter deposit amount: "
        amount = gets.chomp
        if valid_number?(amount)
          deposit(amount.to_i)
        else
          puts "Invalid input. Please enter a positive number."
        end
      when "3"
        print "Enter withdrawal amount: "
        amount = gets.chomp
        if valid_number?(amount)
          withdraw(amount.to_i)
        else
          puts "Invalid input. Please enter a positive number."
        end
      when "4"
        view_passbook
        when "5"
        puts "Exiting program. Thank you!"
        break
      else
        puts "Invalid selection, please try again."
      end
    end
  end
  
  private

  def show_balance
    puts "Current balance: #{@balance}"
  end

  def deposit(amount)
    @balance += amount
    @transactions << "Deposited: #{amount} | Balance: #{@balance}"
    puts "You deposited #{amount}. Current balance: #{@balance}"
  end

   def withdraw(amount)
    if amount <= @balance
      @balance -= amount
      @transactions << "Withdrew: #{amount} | Balance: #{@balance}"
      puts "You withdrew #{amount}. Current balance: #{@balance}"
    else
      puts "Insufficient balance!"
    end
  end

  def view_passbook
    puts "\n===== Passbook ====="
    if @transactions.empty?
      puts "No transactions yet."
    else
      @transactions.each { |t| puts t }
    end
    puts "Current balance: #{@balance}"
  end

  def valid_number?(str)
    str.match?(/\A\d+\z/) && str.to_i > 0
  end
end

# Run program
print "Enter your name: "
name = gets.chomp
account = BankAccount.new(name)
account.start