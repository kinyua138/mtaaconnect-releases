import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'android_installer_import.dart';
import 'update_service.dart';

Future<void> checkForMtaaUpdate(
  BuildContext context, {
  bool manual = false,
}) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    if (manual && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('APK updates are only available on Android.'),
        ),
      );
    }
    return;
  }

  try {
    final result = await UpdateService().checkForUpdate();
    if (!context.mounted) return;

    if (result == null) {
      if (manual) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('MtaaConnect is up to date.')),
        );
      }
      return;
    }

    if (!result.isMandatory && !manual) {
      final preferences = await SharedPreferences.getInstance();
      final postponed = preferences.getInt('mtaaconnect_postponed_update') ?? 0;
      if (postponed >= result.manifest.latestBuildNumber) return;
    }

    if (!context.mounted) return;
    await showUpdateDialog(context, result, manual: manual);
  } catch (error) {
    if (!context.mounted) return;
    if (manual) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to check for updates: $error')),
      );
    }
  }
}

Future<void> showUpdateDialog(
  BuildContext context,
  UpdateCheckResult result, {
  bool manual = false,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: !result.isMandatory,
    builder: (_) => UpdateDialog(result: result, manual: manual),
  );
}

class UpdateDialog extends StatefulWidget {
  const UpdateDialog({super.key, required this.result, required this.manual});

  final UpdateCheckResult result;
  final bool manual;

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<UpdateDialog> {
  final UpdateService _service = UpdateService();
  bool _downloading = false;
  bool _retrying = false;
  double _progress = 0;
  String? _error;

  Future<void> _later() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(
      'mtaaconnect_postponed_update',
      widget.result.manifest.latestBuildNumber,
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _download() async {
    setState(() {
      _downloading = true;
      _retrying = false;
      _progress = 0;
      _error = null;
    });

    try {
      final filePath = await _service.downloadAndVerify(
        widget.result.apk,
        onProgress: (received, total) {
          if (!mounted || total <= 0) return;
          setState(() => _progress = received / total);
        },
      );

      if (!await canRequestPackageInstalls()) {
        if (!mounted) return;
        setState(() {
          _downloading = false;
          _error =
              'Allow installs from MtaaConnect in Android settings, then tap Retry.';
        });
        await openPackageInstallerSettings();
        return;
      }

      await installDownloadedApk(filePath);
    } on DioException catch (error) {
      if (mounted) {
        setState(() {
          _downloading = false;
          _retrying = true;
          _error = error.type == DioExceptionType.cancel
              ? 'Download cancelled.'
              : 'Download failed. Check your connection and retry.';
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _downloading = false;
          _retrying = true;
          _error = error.toString();
        });
      }
    }
  }

  String _sizeLabel(int bytes) {
    if (bytes < 1024 * 1024) return '${(bytes / 1024).ceil()} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final mandatory = widget.result.isMandatory;
    return PopScope(
      canPop: !mandatory,
      child: AlertDialog(
        icon: Image.asset('assets/branding/mtaaconnect_logo.png', width: 72),
        title: Text(mandatory ? 'Required update' : 'Update available'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MtaaConnect ${widget.result.manifest.latestVersion}',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'Download size: ${_sizeLabel(widget.result.apk.size)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              Text(
                widget.result.manifest.releaseNotes.trim().isEmpty
                    ? 'Bug fixes and improvements.'
                    : widget.result.manifest.releaseNotes,
              ),
              if (mandatory) ...[
                const SizedBox(height: 12),
                const Text(
                  'This update is required to continue using MtaaConnect.',
                ),
              ],
              if (_downloading) ...[
                const SizedBox(height: 18),
                LinearProgressIndicator(value: _progress),
                const SizedBox(height: 6),
                Text('${(_progress * 100).toStringAsFixed(0)}%'),
              ],
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
        actions: [
          if (!mandatory)
            TextButton(
              onPressed: _downloading ? null : _later,
              child: const Text('Later'),
            ),
          if (_downloading)
            TextButton(
              onPressed: () {
                _service.cancelDownload();
                setState(() => _downloading = false);
              },
              child: const Text('Cancel'),
            )
          else
            FilledButton(
              onPressed: _download,
              child: Text(_retrying ? 'Retry' : 'Update'),
            ),
        ],
      ),
    );
  }
}
