
class BankAccount {
  int accountId;
  String accountOwner;
  double _balance = 0; 


  BankAccount({required this.accountId, required this.accountOwner});


  double get balance {
    return _balance;
  }


  void credit(double amount) {
    _balance = _balance + amount;
  }


  void withdraw(double amount) {
    if (_balance - amount < 0) {
      throw Exception('Not enough money in your account!');
    }
    _balance = _balance - amount;
  }

  @override
  String toString() {
    return 'Account ID: $accountId, Owner: $accountOwner, Balance: $_balance';
  }
}


class Bank {
  String name;
  List<BankAccount> _accounts = [];


  Bank({required this.name});


  BankAccount createAccount(int accountId, String accountOwner) {

    for (var acc in _accounts) {
      if (acc.accountId == accountId) {
        throw Exception('Account with ID $accountId already exists!');
      }
    }


    var newAccount = BankAccount(
      accountId: accountId,
      accountOwner: accountOwner,
    );
    _accounts.add(newAccount);

    return newAccount;
  }

  @override
  String toString() {
    return 'Bank: $name, Total Accounts: ${_accounts.length}';
  }
}


void main() {
  Bank myBank = Bank(name: "CADT Bank");


  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance);
  ronanAccount.credit(100);
  print(ronanAccount.balance); 
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); 

  try {
    ronanAccount.withdraw(75); 
  } catch (e) {
    print(e);
  }

  try {
    myBank.createAccount(100, 'Hongly'); 
  } catch (e) {
    print(e);
  }
}

/*
--------------------------------
UML Diagram (Simple View)
--------------------------------
BankAccount
------------
- accountId: int
- accountOwner: String
- _balance: double
------------
+ balance: double
+ credit(amount: double)
+ withdraw(amount: double)

Bank
------------
- name: String
- _accounts: List<BankAccount>
------------
+ createAccount(accountId: int, accountOwner: String)

Relationship:
One Bank has many BankAccount
--------------------------------
*/
