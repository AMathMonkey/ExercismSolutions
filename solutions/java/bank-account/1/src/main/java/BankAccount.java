class BankAccount {

    boolean open = false;
    int balance = 0;

    void open() throws BankAccountActionInvalidException {
        if (open) throw new BankAccountActionInvalidException("Account already open");
        open = true;
    }

    void close() throws BankAccountActionInvalidException {
        if (!open) throw new BankAccountActionInvalidException("Account not open");
        open = false;
        balance = 0;
    }

    synchronized int getBalance() throws BankAccountActionInvalidException {
        checkOpen();
        return balance;
    }

    synchronized void deposit(int amount) throws BankAccountActionInvalidException {
        checkOpen();
        checkAmount(amount);
        balance += amount;
    }

    synchronized void withdraw(int amount) throws BankAccountActionInvalidException {
        checkOpen();
        checkAmount(amount);
        if (amount > balance) throw new BankAccountActionInvalidException("Cannot withdraw more money than is currently in the account");
        balance -= amount;
    }

    private void checkOpen() throws BankAccountActionInvalidException {
        if (!open) throw new BankAccountActionInvalidException("Account closed");
    }

    private void checkAmount(int amount) throws BankAccountActionInvalidException {
        if (amount < 0) throw new BankAccountActionInvalidException("Cannot deposit or withdraw negative amount");
    }

}