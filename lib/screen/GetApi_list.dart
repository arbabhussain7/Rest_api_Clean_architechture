import 'package:flutter/material.dart';
import 'package:restapi_clean_architechture/model/response_model.dart';
import 'package:restapi_clean_architechture/model/respose_list_model.dart';
import 'package:restapi_clean_architechture/networkManger/repositary.dart';
import 'package:restapi_clean_architechture/screen/without_model_map.dart';

class GetapiList extends StatefulWidget {
  const GetapiList({super.key});

  @override
  State<GetapiList> createState() => _GetapiListState();
}

class _GetapiListState extends State<GetapiList> {
  List<ResponseIListModel> responseListModal = [];
  bool loading = true;
  getData() {
    Repositary()
        .reponseInList()
        .then((value) {
          responseListModal = value;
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
        backgroundColor: Colors.lightGreenAccent,
        title: Text(
          'GET API From List  ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WithoutModelMap()),
              );
            },
            child: Text(
              'WITHOUT M',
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
              // height: 570,
              child: ListView.builder(
                itemCount: responseListModal.length ?? 0,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(responseListModal[index].id.toString()),
                    ),
                    title: Text(
                      responseListModal[index].title ?? '',
                      style: TextStyle(color: Colors.lightBlueAccent),
                    ),
                    subtitle: Text(responseListModal[index].body ?? ''),
                  );
                },
              ),
            ),
    );
  }
}
