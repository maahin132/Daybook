
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'All';

  final List<String> _filters = [
    'All',
    'Running',
    'Completed',
    'Archived',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNewProject() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New Project screen will be added next.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const midnightBlue = AppTheme.midnightBlue;
    const silver = AppTheme.silver;

    return Scaffold(
      backgroundColor: const Color(0xFF171D2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF171D2B),
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 20,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DAYBOOK',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Project Management',
              style: TextStyle(
                color: silver,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert_rounded,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Projects',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Manage all your business projects in one place.',
                      style: TextStyle(
                        color: silver,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Search
                    Container(
                      height: 49,
                      decoration: BoxDecoration(
                        color: const Color(0xFF252E40),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white10,
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Search projects or party...',
                          hintStyle: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: silver,
                            size: 21,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Project heading
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'All Projects',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          '0 Projects',
                          style: TextStyle(
                            color: silver,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 13),

                    // Filters
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _filters.map((filter) {
                          final selected = _selectedFilter == filter;

                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(filter),
                              selected: selected,
                              onSelected: (_) {
                                setState(() {
                                  _selectedFilter = filter;
                                });
                              },
                              selectedColor: midnightBlue,
                              backgroundColor: const Color(0xFF252E40),
                              labelStyle: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : silver,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                              side: BorderSide(
                                color: selected
                                    ? silver.withValues(alpha: 0.5)
                                    : Colors.white12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              showCheckmark: false,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 5,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 55),

                    // Empty state
                    Center(
                      child: Column(
                        children: [
                          Container(
                            height: 76,
                            width: 76,
                            decoration: BoxDecoration(
                              color: const Color(0xFF252E40),
                              borderRadius: BorderRadius.circular(23),
                            ),
                            child: const Icon(
                              Icons.folder_open_rounded,
                              color: silver,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'No Projects Yet',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Create your first project to start\n'
                            'managing your business work.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: silver,
                              fontSize: 12,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 22),
                          OutlinedButton.icon(
                            onPressed: _onNewProject,
                            icon: const Icon(
                              Icons.add_rounded,
                              size: 19,
                            ),
                            label: const Text('Create New Project'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(
                                color: silver,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onNewProject,
        backgroundColor: midnightBlue,
        foregroundColor: Colors.white,
        elevation: 3,
        child: const Icon(Icons.add_rounded, size: 28),
      ),
    );
  }
}
