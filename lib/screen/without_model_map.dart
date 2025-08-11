import 'package:flutter/material.dart';
import 'package:restapi_clean_architechture/model/response_model.dart';
import 'package:restapi_clean_architechture/model/respose_list_model.dart';
import 'package:restapi_clean_architechture/networkManger/repositary.dart';

class WithoutModelMap extends StatefulWidget {
  const WithoutModelMap({super.key});

  @override
  State<WithoutModelMap> createState() => _WithoutModelMapState();
}

class _WithoutModelMapState extends State<WithoutModelMap> {
  bool loading = true;
  Map<String, dynamic> response = {};

  getData() {
    Repositary()
        .reponseInListWithouModel()
        .then((value) {
          response = value;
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
        backgroundColor: Colors.amber,
        title: Text(
          'Without Model Map   ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => WithoutModelMap()),
              // );
            },
            child: Text(
              'WITHOUT M',
              style: TextStyle(
                color: Colors.amber,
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
                itemCount: response['data'].length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(response['data'][index]['avatar'].toString()),
                    ),
                    title: Text(
                      response['data'][index]['first_name'],
                      style: TextStyle(color: Colors.lightBlueAccent),
                    ),
                    subtitle: Text(response['data'][index]['email']),
                  );
                },
              ),
            ),
    );
  }
}
