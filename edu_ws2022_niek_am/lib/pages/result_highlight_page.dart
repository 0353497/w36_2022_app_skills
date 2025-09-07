import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResultHighlightPage extends StatefulWidget {
  const ResultHighlightPage({super.key, required this.data});
  final Map<String, dynamic> data;

  @override
  State<ResultHighlightPage> createState() => _ResultHighlightPageState();
}

class _ResultHighlightPageState extends State<ResultHighlightPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark, 
          statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
        ),
      );
    });
  }

  @override
  void dispose() {
    // Reset to system default instead of hardcoded values
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final gold = widget.data["categories"]["gold"] as List;
    final silver = widget.data["categories"]["silver"] as List;
    final bronze = widget.data["categories"]["bronze"] as List;
    final excellence = widget.data["categories"]["excellence"] as List;

    return Scaffold(
      backgroundColor: isDarkMode ? Theme.of(context).scaffoldBackgroundColor : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: isDarkMode ? Theme.of(context).scaffoldBackgroundColor : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, 
                        color: isDarkMode ? Colors.white : Colors.blue.shade900, 
                        size: 24),
                    ),
                    Expanded(
                      child: Text(
                        textAlign: TextAlign.end,
                        "Results",
                        style: TextStyle(
                          color: isDarkMode ? Colors.white : Colors.blue.shade900,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),

            Container(
              width: double.maxFinite,
              color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        widget.data["flag"],
                        height: 80,
                        width: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 80,
                          width: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.flag, size: 40, color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.data["country"],
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: isDarkMode ? Theme.of(context).scaffoldBackgroundColor : Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (gold.isNotEmpty) ...[
                        _buildMedalSection(
                          context,
                          "Gold Medals",
                          gold,
                          const Color(0xFFFF9500),
                        ),
                        const SizedBox(height: 32),
                      ],
                      if (silver.isNotEmpty) ...[
                        _buildMedalSection(
                          context,
                          "Silver Medals",
                          silver,
                          const Color(0xFF4A90E2),
                        ),
                        const SizedBox(height: 32),
                      ],
                      if (bronze.isNotEmpty) ...[
                        _buildMedalSection(
                          context,
                          "Bronze Medals",
                          bronze,
                          const Color(0xFFCD7F32),
                        ),
                        const SizedBox(height: 32),
                      ],
                      if (excellence.isNotEmpty) ...[
                        _buildMedalSection(
                          context,
                          "Excellence",
                          excellence,
                          const Color(0xFF8E44AD),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedalSection(
    BuildContext context,
    String title,
    List participants,
    Color sectionColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icons.workspace_premium,
              color: sectionColor,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: sectionColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: participants.length,
            itemBuilder: (context, index) {
              final participantData = participants[index];
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 16),
                child: _buildParticipantCard(context, participantData),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildParticipantCard(
    BuildContext context,
    Map<String, dynamic> participantData,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Theme.of(context).cardColor : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDarkMode ? 0.3 : 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: Colors.grey.shade200,
                  child: Image.asset(
                    "assets/media-files/${participantData["avatar"]}",
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey.shade300,
                      child: Icon(
                        Icons.person,
                        size: 48,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  participantData["name"],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : const Color(0xFF2C3E50),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  participantData["skill_name"],
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white70 : Colors.grey.shade600,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}