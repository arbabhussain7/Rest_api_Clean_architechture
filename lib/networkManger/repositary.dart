import 'package:restapi_clean_architechture/model/response_model.dart';
import 'package:restapi_clean_architechture/model/respose_list_model.dart';
import 'package:restapi_clean_architechture/networkManger/dio_helper.dart';

class Repositary {
  static final DioHelper _dioHelper = DioHelper();
  Future<ResponseInMapModel> reponseInMap() async {
    Map<String, dynamic> response = await _dioHelper.get(
      url: 'https://reqres.in/api/users?page=2',
    );
    return ResponseInMapModel.fromJson(response);
  }

  Future<List<ResponseIListModel>> reponseInList() async {
    List<dynamic> response = await _dioHelper.get(
      url: 'https://jsonplaceholder.typicode.com/posts',
    );
    return List<ResponseIListModel>.from(
      response.map((e) => ResponseIListModel.fromJson(e)),
    );
  }

  // Without model map
  Future<dynamic> reponseInMapWithoutModel() async {
    Map<String, dynamic> response = await _dioHelper.get(
      url: 'https://reqres.in/api/users?page=2',
    );
    return response;
  }

  // withput model list
  Future<dynamic> reponseInListWithouModel() async {
    List<dynamic> response = await _dioHelper.get(
      url: 'https://jsonplaceholder.typicode.com/posts',
    );
    return response;
  }
}
