import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'Product.dart';
import 'package:flutter_tutorial/page/launch_page.dart';
import 'package:flutter_tutorial/page/chat_page.dart';
import 'package:flutter_tutorial/page/account_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // runApp(const MyApp());
  // debugPaintSizeEnabled = true;
  runApp(TutorialApp());
}

class TapBarApp extends StatelessWidget {
  final List<Tab> tabList = <Tab>[
    Tab(text: "Home"),
    Tab(text: "Chat"),
    Tab(text: "Info"),
  ];

  final pages = [HomePage(), ChatPage(), AccountPage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      home: DefaultTabController(
        length: tabList.length,
        child: Scaffold(
          appBar: AppBar(
            title: Text("TapBarApp"),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            centerTitle: true,
            bottom: TabBar(tabs: tabList),
          ),
          body: TabBarView(
            children: <Widget>[
              LaunchPage(), ChatPage(), AccountPage()
            ]
          ),
        ),
      ),
    );
  }

}

class BottomNavApp extends StatelessWidget {
  const BottomNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      home: Scaffold(
        body: TestBottomNav(),
      ),
    );
  }
}

class TestBottomNav extends StatefulWidget {
  const TestBottomNav({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TestBottomNav();
  }
}

class TutorialApp extends StatelessWidget {
  const TutorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Tutorial App Title"),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          centerTitle: true,
        ),
        body: HomePage(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionButton(
          foregroundColor: Colors.white,
          backgroundColor: Colors.black26,
          onPressed: () {
            print("float pressed");
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return TestSharedPref();
  }
}

class TestSharedPref extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TestSharedPref();
  }
}

class _TestSharedPref extends State<TestSharedPref> {
  final String prefCounter = "prefCounter";
  int _counter = 0;

  _loadCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = (prefs.getInt(prefCounter) ?? 0);
    });
  }

  _incrementCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = (prefs.getInt(prefCounter) ?? 0) + 1;
      prefs.setInt(prefCounter, _counter);
    });
  }

  _clearCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      prefs.clear();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            "You have pushed the button $_counter times",
          ),
          MaterialButton(onPressed: _incrementCounter, child: Text("Add")),
          MaterialButton(onPressed: _clearCounter, child: Text("Clear"),),
        ],
      ),
    );
  }
}

class TestTableView extends StatelessWidget {
  const TestTableView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Table(
        columnWidths: <int, TableColumnWidth>{
          0: FixedColumnWidth(100.0),
          1: FixedColumnWidth(50.0),
          2: FixedColumnWidth(180.0),
        },
        border: TableBorder.all(color: Colors.black, width: 2.0, style: BorderStyle.solid),
        children: <TableRow>[
          TableRow(
            children: <Widget>[
              Text("課程名稱"),
              Text("講師"),
              Text("上課時間"),
            ],
          ),
          TableRow(
            children: <Widget>[
              Text("測試資料一"),
              Text("ABC"),
              Text("每週 一、三 21:00~22:00"),
            ],
          ),
        ],
      ),
    );
  }

}

class TestGridView extends StatelessWidget {
  const TestGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      children: List.generate(50,
        (index) {
          return Center(
            child: Text("Item $index"),
          );
        }
      ),
    );
  }

}

class TestRecyclerView extends StatelessWidget {
  final List<Product> listItems = new List<Product>.generate(500, (i) {
    return Product(
      name: "Product $i",
      desc: "Price：$i",
    );
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: ListView.builder(
          itemCount: listItems.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Icon(Icons.event_seat),
              title: Text('${listItems[index].name}'),
              subtitle: Text('${listItems[index].desc}'),
            );
          },
        ));
  }
}

class TestCustomListView extends StatelessWidget {
  const TestCustomListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView(
        children: <Widget>[
          Row(
            children: <Widget>[Text("R1"), Text("R1"), Text("R1")],
          ),
          Column(
            children: <Widget>[Text("C1"), Text("C1"), Text("C1")],
          ),
          Row(
            children: <Widget>[Text("R2"), Text("R2"), Text("R2")],
          )
        ],
      ),
    );
  }

}

class TestListView extends StatelessWidget {
  List<Widget> list = <Widget>[
    ListTile(
      title: Text(
        "測試標題一",
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.0),
      ),
      subtitle: Text("測試內容一"),
      leading: Icon(
        Icons.event_seat,
        color: Colors.blue,
      ),
    ),
    ListTile(
      title: Text(
        "測試標題二",
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.0),
      ),
      subtitle: Text("測試內容二"),
      leading: Icon(
        Icons.event_seat,
        color: Colors.blue,
      ),
    ),
    ListTile(
      title: Text(
        "測試標題三",
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.0),
      ),
      subtitle: Text("測試內容三"),
      leading: Icon(
        Icons.event_seat,
        color: Colors.blue,
      ),
    ),
  ];

  TestListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      //列表元件
      child: ListView(
        children: list,
      ),
    );
  }
}

class TestStack extends StatelessWidget {
  const TestStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: <Widget>[
          Container(
            color: Colors.amber,
            child: Text("111", style: TextStyle(fontSize: 75)),
          ),
          Positioned(
            left: 30,
            child: Container(
              color: Colors.blue,
              child: Text("222", style: TextStyle(fontSize: 50)),
            )
          ),
        ],
      ),
    );
  }
  
}

class _TestBottomNav extends State<TestBottomNav> {
  int _currentIndex = 0; //預設值
  final pages = [LaunchPage(), ChatPage(), AccountPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Test Bottom Nav"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: "Info"),
        ],
        currentIndex: _currentIndex, //目前選擇頁索引值
        fixedColor: Theme.of(context).colorScheme.inversePrimary, //選擇頁顏色
        onTap: _onItemClick, //BottomNavigationBar 按下處理事件
      ),
    );
  }

  void _onItemClick(int index) {
    setState(() {
      _currentIndex = index;
    });
  }
}

class TestSnackBar extends StatelessWidget {
  const TestSnackBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MaterialButton(
        child: Text("Snackbar"),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text("顯示訊息"),
                duration: const Duration(seconds: 10),
                action: SnackBarAction(
                  label: "Disable",
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  }
                ),
              )
          );
        },
      ),
    );
  }
}

class TestPassItemPage extends StatelessWidget {
  TestPassItemPage({super.key});
  final Product product = Product(name: "產品 A", desc: "產品A desc", price: 100, stock: 7);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MaterialButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProductPage(product: product)));
        },
        child: Text("Send product info"),
      ),
    );
  }
}

class ProductPage extends StatelessWidget {
  final Product product;
  const ProductPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page B"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
        child: Text("Product Info -\n name = ${product.name}\n desc = ${product.desc}\n price = ${product.price}\n stock = ${product.stock}"),
      ),
    );
  }
}

class TestJumpPage extends StatefulWidget {
  const TestJumpPage({super.key});

  @override
  _TestJumpPage createState() => _TestJumpPage();
}

class _TestJumpPage extends State<TestJumpPage> {
  var result = "null";

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text("Returned value = $result"),
          MaterialButton(
            onPressed: () {
              goToBPage(context);
            },
            child: Text("To page B"),
          ),
        ],
      ),
    );
  }

  void goToBPage(BuildContext context) async {
    var resultValue = await Navigator.push(
      context,
        MaterialPageRoute(builder: (context) => BPage(intValue: 7, strValue: "pass value to B")),
    );

    setState(() {
      result = resultValue;
    });
  }
}

class BPage extends StatelessWidget {
  int intValue = 0;
  String strValue = "";

  BPage({super.key, required this.intValue, required this.strValue});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page B"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text("intValue = $intValue"),
                Text("strValue = $strValue"),
                MaterialButton(
                  onPressed: () {
                    Navigator.pop(context, "return data to A");
                  },
                  child: Text("Return Home"),
                ),
              ],
            )
        ),
      );
  }
}

class TestTextField extends StatelessWidget {
  TestTextField({super.key});
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TextField(
          controller: textEditingController,
          decoration: InputDecoration(hintText: "hint text"),
        ),
        ElevatedButton(onPressed: eleBtnOnClick, child: Text("print input"))
      ],
    );
  }

  void eleBtnOnClick() {
    print(textEditingController.text);
  }
}

class TestImage extends StatelessWidget {
  const TestImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset("assets/images/logo.png", fit: BoxFit.cover,),
      // child: Center(child: Image.network("https://i.imgur.com/ZX0PtRb.png")),
    );
  }

}

class TestButton extends StatelessWidget {
  const TestButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: MaterialButton(
          color: Theme.of(context).colorScheme.inversePrimary,
          textColor: Colors.white,
          elevation: 10,
          onPressed: btnClickEvent,
          child: Text("Click"),
        )
    );
  }
}

void btnClickEvent() {
  print("button clicked");
}

class TestRow extends StatelessWidget {
  const TestRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          color: Colors.amber,
          child: Text("1", style: TextStyle(fontSize: 100)),
        ),
        Container(
          color: Colors.red,
          child: Text("2", style: TextStyle(fontSize: 100)),
        ),
        Container(
          color: Colors.green,
          child: Text("3", style: TextStyle(fontSize: 100)),
        )
      ],
    );
  }
}

class TestColumn extends StatelessWidget {
  const TestColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[Text("1"), Text("2"), Text("3")],
    );
  }
}

class TestContainer extends StatelessWidget {
  const TestContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
          color: Color(0xFFF1F1F1),
          alignment:Alignment.center,
          child: Text("Hello World", style: TextStyle(fontSize: 20, color: Colors.lightBlue, decoration: TextDecoration.underline, fontWeight: FontWeight.bold),),
          // constraints: BoxConstraints(maxWidth: 300, maxHeight: 300, minWidth: 50, minHeight: 50),
          margin: EdgeInsets.all(50), //EdgeInsets.only(left: 50,top:10,right: 100,bottom: 10),
          padding: EdgeInsets.only(left: 50,top:100,right: 100,bottom: 10),
        )
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demo",
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: "Flutter Demo Home Page"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text("You have pushed the button this many times:"),
            Text(
              "$_counter",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: "Increment",
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
