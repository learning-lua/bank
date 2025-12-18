math.randomseed(os.time())

local balance = 100
local running = true

print("Welcome to LuaBank")

while running do
    print("\nYour current balance: "..balance)
    print("1. Deposit your money.")
    print("2. Withdraw money")
    print("3. Exit")
    io.write("Choose an option: ")

    local choice = io.read()

    if choice == "1" then
        io.write("Enter deposit amount: ")
        local amount = tonumber(io.read())
        if amount and amount > 0 then
            print("Sucesfully deposited: ".. amount .."$")
        else
            print("Select a smaller amount")
        end

    elseif choice == "2" then
        io.write("Enter withdrawal amount: ")
        local amount = tonumber(io.read())
        if amount and amount > 0 then
            if amount <= balance then
                balance = balance - amount
                print("Withdrew: ".. amount .."$")
            else
                print("Too much entered. Your balance: ".. balance .."$")
            end
        else
            print("Invalid amount!")
        end

    elseif chocie == "3" then
        print("Thank you for chosing LuaBank, bye.")
        running = false

    else
        print("Invalid choice, try again!")
    end
    
    local start = os.clock()
    while os.clock() - start < 0.5 do end
end