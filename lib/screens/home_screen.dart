import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../expense_model.dart';
import '../firebase_remoteDB.dart';
import 'add_EditScreen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  void initState() {
    super.initState();
  }


  void addOrEditExpense({ExpenseModel? expense, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditScreen(expense: expense)),
    );

    if (result != null) {

        if (index == null) {
          FirebaseRemoteDb.addItem(result);

        } else {

          FirebaseRemoteDb.updateItem(result);

        }

    }
  }

  void _deleteExpense(ExpenseModel expense) {

      FirebaseRemoteDb.deleteItem(expense.id!);

  }

  void _clearAll() {

      FirebaseRemoteDb.clearAll();


  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
          },
          icon: Icon(Icons.logout),
        ),
        title: Text("Expense Tracker"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever),
            onPressed: _clearAll,
            tooltip: "Clear All",
          ),
        ],
      ),
      body: StreamBuilder(
        stream: FirebaseRemoteDb.getItems(),
        builder: (context,snapshot) {
          return ListView.builder(
            itemCount: snapshot.data?.length??0,
            itemBuilder: (context, index) {
              final expense = snapshot.data![index];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Text("\$${expense.amount}",overflow:TextOverflow.ellipsis ,),
                    ),
                  ),
                  title: Text(expense.category),
                  subtitle: Text(
                    "${expense.note} - ${expense.date.toString().split(' ')[0]}",
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () =>
                            addOrEditExpense(expense: expense, index: index),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteExpense(expense),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => addOrEditExpense(),
      ),
    );
  }
}