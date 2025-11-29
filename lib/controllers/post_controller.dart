import 'package:get/get.dart';
import 'package:taskapp/services/api_services.dart';
import '../models/post.dart';


class PostController extends GetxController {
  final ApiService apiService;

  PostController({required this.apiService});

  final allPosts = <PostData>[].obs;
  final filteredPosts = <PostData>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final posts = await apiService.fetchPosts();
      allPosts.assignAll(posts);
      filteredPosts.assignAll(posts); // initial filter = all
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void filter(String query) {
    if (query.isEmpty) {
      filteredPosts.assignAll(allPosts);
    } else {
      final q = query.toLowerCase();
      final list = allPosts
          .where((p) => p.title!.toLowerCase().contains(q))
          .toList();
      filteredPosts.assignAll(list);
    }
  }

  Future<PostData> fetchPostById(int id) => apiService.fetchPostById(id);
}
