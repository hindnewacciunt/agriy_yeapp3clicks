import 'package:agriy_yeapp3clicks/models/entitiy.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'item_details.dart';
import 'dart:convert';


class Services {
  static var url = Uri.parse(
      'https://api.yemaneat.com/delete_farmer.php');

  static const _CREATE_TABLE_ACTION = 'CREATE_TABLE';
  static const _ADD_POST_ACTION = 'ADD_POST';
  static const _GET_ALL_POSTS_ACTION = 'GET_ALL';
  static const _UPDATE_POST_ACTION = 'UPDATE_POST';
  static const _DELETE_POST_ACTION = 'DELETE_POST';

  //Method to create table
  static Future<String> createTable() async {
    try {
      var map = <String, dynamic>{};
      map['action'] = _CREATE_TABLE_ACTION;
      final response = await http.post(url, body: map);
      if (kDebugMode) {
        print('Create table response: ${response.body}');
      }
      if (200 == response.statusCode) {
        return response.body;
      } else {
        return 'error';
      }
    } catch (e) {
      return 'error';
    }
  }

  //Method to add Post
  static Future<String> addPost(
      String userName, String postTitle, String postText, [text]) async {
    try {
      var map = <String, dynamic>{};
      map['action'] = _ADD_POST_ACTION;
      map['user_name'] = userName;
      map['post_title'] = postTitle;
      map['post_text'] = postText;
      final response = await http.post(url, body: map);
      if (kDebugMode) {
        print('ADD Post Response: ${response.body}');
      }
      if (200 == response.statusCode) {
        return response.body;
      } else {
        return 'error';
      }
    } catch (e) {
      return 'error';
    }
  }

  // Method to show Posts
  static Future<List<Entitiy>> getAllPosts() async {
    try {
      var map = <String, dynamic>{};
      map['action'] = _GET_ALL_POSTS_ACTION;
      final response = await http.post(url, body: map);
      if (kDebugMode) {
        print('Get All Posts: ${response.body}');
      }
      if (200 == response.statusCode) {
        List<Entitiy> list = parseResponse(response.body);
        return list;
      }
    } catch (e) {
      return <Entitiy>[];
    }
    return getAllPosts();
  }

  static List<Entitiy> parseResponse(String responseBody) {
    final parsed = json.decode(responseBody).cast<Map<String, dynamic>>();
    return parsed.map<Entitiy>((json) => Entitiy.fromJson(json)).toList();
  }

  //Method to update post
  static Future<String> updatePost(
      String e1,
      String e2,
      String e5,
      String e7,
      ) async {
    try {
      var map = <String, dynamic>{};
      map['action'] = _UPDATE_POST_ACTION;
      map['far_id'] = e1;
      map['far_name'] = e2;
      map['far_title'] = e5;
      map['far_text'] = e7;
      final response = await http.post(url, body: map);
      if (kDebugMode) {
        print("Update farmer Response: ${response.body}");
      }
      if (200 == response.statusCode) {
        return response.body;
      } else {
        return 'error';
      }
    } catch (e) {
      return "error";
    }
  }

  // Method to delete post
  static Future<String> deletePost(String postId) async {
    try {
      var map = <String, dynamic>{};
      map['action'] = _DELETE_POST_ACTION;
      map['FAR_ID'] = postId;
      final response = await http.post(url, body: map);
      if (kDebugMode) {
        print('delete far response: ${response.body}');
      }
      if (200 == response.statusCode) {
        return response.body;
      } else {
        return 'error';
      }
    } catch (e) {
      return 'error';
    }
  }
}
