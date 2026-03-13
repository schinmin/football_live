import 'package:flutter/material.dart';
import 'package:football_live/domain/entities/match_entities.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/theme/app_theme.dart';

class StreamPage extends StatefulWidget {
  final MatchEntity match;

  const StreamPage({Key? key, required this.match}) : super(key: key);

  @override
  State<StreamPage> createState() => _StreamPageState();
}

class _StreamPageState extends State<StreamPage> {
  late WebViewController _controller;
  int _selectedServerIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  void _initializeController() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() => _isLoading = true);
          },
          onPageFinished: (url) {
            setState(() => _isLoading = false);
          },
          onWebResourceError: (error) {
            setState(() => _isLoading = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error loading stream: ${error.description}'),
                backgroundColor: AppTheme.errorColor,
              ),
            );
          },
        ),
      )
      ..loadRequest(
        Uri.parse(widget.match.servers[_selectedServerIndex].streamUrl),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.match.homeTeamName} vs ${widget.match.awayTeamName}',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          if (widget.match.servers.length > 1)
            PopupMenuButton<int>(
              icon: const Icon(Icons.settings_input_hdmi),
              onSelected: (index) {
                setState(() {
                  _selectedServerIndex = index;
                  _isLoading = true;
                });
                _controller.loadRequest(
                  Uri.parse(widget.match.servers[index].streamUrl),
                );
              },
              itemBuilder: (context) {
                return List.generate(
                  widget.match.servers.length,
                  (index) => PopupMenuItem(
                    value: index,
                    child: Row(
                      children: [
                        Icon(
                          Icons.hd,
                          color: _selectedServerIndex == index
                              ? AppTheme.primaryColor
                              : Colors.white60,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.match.servers[index].name,
                          style: TextStyle(
                            color: _selectedServerIndex == index
                                ? AppTheme.primaryColor
                                : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            Container(
              color: Colors.black,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}