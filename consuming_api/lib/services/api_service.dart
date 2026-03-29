import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '$baseUrl/posts';

  // GET all posts
  static Future<List<Post>> fetchPosts() async {
    try {
      final response = await http.get(Uri.parse(postsEndpoint));
      
      if (response.statusCode == 200) {
        List<dynamic> body = json.decode(response.body);
        List<Post> posts = body.map((dynamic item) => Post.fromJson(item)).toList();
        return posts;
      } else {
        throw Exception('Failed to load posts');
      }
    } catch (e) {
      throw Exception('Error fetching posts: $e');
    }
  }

  // GET single post
  static Future<Post> fetchPost(int id) async {
    try {
      final response = await http.get(Uri.parse('$postsEndpoint/$id'));
      
      if (response.statusCode == 200) {
        return Post.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load post');
      }
    } catch (e) {
      throw Exception('Error fetching post: $e');
    }
  }

  // CREATE new post
  static Future<Post> createPost(Post post) async {
    try {
      final response = await http.post(
        Uri.parse(postsEndpoint),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(post.toCreateJson()),
      );
      
      if (response.statusCode == 201) {
        return Post.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create post');
      }
    } catch (e) {
      throw Exception('Error creating post: $e');
    }
  }

  // UPDATE post
  static Future<Post> updatePost(Post post) async {
    try {
      final response = await http.put(
        Uri.parse('$postsEndpoint/${post.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(post.toJson()),
      );
      
      if (response.statusCode == 200) {
        return Post.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update post');
      }
    } catch (e) {
      throw Exception('Error updating post: $e');
    }
  }

  // DELETE post
  static Future<void> deletePost(int id) async {
    try {
      final response = await http.delete(Uri.parse('$postsEndpoint/$id'));
      
      if (response.statusCode != 200) {
        throw Exception('Failed to delete post');
      }
    } catch (e) {
      throw Exception('Error deleting post: $e');
    }
  }
}