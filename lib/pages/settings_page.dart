import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentcar_app/pages/notifications_page.dart';
import 'package:rentcar_app/utils/theme_provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedLanguage = 'English';

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Select Language'),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                setState(() {
                  _selectedLanguage = 'English';
                });
                Navigator.pop(context);
              },
              child: const Text('English'),
            ),
            SimpleDialogOption(
              onPressed: () {
                setState(() {
                  _selectedLanguage = 'Indonesian';
                });
                Navigator.pop(context);
              },
              child: const Text('Indonesian'),
            ),
          ],
        );
      },
    );
  }

  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: theme.headlineSmall),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        children: [
          SizedBox(height: 2.h),
          FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 200),
            child: SettingsMenuItem(
              icon: Icons.notifications_none_outlined,
              title: 'Notifications',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NotificationsPage()),
                );
              },
            ),
          ),
          const Divider(),
          FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 300),
            child: SettingsMenuItem(
              icon: Icons.language_outlined,
              title: 'Language',
              subtitle: _selectedLanguage,
              onTap: _showLanguageDialog,
            ),
          ),
          const Divider(),
          FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 400),
            child: SettingsMenuItem(
              icon: Icons.color_lens_outlined,
              title: 'Dark Mode',
              onTap: () {},
              trailing: Switch(
                value: themeProvider.themeMode == ThemeMode.dark,
                onChanged: (value) {
                  themeProvider.toggleTheme(value);
                },
              ),
            ),
          ),
          const Divider(),
          FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 500),
            child: SettingsMenuItem(
              icon: Icons.lock_outline,
              title: 'Privacy Policy',
              onTap: () => _showInfoDialog(
                'Privacy Policy',
                'This is the privacy policy. Your data is safe with us.',
              ),
            ),
          ),
          const Divider(),
          FadeInUp(
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 600),
            child: SettingsMenuItem(
              icon: Icons.info_outline,
              title: 'About Us',
              onTap: () => _showInfoDialog(
                'About Us',
                'We are a company that rents sport cars. We have the best cars in the world.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsMenuItem extends StatelessWidget {
  const SettingsMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.5.h),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24.sp,
              color: theme.bodyLarge?.color,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                title,
                style: theme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: theme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            SizedBox(width: 2.w),
            trailing ??
                Icon(
                  Icons.arrow_forward_ios,
                  size: 18.sp,
                  color: theme.bodyLarge?.color?.withOpacity(0.5),
                ),
          ],
        ),
      ),
    );
  }
}
