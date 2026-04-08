import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget{
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
   return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses>{
  final List<Expense> _registerExpenses=[
    Expense(title: 'Flutter', amount: 19.99, date: DateTime.now(), category: Category.work),
    Expense(title: 'Cinema', amount: 30.0, date: DateTime.now(), category: Category.leisure),
  ];

  void _openAddExpenseOverlay(){
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context, builder: (ctx){
      return NewExpense(onAddExpense: _addExpense,);
    });
  }
  void _addExpense( Expense expense){
    setState(() {
       _registerExpenses.add(expense);
    });
  }
  void _removeExpense(Expense expense){
    final expenseIndex=_registerExpenses.indexOf(expense);
    setState(() {
      _registerExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      duration: const Duration(seconds: 3),
      content: const Text('Expense Deleted!'),
      action: SnackBarAction(label: 'Undo', onPressed: (){
        setState(() {
          _registerExpenses.insert(expenseIndex, expense);
        });
      }),
      )
      );
  }

  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.of(context).size.width;
    Widget maincontent= const Center(child: Text('No Expenses Found . start Adding some !'),);
    if(_registerExpenses.isNotEmpty){
      maincontent=ExpensesList(
              expenses: _registerExpenses, onRemoveExpense: _removeExpense,);

    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Expense Tracker'),
        actions: [
          IconButton(onPressed: _openAddExpenseOverlay,
          icon: const Icon(Icons.add))
        ],
      ),
      body: 
        width <600 ?  Column(
        children:  [
          Chart(expenses: _registerExpenses),
          Expanded(
            child: maincontent,
              ),
        ],)
        :Row(
        children:  [
          Expanded(child: Chart(expenses: _registerExpenses)),
          Expanded(
            child: maincontent,
              ),
        ],)
        ,);
  }

}