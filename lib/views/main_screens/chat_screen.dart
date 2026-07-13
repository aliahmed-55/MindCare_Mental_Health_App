import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/viewmodels/groq_controller.dart';

// ── Theme helper ─────────────────────────────────────────────
Color _c(BuildContext ctx, Color dark, Color light) =>
    Theme.of(ctx).brightness == Brightness.dark ? dark : light;

// ── Dark palette ──────────────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgEl = Color(0xFF1A2236);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _rose = Color(0xFFFF4D8D);
const _green = Color(0xFF00D68F);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _borderLight = Color(0xFFDDD6FE);

// ════════════════════════════════════════════════════════════
//  CHAT SCREEN
// ════════════════════════════════════════════════════════════

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {
  final GroqChatController chatController = Get.put(GroqChatController());
  final ScrollController _scrollController = ScrollController();
  late TabController _emojiTabController;

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _emojiTabController = TabController(
      length: chatController.emojiCategories.length + 1,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _emojiTabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? _bgDark : _bgLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Obx(
          () => chatController.isSelectionMode.value
              ? _selectionAppBar(context, isDark)
              : _normalAppBar(context, isDark),
        ),
      ),
      body: Stack(
        children: [
          // Ambient orb (dark only)
          if (isDark)
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [_teal.withOpacity(0.07), Colors.transparent],
                  ),
                ),
              ),
            ),
          Column(
            children: [
              Expanded(child: _messagesList(context, isDark)),
              _inputArea(context, isDark),
            ],
          ),
        ],
      ),
    );
  }

  // ── NORMAL APP BAR ────────────────────────────────────────
  PreferredSizeWidget _normalAppBar(BuildContext context, bool isDark) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      leadingWidth: 56,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.07) : _bgElLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bdr),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: txtS,
              size: 16,
            ),
          ),
        ),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_violet, _teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: _violet.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(9),
              child: Image.asset(
                'assets/images/MindCare logo.png',
                color: Colors.white,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'mindcare_assistant'.tr,
                style: TextStyle(
                  color: txtP,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Obx(
                () => Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: _green,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _green.withOpacity(0.5),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      chatController.appBarSubtitle.value,
                      style: const TextStyle(
                        color: _teal,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.06) : _bgElLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bdr),
            ),
            child: Icon(Icons.refresh_rounded, color: txtS, size: 18),
          ),
        ),
        const SizedBox(width: 6),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: bdr),
      ),
    );
  }

  // ── SELECTION APP BAR ─────────────────────────────────────
  PreferredSizeWidget _selectionAppBar(BuildContext context, bool isDark) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      leadingWidth: 56,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: GestureDetector(
          onTap: chatController.toggleSelectionMode,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.07) : _bgElLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: bdr),
            ),
            child: Icon(Icons.close_rounded, color: txtS, size: 18),
          ),
        ),
      ),
      title: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${chatController.selectedMessages.length} ${'selected'.tr}',
              style: TextStyle(
                color: txtP,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              chatController.selectedMessages.length == 1
                  ? 'message'.tr
                  : 'messages'.tr,
              style: TextStyle(color: txtS, fontSize: 11),
            ),
          ],
        ),
      ),
      actions: [
        Obx(
          () => _iconBtn(
            icon:
                chatController.selectedMessages.length ==
                    chatController.messages.length
                ? Icons.deselect_rounded
                : Icons.select_all_rounded,
            color: _teal,
            onTap: chatController.selectAllMessages,
            isDark: isDark,
          ),
        ),
        Obx(
          () => chatController.selectedMessages.isNotEmpty
              ? _iconBtn(
                  icon: Icons.delete_outline_rounded,
                  color: _rose,
                  onTap: () => _showBulkDeleteDialog(context, isDark),
                  isDark: isDark,
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(width: 8),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: bdr),
      ),
    );
  }

  Widget _iconBtn({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(right: 6),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.30)),
      ),
      child: Icon(icon, color: color, size: 19),
    ),
  );

  // ── MESSAGES LIST ─────────────────────────────────────────
  Widget _messagesList(BuildContext context, bool isDark) => Obx(() {
    _scrollToBottom();
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      itemCount: chatController.messages.length,
      itemBuilder: (_, i) {
        final chat = chatController.messages[i];
        if (chat["isTyping"] == true && chatController.isSelectionMode.value) {
          return const SizedBox.shrink();
        }
        final isSel = chatController.selectedMessages.contains(chat["id"]);

        return GestureDetector(
          onLongPress: () {
            if (!chatController.isSelectionMode.value) {
              chatController.toggleSelectionMode();
              chatController.toggleMessageSelection(chat["id"]);
            } else {
              chatController.toggleMessageSelection(chat["id"]);
            }
          },
          onTap: () {
            if (chatController.isSelectionMode.value) {
              chatController.toggleMessageSelection(chat["id"]);
            } else {
              _showMessageOptions(context, chat, isDark);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: isSel ? _teal.withOpacity(0.07) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                ChatBubble(
                  message: chat["message"] ?? '',
                  isSender: chat["isSender"] ?? false,
                  botImage:
                      chat["botImage"] ?? 'assets/images/MindCare logo.png',
                  senderImage: chat["senderImage"],
                ),
                if (chatController.isSelectionMode.value && isSel)
                  Positioned(
                    top: 8,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: _teal,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? _bgDark : _bgLight,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 11,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  });

  // ── INPUT AREA ────────────────────────────────────────────
  Widget _inputArea(BuildContext context, bool isDark) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final el = isDark ? _bgEl : _bgElLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);
    final txtS = isDark ? _txtSDark : _txtSLight;
    final txtP = isDark ? _txtPDark : _txtPLight;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: bdr)),
      ),
      child: Row(
        children: [
          // Language toggle
          Obx(
            () => _inputBtn(
              child: Text(
                chatController.selectedLanguage.value == 'en'
                    ? '🇺🇸'
                    : chatController.selectedLanguage.value == 'ur'
                    ? '🇵🇰'
                    : '🇵🇰',
                style: const TextStyle(fontSize: 18),
              ),
              onTap: chatController.toggleLanguage,
              isDark: isDark,
            ),
          ),
          const SizedBox(width: 6),

          // Emoji button
          _inputBtn(
            child: Icon(Icons.emoji_emotions_outlined, color: txtS, size: 20),
            onTap: () => _showEmojiPicker(context, isDark),
            isDark: isDark,
          ),
          const SizedBox(width: 6),

          // Speaking stop
          Obx(() {
            if (!chatController.isSpeaking.value) {
              return const SizedBox.shrink();
            }
            return Row(
              children: [
                _inputBtn(
                  child: const Icon(
                    Icons.stop_circle_rounded,
                    color: _rose,
                    size: 20,
                  ),
                  onTap: chatController.stopSpeaking,
                  isDark: isDark,
                ),
                const SizedBox(width: 6),
              ],
            );
          }),

          // Text field
          Expanded(
            child: Obx(
              () => TextField(
                controller: chatController.textController,
                style: TextStyle(color: txtP, fontSize: 14),
                decoration: InputDecoration(
                  hintText: chatController.selectedLanguage.value == 'ur'
                      ? 'type_message_ur'.tr
                      : 'type_message'.tr,
                  hintStyle: TextStyle(color: txtS, fontSize: 13),
                  filled: true,
                  fillColor: el,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: bdr),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: bdr),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: _teal, width: 1.5),
                  ),
                ),
                onSubmitted: (_) {
                  if (chatController.textController.text.isNotEmpty) {
                    chatController.sendMessageFromText(
                      chatController.textController.text,
                    );
                  }
                },
              ),
            ),
          ),
          const SizedBox(width: 6),

          // Mic
          Obx(
            () => _inputBtn(
              child: Icon(
                chatController.isListening.value
                    ? Icons.mic_rounded
                    : Icons.mic_none_rounded,
                color: chatController.isListening.value ? _rose : txtS,
                size: 20,
              ),
              onTap: () async {
                if (chatController.isListening.value) {
                  await chatController.stopListening();
                } else {
                  await chatController.startListening();
                }
              },
              isDark: isDark,
            ),
          ),
          const SizedBox(width: 6),

          // Send
          GestureDetector(
            onTap: () {
              if (chatController.textController.text.isNotEmpty) {
                chatController.sendMessageFromText(
                  chatController.textController.text,
                );
              }
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_violet, Color(0xFF5B21B6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: _violet.withOpacity(0.42),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputBtn({
    required Widget child,
    required VoidCallback onTap,
    required bool isDark,
  }) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: isDark ? _bgEl : _bgElLight,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? _glass : _borderLight),
      ),
      child: Center(child: child),
    ),
  );

  // ── MESSAGE OPTIONS ───────────────────────────────────────
  void _showMessageOptions(
    BuildContext context,
    Map<String, dynamic> msg,
    bool isDark,
  ) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final el = isDark ? _bgEl : _bgElLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);
    final txtP = isDark ? _txtPDark : _txtPLight;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(top: BorderSide(color: bdr)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 12, bottom: 18),
              decoration: BoxDecoration(
                color: (isDark ? _txtSDark : _txtSLight).withOpacity(0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Preview
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 18),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: el,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: bdr),
              ),
              child: Row(
                children: [
                  Icon(
                    msg["isSender"] == true
                        ? Icons.person_rounded
                        : Icons.smart_toy_rounded,
                    color: msg["isSender"] == true ? _teal : _violet,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      msg["message"] ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: txtP, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _teal.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit_rounded, color: _teal, size: 17),
              ),
              title: Text(
                'edit_message'.tr,
                style: TextStyle(color: txtP, fontWeight: FontWeight.w600),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showEditDialog(context, msg, isDark);
              },
            ),
            ListTile(
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _rose.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: _rose,
                  size: 17,
                ),
              ),
              title: Text(
                'delete_message'.tr,
                style: const TextStyle(
                  color: _rose,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showDeleteDialog(context, msg, isDark);
              },
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  // ── EDIT DIALOG ───────────────────────────────────────────
  void _showEditDialog(
    BuildContext context,
    Map<String, dynamic> msg,
    bool isDark,
  ) {
    final ec = TextEditingController(text: msg["message"]);
    final bg = isDark ? _bgCard : _bgCardLight;
    final el = isDark ? _bgEl : _bgElLight;
    final bdr = isDark ? _glass : _borderLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: bdr),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: _teal.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      color: _teal,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'edit_message'.tr,
                    style: TextStyle(
                      color: txtP,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: ec,
                maxLines: 5,
                style: TextStyle(color: txtP, fontSize: 14),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: el,
                  hintText: 'type_message'.tr,
                  hintStyle: TextStyle(color: txtS),
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: bdr),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: bdr),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: _teal, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: bdr),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('cancel'.tr, style: TextStyle(color: txtS)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await chatController.editMessage(msg["id"], ec.text);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _teal,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'save'.tr,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── DELETE DIALOG ─────────────────────────────────────────
  void _showDeleteDialog(
    BuildContext context,
    Map<String, dynamic> msg,
    bool isDark,
  ) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final bdr = isDark ? _glass : _borderLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: bdr),
            boxShadow: [
              BoxShadow(color: _rose.withOpacity(0.12), blurRadius: 30),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _rose.withOpacity(0.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: _rose.withOpacity(0.3)),
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: _rose,
                  size: 26,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'delete_msg_title'.tr,
                style: TextStyle(
                  color: txtP,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'delete_msg_confirm'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(color: txtS, fontSize: 13),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: bdr),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('cancel'.tr, style: TextStyle(color: txtS)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await chatController.deleteMessage(msg["id"]);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _rose,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'delete'.tr,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── BULK DELETE DIALOG ────────────────────────────────────
  void _showBulkDeleteDialog(BuildContext context, bool isDark) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final bdr = isDark ? _glass : _borderLight;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    showDialog(
      context: context,
      builder: (ctx) => Obx(
        () => Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: bdr),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _rose.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_sweep_rounded,
                    color: _rose,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  // '${delete_all} ${chatController.selectedMessages.length} '
                  // '${chatController.selectedMessages.length == 1 ? 'message'.tr : 'messages'.tr}?',
                  '${'delete_all'.tr} ${chatController.selectedMessages.length} '
                  '${chatController.selectedMessages.length == 1 ? 'message'.tr : 'messages'.tr}?',
                  style: TextStyle(
                    color: txtP,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'this_cannot_undo'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: txtS, fontSize: 13),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: bdr),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text('cancel'.tr, style: TextStyle(color: txtS)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          Navigator.pop(ctx);
                          await chatController.deleteSelectedMessages();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _rose,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'delete_all'.tr,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── EMOJI PICKER ──────────────────────────────────────────
  void _showEmojiPicker(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _emojiSheet(context, isDark),
    );
  }

  Widget _emojiSheet(BuildContext context, bool isDark) {
    final bg = isDark ? _bgCard : _bgCardLight;
    final el = isDark ? _bgEl : _bgElLight;
    final bdr = isDark ? _glass : _borderLight.withOpacity(0.5);
    final txtP = isDark ? _txtPDark : _txtPLight;
    final txtS = isDark ? _txtSDark : _txtSLight;

    return Container(
      height: 420,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: bdr)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: (isDark ? _txtSDark : _txtSLight).withOpacity(0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'emojis'.tr,
                  style: TextStyle(
                    color: txtP,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close_rounded, color: txtS, size: 22),
                ),
              ],
            ),
          ),
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              style: TextStyle(color: txtP, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'search_emojis'.tr,
                hintStyle: TextStyle(color: txtS),
                prefixIcon: Icon(Icons.search_rounded, color: txtS, size: 18),
                filled: true,
                fillColor: el,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: bdr),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: bdr),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: _teal, width: 1.5),
                ),
              ),
              onChanged: chatController.searchEmojis,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            color: el,
            child: TabBar(
              controller: _emojiTabController,
              isScrollable: true,
              indicatorColor: _teal,
              indicatorWeight: 2,
              labelColor: _teal,
              unselectedLabelColor: txtS,
              tabs: [
                Tab(
                  icon: const Icon(Icons.history_rounded, size: 18),
                  text: 'recent'.tr,
                ),
                ...chatController.emojiCategories.keys.map(
                  (cat) => Tab(
                    child: Text(
                      cat.split(' ').first,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (chatController.searchQuery.value.isNotEmpty) {
                return _emojiGrid(
                  chatController.searchResults,
                  isDark,
                  el,
                  bdr,
                  txtS,
                );
              }
              return TabBarView(
                controller: _emojiTabController,
                children: [
                  Obx(
                    () => _emojiGrid(
                      chatController.recentEmojis,
                      isDark,
                      el,
                      bdr,
                      txtS,
                    ),
                  ),
                  ...chatController.emojiCategories.values.map(
                    (e) => _emojiGrid(e, isDark, el, bdr, txtS),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _emojiGrid(
    List<String> emojis,
    bool isDark,
    Color el,
    Color bdr,
    Color txtS,
  ) {
    if (emojis.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_emotions_outlined, size: 38, color: txtS),
            const SizedBox(height: 8),
            Text('no_emojis'.tr, style: TextStyle(color: txtS, fontSize: 13)),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
        childAspectRatio: 1,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemCount: emojis.length,
      itemBuilder: (_, i) => GestureDetector(
        onTap: () => chatController.addEmojiToInput(emojis[i]),
        child: Container(
          decoration: BoxDecoration(
            color: el,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: bdr),
          ),
          child: Center(
            child: Text(emojis[i], style: const TextStyle(fontSize: 22)),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  CHAT BUBBLE  — theme-aware
// ════════════════════════════════════════════════════════════

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String? senderImage;
  final String botImage;
  final bool isStreaming;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isSender,
    this.senderImage,
    required this.botImage,
    this.isStreaming = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final botBg = isDark ? _bgCard : Colors.white;
    final txtP = isDark ? _txtPDark : _txtPLight;
    final bdr = isDark ? _glass : _borderLight;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: Row(
        mainAxisAlignment: isSender
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Bot avatar
          if (!isSender) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [_violet, _teal]),
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  botImage,
                  color: Colors.white,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Bubble
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: isSender
                    ? const LinearGradient(
                        colors: [_violet, Color(0xFF5B21B6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSender ? null : botBg,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isSender ? 18 : 4),
                  bottomRight: Radius.circular(isSender ? 4 : 18),
                ),
                border: isSender ? null : Border.all(color: bdr, width: 1),
                boxShadow: isSender
                    ? [
                        BoxShadow(
                          color: _violet.withOpacity(0.30),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: isStreaming && !isSender
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _typingDot(0),
                        _typingDot(100),
                        _typingDot(200),
                      ],
                    )
                  : Text(
                      message,
                      style: TextStyle(
                        color: isSender ? Colors.white : txtP,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
            ),
          ),

          // Sender avatar
          if (isSender) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 15,
              backgroundColor: _violet.withOpacity(0.30),
              backgroundImage: senderImage != null
                  ? NetworkImage(senderImage!)
                  : null,
              child: senderImage == null
                  ? const Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  Widget _typingDot(int delay) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 600 + delay),
    builder: (_, v, __) => AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: _teal.withOpacity(v),
        shape: BoxShape.circle,
      ),
    ),
  );
}
