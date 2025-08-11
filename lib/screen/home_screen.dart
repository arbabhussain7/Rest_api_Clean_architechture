import 'package:flutter/material.dart';
import 'package:restapi_clean_architechture/model/response_model.dart';
import 'package:restapi_clean_architechture/networkManger/repositary.dart';
import 'package:restapi_clean_architechture/screen/GetApi_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ResponseInMapModel responseInMapModel = ResponseInMapModel();
  bool loading = true;
  getData() {
    Repositary()
        .reponseInMap()
        .then((value) {
          responseInMapModel = value;
          loading = false;
          setState(() {});
        })
        .onError((error, stackTrace) {
          print('Error${error.toString()}');
        });
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          'GET API ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GetapiList()),
              );
            },
            child: Text(
              'List',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Expanded(
              flex: 1,
              child: ListView.builder(
                itemCount: responseInMapModel.data?.length ?? 0,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                        responseInMapModel.data?[index].avatar ?? '',
                      ),
                    ),
                    title: Text(
                      responseInMapModel.data?[index].firstName ?? '',
                      style: TextStyle(color: Colors.lightBlueAccent),
                    ),
                    subtitle: Text(responseInMapModel.data?[index].email ?? ''),
                  );
                },
              ),
            ),
    );
  }
}
