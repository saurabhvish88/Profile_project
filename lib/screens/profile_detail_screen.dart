import 'package:flutter/material.dart';
import '../models/profile.dart';

class ProfileDetailScreen extends StatefulWidget {
  final Profile profile;

  const ProfileDetailScreen({
    super.key,
    required this.profile,
  });

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape = screenWidth > screenHeight;
    final isTablet = screenWidth > 600;
    final isDesktop = screenWidth > 1200;
    
    final imageSize = isDesktop ? 220.0 : (isTablet ? 180.0 : 160.0);
    final iconSize = isDesktop ? 110.0 : (isTablet ? 90.0 : 80.0);
    final horizontalPadding = isDesktop ? 120.0 : (isTablet ? 48.0 : 24.0);
    final maxContentWidth = isDesktop ? 800.0 : double.infinity;
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: isTablet ? 28 : 24,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxContentWidth,
              minHeight: screenHeight,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: isLandscape && isTablet ? 16 : 0,
              ),
              child: Column(
                mainAxisAlignment: isLandscape && isTablet
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  SizedBox(height: isTablet ? 32 : 20),
                  ClipOval(
                    child: Image.network(
                      profile.imageUrl,
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: imageSize,
                          height: imageSize,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFE0E0E0),
                          ),
                          child: Icon(
                            Icons.person,
                            size: iconSize,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: isTablet ? 32 : 24),
                  Text(
                    profile.name,
                    style: TextStyle(
                      fontSize: isDesktop ? 36 : (isTablet ? 32 : 28),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isTablet ? 12 : 8),
                  Text(
                    '${profile.age}',
                    style: TextStyle(
                      fontSize: isTablet ? 20 : 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: isTablet ? 32 : 24),
                  Text(
                    profile.fullBio,
                    style: TextStyle(
                      fontSize: isDesktop ? 18 : (isTablet ? 17 : 16),
                      height: 1.6,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isTablet ? 40 : 32),
                  Wrap(
                    spacing: isTablet ? 12 : 8,
                    runSpacing: isTablet ? 12 : 8,
                    alignment: WrapAlignment.center,
                    children: profile.interests.map((interest) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTablet ? 20 : 16,
                          vertical: isTablet ? 12 : 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          interest,
                          style: TextStyle(
                            fontSize: isTablet ? 16 : 14,
                            color: const Color(0xFF1976D2),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: isTablet ? 48 : 40),
                  SizedBox(
                    width: isDesktop ? 400 : double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _isFavorite = !_isFavorite;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: isTablet ? 18 : 16,
                        ),
                        side: BorderSide(
                          color: _isFavorite ? Colors.red : Colors.black,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: _isFavorite ? Colors.red : Colors.black,
                            size: isTablet ? 22 : 20,
                          ),
                          SizedBox(width: isTablet ? 10 : 8),
                          Text(
                            _isFavorite ? 'Favorited' : 'Favorite',
                            style: TextStyle(
                              fontSize: isTablet ? 18 : 16,
                              color: _isFavorite ? Colors.red : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: isTablet ? 40 : 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

