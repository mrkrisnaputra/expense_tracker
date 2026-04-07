
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_tracker/models/expense.dart';

final formater= DateFormat.yMd();

class NewExpense extends StatefulWidget{
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;
  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }

}
class _NewExpenseState extends State<NewExpense>{

  final _titleController=TextEditingController();
  final _amountController=TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCatory=Category.leisure;

  
  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    super.dispose();

  }
  void _presentDatePicker() async{
    final now=DateTime.now();
    final firstDate=DateTime(now.year,-1,now.month,now.day);
    
    final pickupDate= await showDatePicker(context: context,
    initialDate: now,
    firstDate: firstDate,
    lastDate: now);

    setState(() {
      _selectedDate=pickupDate;
    });
  }
  void _sumbitExpenseData(){
    final enteredAmount=double.tryParse(_amountController.text);
    final amountIsInvalid=enteredAmount ==null  || enteredAmount<=0;

    if(_titleController.text.trim().isEmpty ||
     amountIsInvalid || 
     _selectedDate ==null){
      showDialog(context: context, builder: (ctx)=> AlertDialog(
        title: Text('Invalid Input'),
        content: const Text('Please Make Sure Invalid title, amount, date dan category was entered'),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(ctx);
          }, child: const Text('Okay'))
        ],
      ));
      return;
    }
    widget.onAddExpense(Expense(title: _titleController.text, amount: enteredAmount, date: _selectedDate!, category: _selectedCatory));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
      return Padding(padding: EdgeInsets.fromLTRB(16, 48, 16, 16),
      child: Column(
        children:  [
          TextField(
            controller: _titleController,
            maxLength: 50,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              label: Text('Title')
            ),
          ),
          Row(
            children: [
                Expanded(
                  child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  
                  decoration: InputDecoration(
                    prefix: Text('\$ '),
                    label: Text('Amount')
                  ),
                                ),
                ),
              const SizedBox(width: 16,),

              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text( _selectedDate ==null ? 'No Selected Date' : formater.format(_selectedDate!)),
                    IconButton(onPressed: _presentDatePicker, icon: Icon(Icons.calendar_month))
                  ],
                ),
              )
            ],
          ),

          const SizedBox(height: 16,),  
          Row(children: [
            DropdownButton(
              value: _selectedCatory,
              items: Category.values.map(
                (cat) => DropdownMenuItem(
                  value: cat,
                   child: Text(cat.name.toUpperCase()),
                  ),
                  ).toList(), onChanged: (value){
                    setState(() {
                      if(value==null){
                        return ;
                      }
                      _selectedCatory=value;
                    });
                  }
            ),
            const Spacer(),
            TextButton(onPressed: (){
             Navigator.pop(context);
            }, child: Text('Cancel')),
            ElevatedButton(onPressed: _sumbitExpenseData, child: Text('Save Expense'))
          ],)
        ],
      ),
      );
  }

}