import '../constants/app_constants.dart';

class ApiEndpoints {
  // Base URL
  static const String baseUrl = AppConstants.baseUrl;
  
  // User endpoints
  static const String users = AppConstants.usersEndpoint;
  static String userById(int id) => '$users/$id';
  
  // Example of other endpoints
  static const String posts = '/posts';
  static String postById(int id) => '$posts/$id';
  
  static const String comments = '/comments';
  static String commentsByPostId(int postId) => '$posts/$postId/comments';
  
  static const String albums = '/albums';
  static String albumById(int id) => '$albums/$id';
  
  static const String photos = '/photos';
  static String photosByAlbumId(int albumId) => '$albums/$albumId/photos';
} 