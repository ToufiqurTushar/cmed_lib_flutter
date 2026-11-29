import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_downloader/flutter_downloader.dart';

typedef DownloadListener = void Function(String id, int status, int progress);

@pragma('vm:entry-point')
class DownloadHelper {
  static const downloadPortName = "downloader_send_port";
  static ReceivePort? _port;
  static final Set<DownloadListener> _listeners = {};

  static void ensureInitialized() {
    if (_port == null) {
      _port = ReceivePort();
      IsolateNameServer.removePortNameMapping(downloadPortName);
      IsolateNameServer.registerPortWithName(_port!.sendPort, downloadPortName);
      _port!.listen((dynamic data) {
        if (data is List && data.length >= 3) {
          final id = data[0] as String;
          final status = data[1] as int;
          final progress = data[2] as int;
          for (final listener in List.of(_listeners)) {
            try {
              listener(id, status, progress);
            } catch (e, stack) {
              debugPrint("DownloadHelper listener error: $e\n$stack");
            }
          }
        }
      });
      FlutterDownloader.registerCallback(downloadCallback, step: 1);
    } else {
      if (IsolateNameServer.lookupPortByName(downloadPortName) == null) {
        IsolateNameServer.registerPortWithName(_port!.sendPort, downloadPortName);
      }
    }
  }

  static void addListener(DownloadListener listener) {
    ensureInitialized();
    _listeners.add(listener);
  }

  static void removeListener(DownloadListener listener) {
    _listeners.remove(listener);
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    print(
      'Callback on background isolate: task ($id) is in status ($status) and process ($progress)',
    );

    final SendPort? send = IsolateNameServer.lookupPortByName(downloadPortName);
    send?.send([id, status, progress]);
  }
}
