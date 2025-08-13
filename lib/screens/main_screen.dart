import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';
import '../config/app_theme.dart';
import 'class_schedule_screen.dart';
import 'task_assignment_screen.dart';
import 'tuition_screen.dart';
import 'library_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String userName = 'Guest';
  List<News> news = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _loadUserProfile();
    await _loadNews();
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _loadUserProfile() async {
    try {
      final profile = await ApiService.getStudentProfile();
      setState(() => userName = profile.name);
    } catch (e) {
      debugPrint('Error loading profile: $e');
    }
  }

  Future<void> _loadNews() async {
    try {
      final newsData = await ApiService.getNews();
      setState(() => news = newsData);
    } catch (e) {
      debugPrint('Error loading news: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getCurrentDateTime(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            userName,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: AppTheme.accentRed.withOpacity(0.1),
                        child: const Icon(Icons.person, color: AppTheme.accentRed),
                      ),
                    ],
                  ),
                ),
                
                // News Carousel
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: news.length,
                    itemBuilder: (context, index) {
                      return _buildNewsCard(news[index]);
                    },
                  ),
                ),
                
                // Main Menu
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      children: [
                        _buildMenuButton(
                          'Class Schedule',
                          Icons.schedule,
                          () => _navigateTo(const ClassScheduleScreen()),
                        ),
                        _buildMenuButton(
                          'Task Assignment',
                          Icons.assignment,
                          () => _navigateTo(const TaskAssignmentScreen()),
                        ),
                        _buildMenuButton(
                          'Tuition',
                          Icons.payment,
                          () => _navigateTo(const TuitionScreen()),
                        ),
                        _buildMenuButton(
                          'Library',
                          Icons.library_books,
                          () => _navigateTo(const LibraryScreen()),
                        ),
                        _buildMenuButton(
                          'Profile',
                          Icons.person,
                          () => _navigateTo(const ProfileScreen()),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildNewsCard(News newsItem) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                newsItem.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                newsItem.summary,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton(String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: AppTheme.primaryBlue),
              const SizedBox(height: 8),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  String _getCurrentDateTime() {
    final now = DateTime.now();
    return '${_getWeekday(now.weekday)}, ${now.day} ${_getMonth(now.month)} ${now.year}';
  }

  String _getWeekday(int weekday) {
    return ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][weekday - 1];
  }

  String _getMonth(int month) {
    return ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][month - 1];
  }
}