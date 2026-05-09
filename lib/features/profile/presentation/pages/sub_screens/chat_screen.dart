import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late final Record _audioRecorder;
  bool _isRecording = false;

  final List<Map<String, dynamic>> _messages = [];

  @override
  void initState() {
    super.initState();
    _audioRecorder = Record();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final Directory appDir = await getApplicationDocumentsDirectory();
        final String filePath =
            '${appDir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.m4a';

        await _audioRecorder.start(
          path: filePath,
          encoder: AudioEncoder.aacLc,
        );

        setState(() {
          _isRecording = true;
        });
      }
    } catch (e) {
      debugPrint("Error starting record: $e");
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
      });

      if (path != null) {
        Navigator.pop(context);
        _addMessage(type: 'audio', text: path);
      }
    } catch (e) {
      debugPrint("Error stopping record: $e");
    }
  }

  void _showRecordingSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _isRecording ? "جاري التسجيل..." : "اضغط للبدء",
                    style: const TextStyle(
                        fontFamily: "Norsal",
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: () async {
                      if (_isRecording) {
                        await _stopRecording();
                      } else {
                        await _startRecording();
                        setModalState(() {});
                      }
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: _isRecording
                            ? Colors.red.withOpacity(0.1)
                            : const Color(0xFF26A9E0).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.mic,
                          color: _isRecording
                              ? Colors.red
                              : const Color(0xFF26A9E0),
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (!_isRecording)
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("إلغاء",
                          style: TextStyle(
                              fontFamily: "Norsal", color: Colors.grey)),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.mic, color: Colors.red),
              title: const Text("تسجيل صوتي",
                  style: TextStyle(fontFamily: "Norsal")),
              onTap: () {
                Navigator.pop(context);
                _showRecordingSheet();
              },
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Color(0xFF26A9E0)),
              title: const Text("إرسال صورة",
                  style: TextStyle(fontFamily: "Norsal")),
              onTap: () {
                Navigator.pop(context);
                _pickImage();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _addMessage(type: 'image', text: image.path);
    }
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    _addMessage(type: 'text', text: _messageController.text);
    _messageController.clear();
  }

  void _addMessage({required String type, required String text}) {
    setState(() {
      _messages.add({
        "isMe": true,
        "text": text,
        "time": _getCurrentTime(),
        "type": type
      });
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _getCurrentTime() {
    final now = TimeOfDay.now();
    String period = now.period == DayPeriod.am ? "ص" : "م";
    int hour = now.hourOfPeriod;
    if (hour == 0) hour = 12;
    String minute = now.minute.toString().padLeft(2, '0');
    return "$hour:$minute $period";
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            _buildCustomHeader(),
            Expanded(
              child: _messages.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 20),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final msg = _messages[index];
                        return _buildMessageBubble(
                          isMe: msg['isMe'],
                          content: msg['text'],
                          time: msg['time'],
                          type: msg['type'],
                        );
                      },
                    ),
            ),
            _buildInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() => Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.chat_bubble_outline,
            size: 80, color: Colors.grey.withOpacity(0.3)),
        const SizedBox(height: 16),
        Text("ابدأ المحادثة الآن",
            style: TextStyle(
                fontFamily: "Norsal",
                fontSize: 16,
                color: Colors.grey.withOpacity(0.5)))
      ]));

  Widget _buildCustomHeader() => Container(
      padding: const EdgeInsets.only(top: 50, bottom: 15, left: 20, right: 20),
      decoration: const BoxDecoration(color: Color(0xFF116885)),
      child: Row(children: [
        GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle),
                child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Image.asset("assets/images/arrow_r.png",
                        color: Colors.white)))),
        const SizedBox(width: 12),
        Container(
            width: 45,
            height: 45,
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey,
                image: DecorationImage(
                    image: AssetImage("assets/images/user_avatar.png"),
                    fit: BoxFit.cover))),
        const SizedBox(width: 12),
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("حمزة عبدالمطلب",
              style: TextStyle(
                  fontFamily: "Norsal",
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
          Text("متاح الآن",
              style: TextStyle(
                  fontFamily: "Norsal", color: Color(0xFF26A9E0), fontSize: 12))
        ]),
        const Spacer(),
        GestureDetector(
            onTap: () {},
            child: SizedBox(
                width: 40,
                height: 40,
                child: Image.asset("assets/images/options.png")))
      ]));

  Widget _buildMessageBubble(
      {required bool isMe,
      required String content,
      required String time,
      required String type}) {
    Widget messageContent;

    if (type == 'image') {
      messageContent = ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.file(File(content),
              width: 200, height: 150, fit: BoxFit.cover));
    } else if (type == 'audio') {
      messageContent = Container(
        width: 200,
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Icon(Icons.play_circle_fill,
                color: isMe ? Colors.white : const Color(0xFF26A9E0), size: 30),
            const SizedBox(width: 10),
            Expanded(
                child: Container(
                    height: 4,
                    color: isMe
                        ? Colors.white.withOpacity(0.5)
                        : Colors.grey[300])),
            const SizedBox(width: 10),
            Text("صوت",
                style: TextStyle(
                    color: isMe ? Colors.white : Colors.black, fontSize: 12)),
          ],
        ),
      );
    } else {
      messageContent = Text(content,
          style: TextStyle(
              fontFamily: "Norsal",
              color: isMe ? Colors.white : const Color(0xFF030712),
              fontSize: 14,
              fontWeight: FontWeight.w600));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                isMe ? MainAxisAlignment.start : MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isMe) ...[
                Flexible(
                    child: Container(
                        padding: type == 'text'
                            ? const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12)
                            : const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                            color: Color(0xFF26A9E0),
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                                bottomRight: Radius.circular(0))),
                        child: messageContent)),
              ] else ...[
                Flexible(
                    child: Container(
                        padding: type == 'text'
                            ? const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12)
                            : const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(20)),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5,
                                  offset: const Offset(0, 2))
                            ]),
                        child: messageContent)),
                Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: AssetImage("assets/images/saham_chat.png"),
                            fit: BoxFit.cover))),
              ],
            ],
          ),
          Padding(
              padding: EdgeInsets.only(
                  top: 6, right: isMe ? 0 : 0, left: isMe ? 0 : 50),
              child: Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Text(time,
                      style: const TextStyle(
                          fontFamily: "Norsal",
                          color: Color(0xFF8286AB),
                          fontSize: 11)))),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                  color: const Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: const Color(0xFFF2F2F2))),
              child: TextField(
                controller: _messageController,
                textAlign: TextAlign.right,
                onSubmitted: (_) => _sendMessage(),
                decoration: InputDecoration(
                  hintText: "اكتب رسالتك",
                  hintStyle: const TextStyle(
                      fontFamily: "Norsal",
                      fontSize: 14,
                      color: Color(0xFFC4C4C4)),
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      "assets/images/emoji_icon.png",
                      width: 24,
                      height: 24,
                    ),
                  ),
                  suffixIcon: GestureDetector(
                    onTap: _showAttachmentOptions,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset("assets/images/sticker_icon.png",
                          width: 24, height: 24),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
              onTap: _sendMessage,
              child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Image.asset("assets/images/send_btn.png",
                      fit: BoxFit.cover))),
        ],
      ),
    );
  }
}
