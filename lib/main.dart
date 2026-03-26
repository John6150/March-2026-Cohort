import 'dart:ui';

import 'package:first_project/next_page.dart';
import 'package:flutter/material.dart';
import 'package:is_first_run/is_first_run.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool ifr = await IsFirstRun.isFirstRun();
  runApp(MyApp(ifr: ifr));
}

bool? ifr;

class MyApp extends StatelessWidget {
  final bool ifr;
  const MyApp({super.key, required this.ifr});

  @override
  void initState() {
    // super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // routes: {
      //   '/': (context) => const MyHomePage(title: 'Flutter Demo Home Page'),
      // },
      title: 'Flutter Demo',
      navigatorKey: GlobalKey<NavigatorState>(),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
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
      // home: WrapWidget(),
      routes: {
        '/': (context) => ifr
            ? Container(color: Colors.amber, padding: EdgeInsets.all(100))
            : const Home(),
        '/details': (context) => const DetailsPage(),
      },
      // home: StackViewWidget(),
      // home: GridViewWidget(),
      // home: ListViewWidget(),
      // const Home(),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title, style: TextStyle(color: Colors.red)),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double counter = 0;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool isChecked = false;
  var gender = 0;
  TextEditingController options = TextEditingController();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    // counter = 0;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // setState(() {
          //   counter += 1;
          // });
          Navigator.of(context).pushNamed(
            '/details',
            arguments: Product(name: "Shoe", price: 5000),
          );
        },
        child: Icon(Icons.add),
      ),
      backgroundColor: Colors.grey,
      appBar: AppBar(actions: <Widget>[], title: Text('Hello world')),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.green,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'lib/assets/images/trophy_cup.png',
                    width: 30,
                    height: 30,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Sign up to continue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 200, sigmaY: 200),
                  child: Container(
                    padding: EdgeInsets.all(30),
                    width: 500,
                    height: 500,
                    margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
                    decoration: BoxDecoration(
                      border: Border.all(
                        style: BorderStyle.solid,
                        color: Colors.greenAccent,
                        width: 3,
                      ),
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(30),
                        right: Radius.circular(30),
                      ),
                    ),
                    child: Form(
                      key: formKey,
                      child: SingleChildScrollView(
                        physics: ClampingScrollPhysics(),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextFormField(
                              // controller: emailController,
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  formKey.currentState?.validate();
                                } else if (!RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                ).hasMatch(value)) {
                                  formKey.currentState?.validate();
                                }
                              },
                              decoration: InputDecoration(
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: Colors.yellow,
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 255, 0, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 0, 255, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                hintText: 'Enter your email',
                                label: Text('Email'),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 255, 0, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                // border: InputBorder.none,
                              ),
                              validator: (value) {
                                if (value?.isEmpty ?? true) {
                                  return 'Please enter your email';
                                } else if (!RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                ).hasMatch(value ?? '')) {
                                  return 'Please enter a valid email';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 50),
                            TextFormField(
                              controller: nameController,
                              decoration: InputDecoration(
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: Colors.yellow,
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 255, 0, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 0, 255, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                hintText: 'Enter your name',
                                label: Text('Name'),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    width: 3,
                                    color: const Color.fromARGB(255, 255, 0, 0),
                                    style: BorderStyle.solid,
                                    // strokeAlign: 9,
                                  ),
                                ),
                                // border: InputBorder.none,
                              ),
                              validator: (value) {
                                // if (value?.isEmpty ?? true) {
                                //   return 'Please enter your name';
                                // }
                                // return null;
                              },
                            ),
                            Row(
                              children: [
                                Checkbox(
                                  activeColor: Colors.black,
                                  value: isChecked,
                                  onChanged: (val) {
                                    setState(() {
                                      isChecked = val ?? false;
                                    });
                                  },
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'I agree to the terms and conditions',
                                      maxLines: 2,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    isChecked
                                        ? SizedBox.shrink()
                                        : Text(
                                            'You must agree before submitting',
                                            style: TextStyle(
                                              color: Colors.red,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Radio.adaptive(
                                      value: 0,
                                      groupValue: gender,
                                      onChanged: (val) {
                                        setState(() {
                                          gender = val ?? 0;
                                        });
                                      },
                                    ),
                                    Text(
                                      'Male',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Radio.adaptive(
                                      value: 1,
                                      groupValue: gender,
                                      onChanged: (val) {
                                        setState(() {
                                          gender = val ?? 1;
                                        });
                                      },
                                    ),
                                    Text(
                                      'Female',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            DropdownMenu(
                              controller: options,
                              width: double.infinity,
                              menuStyle: MenuStyle(
                                maximumSize: WidgetStatePropertyAll(
                                  Size(
                                    MediaQuery.of(context).size.width * 0.7,
                                    500,
                                  ),
                                ),
                              ),
                              onSelected: (value) {
                                setState(() {
                                  options.text = value ?? '';
                                });
                              },
                              dropdownMenuEntries: [
                                DropdownMenuEntry(
                                  value: 'Select an option',
                                  label: '',
                                ),
                                DropdownMenuEntry(
                                  value: '1',
                                  label: 'Option 1',
                                ),
                                DropdownMenuEntry(
                                  value: '2',
                                  label: 'Option 2',
                                ),
                                DropdownMenuEntry(
                                  value: '3',
                                  label: 'Option 3',
                                ),
                              ],
                            ),
                            CalendarDatePicker(
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000, 1, 1),
                              lastDate: DateTime(2050),
                              onDateChanged: (val) {
                                setState(() {
                                  selectedDate = val;
                                });
                                print(val);
                                print(val.runtimeType);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty) {
                    return;
                  }
                  if ((formKey.currentState?.validate() ?? false) &&
                      isChecked &&
                      options.text.isNotEmpty) {
                    print('this is my option ${options.text}');
                    print('Form is valid');
                  } else {
                    print('this is my option ${options.text}');

                    print('Form is invalid');
                  }
                },
                child: Text(
                  'Submit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Text('You have pushed the button this many times:'),
              // SizedBox(width: 40),
              // Text(counter.toString()),
              // ElevatedButton(
              //   onPressed: () {
              //     setState(() {
              //       counter /= 5;
              //     });
              //   },
              //   child: Text('/5'),
              // ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          if (value == 0) {
            print('Home');
          } else if (value == 1) {
            print('Search');
          } else if (value == 2) {
            print('Profile');
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class ListViewWidget extends StatefulWidget {
  const ListViewWidget({super.key});

  @override
  State<ListViewWidget> createState() => _ListViewWidgetState();
}

class _ListViewWidgetState extends State<ListViewWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey,
        body: SizedBox(
          width: 500,
          height: 700,
          child: ListView.builder(
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return SizedBox(
                width: 300,
                child: ListTile(
                  onTap: () {
                    print(index);
                  },
                  tileColor: Colors.transparent,
                  title: Text('Item $index'),
                  subtitle: Text('Subtitle 1'),
                  leading: Icon(Icons.person),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              );
            },
            // separatorBuilder: (context, index) => Divider(),
            itemCount: 4,

            // SizedBox(
            //   width: 300,

            //   child: ListTile(
            //     tileColor: Colors.red,
            //     title: Text('Item 1'),
            //     subtitle: Text('Subtitle 1'),
            //     leading: Icon(Icons.person),
            //     trailing: Icon(Icons.arrow_forward_ios),
            //   ),
            // ),

            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),

            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
            // ListTile(
            //   tileColor: Colors.red,
            //   title: Text('Item 1'),
            //   subtitle: Text('Subtitle 1'),
            //   leading: Icon(Icons.person),
            //   trailing: Icon(Icons.arrow_forward_ios),
            // ),
            // SizedBox(width: 20),
          ),
        ),
      ),
    );
  }
}

class GridViewWidget extends StatefulWidget {
  const GridViewWidget({super.key});

  @override
  State<GridViewWidget> createState() => _GridViewWidgetState();
}

class _GridViewWidgetState extends State<GridViewWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey,
        body: SizedBox(
          width: 500,
          height: 700,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            // gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            //   maxCrossAxisExtent: 700,
            //   mainAxisSpacing: 20,
            //   crossAxisSpacing: 20,
            // ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              switch (index) {
                case 0:
                  return Container(color: Colors.red, child: Text('Item 1'));
                case 1:
                  return Container(color: Colors.green, child: Text('Item 2'));
                case 2:
                  return Container(color: Colors.blue, child: Text('Item 3'));
                case 3:
                  return Container(color: Colors.yellow, child: Text('Item 4'));
                default:
                  return Container();
              }
            },
          ),
        ),
      ),
    );
  }
}

class StackViewWidget extends StatefulWidget {
  const StackViewWidget({super.key});

  @override
  State<StackViewWidget> createState() => _StackViewWidgetState();
}

class _StackViewWidgetState extends State<StackViewWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey,
        body: SizedBox(
          width: 40,
          height: 400,
          child: Stack(
            children: [
              Icon(Icons.notifications_rounded, size: 50, color: Colors.black),
              Positioned(
                right: 0,
                top: 10,
                child: Container(
                  padding: EdgeInsets.all(0),
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    border: Border.all(
                      style: BorderStyle.solid,
                      color: Colors.grey,
                      width: 1,
                    ),
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text('1', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
              // Positioned.fill(
              //   child: Container(
              //     width: 50,
              //     height: 50,
              //     color: Colors.red,
              //     child: Text('Item 1'),
              //   ),
              // ),
              // Container(
              //   width: 50,
              //   height: 50,
              //   color: Colors.green,
              //   child: Text('Item 2'),
              // ),
              // Container(
              //   width: 50,
              //   height: 50,
              //   color: Colors.blue,
              //   child: Text('Item 3'),
              // ),
              // Container(
              //   width: 50,
              //   height: 50,
              //   color: Colors.yellow,
              //   child: Text('Item 4'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class WrapWidget extends StatefulWidget {
  const WrapWidget({super.key});

  @override
  State<WrapWidget> createState() => _WrapWidgetState();
}

class _WrapWidgetState extends State<WrapWidget>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        onDrawerChanged: (isOpened) => print(''),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushNamed('/details');
            // BottomSheet(
            //   onClosing: () {},
            //   builder: (context) {
            //     return Container(
            //       height: 200,
            //       color: Colors.white,
            //       child: Center(child: Text('Bottom Sheet')),
            //     );
            //   },
            // );
            showModalBottomSheet(
              context: context,
              barrierColor: Colors.transparent,
              isDismissible: false,
              showDragHandle: true,
              enableDrag: false,
              useSafeArea: false,
              builder: (bottomSheetcontext) {
                // Navigator.of(context).pop();

                return Container(
                  height: 200,
                  color: Colors.white,
                  child: Center(child: Text('Bottom Sheet')),
                );
              },
            );
            // showDialog(
            //   barrierDismissible: false,
            //   context: context,
            //   builder: (context) {
            //     return AlertDialog(
            //       title: Text('Dialog Title'),
            //       content: Text('This is a dialog'),
            //       actions: [
            //         TextButton(
            //           onPressed: () {
            //             Navigator.pop(context);
            //           },
            //           child: Text('Close'),
            //         ),
            //       ],
            //     );
            //   },
            // );
            // showDialog(
            //   barrierDismissible: true,
            //   context: context,
            //   builder: (context) {
            //     return Center(
            //       child: Container(
            //         padding: EdgeInsets.all(20),
            //         width: 50,
            //         height: 50,
            //         color: Colors.white,
            //         child: CircularProgressIndicator(color: Colors.red),
            //       ),
            //     );
            //   },
            // );
            // SnackBar(content: Text("Hi"));
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(
            //     content: Text('This is a SnackBar'),
            //     backgroundColor: Colors.red,
            //     behavior: SnackBarBehavior.floating,
            //     showCloseIcon: true,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //   ),
            // );
            customSnackBar(
              context: context,
              status: true,
              txt: 'Successfully submitted',
            );
            customSnackBar(
              context: context,
              status: false,
              txt: 'Failted to submit',
            );
            // Future.delayed(Duration(seconds: 5), () {});
            Future.delayed(Duration(seconds: 2)).then((value) {
              // ScaffoldMessenger.of(context).hideCurrentSnackBar();
              print(value);
              customSnackBar(
                context: context,
                status: false,
                txt: 'Failed to submit',
              );
            });
          },
          child: Icon(Icons.add),
        ),
        drawer: Drawer(
          backgroundColor: Colors.yellow,
          width: 900,
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.red),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Drawer Header'),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              ListTile(
                title: Text('Item 1'),
                onTap: () {
                  print('Item 1');
                },
              ),
              ListTile(
                title: Text('Item 2'),
                onTap: () {
                  print('Item 2');
                },
              ),
            ],
          ),
        ),
        appBar: AppBar(
          // leading: Drawer(
          //   backgroundColor: Colors.grey,
          //   width: 100,
          //   child: Icon(Icons.menu, color: Colors.red),
          // ),
        ),
        // appBar: AppBar(

        // ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // TabBar(
              //   isScrollable: false,
              //   onTap: (index) => print('You are current on Tab ${index + 1}'),
              //   physics: NeverScrollableScrollPhysics(),
              //   tabs: [
              //     Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 30.0),
              //       child: Text('Tab 1'),
              //     ),
              //     Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 30.0),
              //       child: Text('Tab 2'),
              //     ),
              //   ],
              //   controller: _tabController,
              // ),
              // SizedBox(
              //   width: 400,
              //   height: 500,
              //   child: TabBarView(
              //     physics: NeverScrollableScrollPhysics(),
              //     controller: _tabController,
              //     children: [
              //       Text('Tab 1'),
              //       // ProductTab(),
              //       Text('Tab 2'),
              //     ],
              //   ),
              // ),
              // CustomLayout(bgColor: Colors.grey.shade200),
              // CustomLayout(bgColor: Colors.red.shade200),
              // CustomLayout(bgColor: Colors.green.shade200),
              // CustomLayout(bgColor: Colors.blue.shade200),
              // CustomLayout(bgColor: Colors.yellow.shade200),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomContainer extends StatelessWidget {
  final Color? bgColor;
  final String txt;
  final double width;
  final double height;
  const CustomContainer({
    super.key,
    this.bgColor,
    required this.txt,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: bgColor ?? Colors.blue,
      child: Text(txt),
    );
  }
}

class CustomContainerTwo extends StatefulWidget {
  final Color? bgColor;
  final String txt;
  final double width;
  final double height;
  const CustomContainerTwo({
    super.key,
    this.bgColor,
    required this.txt,
    required this.width,
    required this.height,
  });

  @override
  State<CustomContainerTwo> createState() => _CustomContainerTwoState();
}

class _CustomContainerTwoState extends State<CustomContainerTwo> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      color: widget.bgColor ?? Colors.blue,
      child: Text(widget.txt),
    );
  }
}

class CustomLayout extends StatelessWidget {
  final Color bgColor;
  const CustomLayout({super.key, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor,
      width: 500,
      height: 300,
      child: Wrap(
        spacing: 30,
        runSpacing: 30,
        crossAxisAlignment: WrapCrossAlignment.end,

        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.start,
        children: [
          CustomContainer(
            txt: 'Item 1',
            bgColor: Colors.red,
            width: 200,
            height: 100,
          ),
          CustomContainer(
            txt: 'Item 2',
            bgColor: Colors.green,
            width: 100,
            height: 50,
          ),
          CustomContainer(
            txt: 'Item 3',
            bgColor: Colors.lightBlue,
            width: 100,
            height: 100,
          ),
          CustomContainer(
            txt: 'Item 4',
            bgColor: Colors.yellow,
            width: 100,
            height: 50,
          ),
          // CustomButton(
          //   bgColor: Colors.amber,
          //   fcn: () {
          //     print('${bgColor.toARGB32()}');
          //   },
          // ),
          GestureDetector(
            onTap: () {
              print('You tapped me once');
            },
            onDoubleTap: () {
              print('You tapped me twice');
            },
            onLongPress: () {
              print('You long pressed me');
            },

            child: Text('Click here', style: TextStyle(color: Colors.black)),
          ),
          // Container(
          //   width: 200,
          //   height: 100,
          //   color: Colors.red,
          //   child: Text('Item 1'),
          // ),
          // Container(
          //   width: 100,
          //   height: 50,
          //   color: Colors.green,
          //   child: Text('Item 2'),
          // ),
          // Text('', style: TextStyle(

          // ),)
          // Container(
          //   width: 100,
          //   height: 100,
          //   color: Colors.blue,
          //   child: Text('Item 3'),
          // ),
          // Container(
          //   width: 100,
          //   height: 50,
          //   color: Colors.yellow,
          //   child: Text('Item 4'),
          // ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final Color bgColor;
  final void Function() fcn;
  const CustomButton({super.key, required this.bgColor, required this.fcn});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: fcn,
      child: Text('Click me'),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(bgColor),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> customSnackBar({
  required context,
  required bool status,
  required String txt,
}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 5),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () {
          print('Undo action');
        },
      ),
      content: Text(txt),
      backgroundColor: status ? Colors.green : Colors.red,
      behavior: SnackBarBehavior.floating,
      showCloseIcon: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}

class Product {
  final String name;
  final double price;
  Product({required this.name, required this.price});
}
