import 'package:flutter/material.dart';
class MoneyManagement extends StatefulWidget {
  const MoneyManagement({super.key});

  @override
  State<MoneyManagement> createState() => _MoneyManagementState();
}

class _MoneyManagementState extends State<MoneyManagement> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  ///List for expense
  List<Map<String,dynamic>> _expense =[];
  ///List for earning
  List<Map<String,dynamic>> _earning =[];


  double get totalExpense => _expense.fold(0, (sum, item)=> sum+item['amount']);
  double get totalEarning => _earning.fold(0, (sum, item)=> sum+item['amount']);
  double get totalbalance => totalEarning-totalExpense;



  void _addEntry(String title, double amount, DateTime date, bool isEarning){
    setState(() {
      if(isEarning){
        _earning.add({'title': title,
          'amount' : amount,
          'date': date,
        });
      }else{
        _expense.add({'title': title,
          'amount' : amount,
          'date': date,
      });
      }
    });
  }
  @override
  void initState(){
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }


  /// This function for floating Action Button
  void _showFloatingActionButton(BuildContext context){
    showModalBottomSheet(context: context, builder: (context){
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green
              ),
                onPressed: (){
                Navigator.pop(context);
                  _showForm(isEarning: true);
                }, child: Text("Add Earning")),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red
                ),
                onPressed: (){
                  Navigator.pop(context);
                  _showForm(isEarning: false);
                }, child: Text("Add Expense")),
          ],

        ),
      );
    });

  }

  void _showForm({required bool isEarning}){
    TextEditingController _titleController = TextEditingController();
    TextEditingController _amountController = TextEditingController();
    DateTime entryDate = DateTime.now();


    showModalBottomSheet(context: context, builder: (context){
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          Text(
            isEarning ? 'Add Earning': 'Add Expense',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: "Title",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Amount",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
           SizedBox(
             width: double.infinity,
             child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isEarning ? Colors.green : Colors.red
              ),
                onPressed: (){
                if(_titleController.text.isNotEmpty && _amountController.text.isNotEmpty){
                  _addEntry(_titleController.text, double.parse(_amountController.text), entryDate, isEarning);
                  Navigator.pop(context);

                }
                }, child: Text( isEarning ? 'Add Earning' : 'Add Expense',
              style: TextStyle(
                fontSize: 20,
              ),
                     )),
           )
        ],
      ),
    );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Money Management App",style: TextStyle(fontWeight: FontWeight.bold),)),
        
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: "Erning",icon:Icon(Icons.arrow_upward)),
            Tab(text: "Expense",icon:Icon(Icons.arrow_downward)),
          ],
        ),
      ),

      body:Column(
        children: [
          Row(
            children: [
              _buildSummeryCard(title: 'Earning',amount: totalEarning,color: Colors.green),
              _buildSummeryCard(title: 'Expense',amount: totalExpense,color: Colors.red),
              _buildSummeryCard(title: 'Balance',amount: totalbalance,color: Colors.blue),
            ],
          ),
          SizedBox(height: 20),

          Expanded(
            child: TabBarView(
              controller: _tabController,
                children: [
              _buildList(_earning, Colors.green, true),
              _buildList(_expense, Colors.red, false),
            ]),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () => _showFloatingActionButton(context),
        child: Icon(Icons.add),
      ),
    );
  }
}

///Create an widget
Widget _buildSummeryCard({required String title,required double amount,required Color color }){
  return Expanded(
    child: Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(title,style: TextStyle(fontSize: 16,color: Colors.black),),
            Text(amount.toString(),style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    ),
  );
}

Widget _buildList(List<Map<String,dynamic>> items, Color color, bool isEarning){
  return ListView.builder(
    itemCount: items.length,
      itemBuilder: (context, index){
      return Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.3),
            child: Icon(isEarning ? Icons.arrow_upward : Icons.arrow_downward,color: color,),
          ),
          title: Text(items[index]['title']),
          subtitle: Text(items[index]['date'].toString()),
          trailing: Text(
            '৳ ${items[index]['amount']}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold
            ),
          ),
        ),
        );
      });
}
