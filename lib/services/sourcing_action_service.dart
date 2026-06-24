import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lucide_icons/lucide_icons.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';

class SourcingActionService {
  static Future<void> triggerPhotoSelection(
    BuildContext context, {
    Function(XFile)? onPhotoSelected,
  }) async {
    // await ensureStoragePermission(context);
    if (!context.mounted) return;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Container(
        decoration: BoxDecoration(
          color: AppTheme.cardOf(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 16),
              child: Text(
                'Select Source',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(LucideIcons.camera, color: Color(0xFFFBBF24)),
              title: Text(
                'Take a Photo',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
              onTap: () async {
                Navigator.of(sheetContext).pop();
                try {
                  final ImagePicker picker = ImagePicker();
                  final XFile? photo = await picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 85,
                  );
                  if (photo != null && context.mounted) {
                    _showSnackBar(context, 'Photo picked: ${photo.name}');
                    onPhotoSelected?.call(photo);
                  }
                } catch (e) {
                  if (context.mounted) {
                    _showSnackBar(context, 'Error taking photo: $e');
                  }
                }
              },
            ),
            ListTile(
              leading: const Icon(LucideIcons.image, color: Color(0xFF3B82F6)),
              title: Text(
                'Choose from Gallery',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimaryOf(context),
                ),
              ),
              onTap: () async {
                Navigator.of(sheetContext).pop();
                try {
                  final ImagePicker picker = ImagePicker();
                  final XFile? image = await picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 85,
                  );
                  if (image != null && context.mounted) {
                    _showSnackBar(context, 'Image selected: ${image.name}');
                    onPhotoSelected?.call(image);
                  }
                } catch (e) {
                  if (context.mounted) {
                    _showSnackBar(context, 'Error selecting image: $e');
                  }
                }
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  static Future<void> requestCorePermissions() async {
    final permissions = await _corePermissions();
    for (final permission in permissions) {
      final status = await permission.status;
      if (!status.isGranted) {
        await permission.request();
      }
    }
  }

  static Future<void> ensureLocationPermission(BuildContext context) async {
    await _ensurePermission(
      context,
      permission: Permission.location,
      label: 'Location',
    );
  }

  static Future<void> ensureNotificationPermission(BuildContext context) async {
    await _ensurePermission(
      context,
      permission: Permission.notification,
      label: 'Notification',
    );
  }

  static Future<void> ensurePhonePermission(BuildContext context) async {
    await _ensurePermission(
      context,
      permission: Permission.phone,
      label: 'Phone Call',
    );
  }

  static Future<void> ensureSmsPermission(BuildContext context) async {
    await _ensurePermission(context, permission: Permission.sms, label: 'SMS');
  }

  static Future<void> ensureStoragePermission(BuildContext context) async {
    final permissions = await _storagePermissions();
    var granted = false;
    for (final permission in permissions) {
      final status = await permission.request();
      if (status.isGranted || status.isLimited) {
        granted = true;
        break;
      }
    }
    if (!granted && context.mounted) {
      await _showPermissionDialog(
        context,
        title: 'Storage access needed',
        message:
            'Allow storage or photos access to handle files and media from sourcing screens.',
      );
    }
  }

  static Future<void> makeCall(BuildContext context, String phone) async {
    // await ensurePhonePermission(context);
    if (!context.mounted) return;
    await _launchUri(
      context,
      Uri(scheme: 'tel', path: _sanitizePhone(phone)),
      failureMessage: 'Unable to open the phone dialer.',
    );
  }

  static Future<void> sendSms(
    BuildContext context,
    String phone, [
    String message = '',
  ]) async {
    // await ensureSmsPermission(context);
    if (!context.mounted) return;
    await _launchUri(
      context,
      Uri(
        scheme: 'sms',
        path: _sanitizePhone(phone),
        queryParameters: message.isNotEmpty ? {'body': message} : null,
      ),
      failureMessage: 'Unable to open the SMS app.',
    );
  }

  static Future<void> sendMail(
    BuildContext context, {
    required String email,
    String? subject,
    String? body,
  }) async {
    await _launchUri(
      context,
      Uri(
        scheme: 'mailto',
        path: email,
        queryParameters: {
          if (subject != null && subject.isNotEmpty) 'subject': subject,
          if (body != null && body.isNotEmpty) 'body': body,
        },
      ),
      failureMessage: 'Unable to open the mail app.',
    );
  }

  static Future<void> openWhatsApp(
    BuildContext context, {
    required String phone,
    String message = 'Hi',
  }) async {
    final formattedPhone = phone.replaceAll(RegExp(r'[^\d]'), '');
    final encoded = Uri.encodeComponent(message);
    final appUri = Uri.parse(
      'whatsapp://send?phone=$formattedPhone&text=$encoded',
    );
    final webUri = Uri.parse('https://wa.me/$formattedPhone?text=$encoded');

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
      return;
    }
    if (!context.mounted) return;
    await _launchUri(
      context,
      webUri,
      failureMessage: 'Unable to open WhatsApp.',
    );
  }

  static Future<void> openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      _showSnackBar(context, 'Invalid link.');
      return;
    }
    await _launchUri(context, uri, failureMessage: 'Unable to open the link.');
  }

  static Future<void> openVideo(BuildContext context, String videoUrl) async {
    await openUrl(context, videoUrl);
  }

  static Future<void> openMap(
    BuildContext context, {
    required String query,
  }) async {
    await ensureLocationPermission(context);
    if (!context.mounted) return;
    final encodedQuery = Uri.encodeComponent(query);
    final webUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$encodedQuery',
    );
    await _launchUri(context, webUri, failureMessage: 'Unable to open maps.');
  }

  static Future<void> openPhoneStorageInfo(BuildContext context) async {
    await ensureStoragePermission(context);
    if (context.mounted) {
      _showSnackBar(context, 'Storage permission checked.');
    }
  }

  static Future<void> _ensurePermission(
    BuildContext context, {
    required Permission permission,
    required String label,
  }) async {
    final status = await permission.request();
    if (status.isGranted || status.isLimited) return;
    if (context.mounted) {
      await _showPermissionDialog(
        context,
        title: '$label permission needed',
        message:
            'Enable $label access in settings to use this sourcing feature.',
      );
    }
  }

  static Future<List<Permission>> _corePermissions() async {
    final permissions = <Permission>[
      Permission.notification,
      Permission.location,
    ];
    permissions.addAll(await _storagePermissions());
    return permissions;
  }

  static Future<List<Permission>> _storagePermissions() async {
    if (Platform.isIOS) {
      return [Permission.photos];
    }
    if (Platform.isAndroid) {
      final android = await DeviceInfoPlugin().androidInfo;
      if (android.version.sdkInt >= 33) {
        return [Permission.photos];
      }
    }
    return [Permission.storage];
  }

  static Future<void> _launchUri(
    BuildContext context,
    Uri uri, {
    required String failureMessage,
  }) async {
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showSnackBar(context, failureMessage);
      }
    } catch (_) {
      if (context.mounted) {
        _showSnackBar(context, failureMessage);
      }
    }
  }

  static Future<void> _showPermissionDialog(
    BuildContext context, {
    required String title,
    required String message,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Later'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await openAppSettings();
            },
            child: const Text('Settings'),
          ),
        ],
      ),
    );
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  static String _sanitizePhone(String phone) {
    return phone.replaceAll(RegExp(r'[^\d+]'), '');
  }
}
