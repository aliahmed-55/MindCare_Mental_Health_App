import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:mindcare_chatbot/constants/emergency_constants.dart';
import 'package:mindcare_chatbot/viewmodels/emergency_controller.dart';
import 'package:mindcare_chatbot/models/emergency_contact_model.dart';

// ── Dark palette ──────────────────────────────────────────────
const _bgDark = Color(0xFF0A0E1A);
const _bgCard = Color(0xFF111827);
const _bgInput = Color(0xFF1C2333);
const _teal = Color(0xFF00E5CC);
const _violet = Color(0xFF7C3AED);
const _accentGreen = Color(0xFF10B981);
const _accentBlue = Color(0xFF3B82F6);
const _accentOrange = Color(0xFFF97316);
const _accentRed = Color(0xFFF43F5E);
const _txtPDark = Color(0xFFF0F4FF);
const _txtSDark = Color(0xFF8B9CC8);
const _txtMDark = Color(0xFF4B5A7A);
const _glass = Color(0x22FFFFFF);

// ── Light palette ─────────────────────────────────────────────
const _bgLight = Color(0xFFF5F3FF);
const _bgCardLight = Color(0xFFFFFFFF);
const _bgElLight = Color(0xFFEEF2FF);
const _bgInputLight = Color(0xFFF0F4FF);
const _txtPLight = Color(0xFF1E1B4B);
const _txtSLight = Color(0xFF6B7280);
const _txtMLight = Color(0xFF9CA3AF);
const _borderLight = Color(0xFFDDD6FE);

Color _tp(bool d) => d ? _txtPDark : _txtPLight;
Color _ts(bool d) => d ? _txtSDark : _txtSLight;
Color _tm(bool d) => d ? _txtMDark : _txtMLight;
Color _bc(bool d) => d ? _bgCard : _bgCardLight;
Color _bi(bool d) => d ? _bgInput : _bgInputLight;
Color _bd(bool d) => d ? _glass : _borderLight.withOpacity(0.6);
Color _bg(bool d) => d ? _bgDark : _bgLight;

class EmergencySupportScreen extends StatelessWidget {
  EmergencySupportScreen({super.key});

  final EmergencyController controller = Get.put(EmergencyController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: _bg(isDark),
      appBar: _buildAppBar(isDark),
      floatingActionButton: _buildQuickExitFab(isDark),
      body: Stack(
        children: [
          if (isDark) ...[
            Positioned(
              top: -60,
              right: -50,
              child: _Glow(size: 220, color: _accentRed.withOpacity(0.12)),
            ),
            Positioned(
              bottom: 100,
              left: -50,
              child: _Glow(size: 180, color: _violet.withOpacity(0.10)),
            ),
          ],
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CrisisCard(controller: controller, isDark: isDark),
                const SizedBox(height: 12),
                _MentalHealthCard(controller: controller, isDark: isDark),
                const SizedBox(height: 12),
                _TrustedContactsCard(controller: controller, isDark: isDark),
                const SizedBox(height: 12),
                _QuickCalmCard(isDark: isDark),
                const SizedBox(height: 12),
                _DisclaimerCard(isDark: isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDark) {
    final bg = _bc(isDark);
    final txtP = _tp(isDark);
    final txtS = _ts(isDark);
    final bdr = _bd(isDark);

    return AppBar(
      backgroundColor: bg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.06) : _bgElLight,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: bdr),
          ),
          child: Icon(Icons.arrow_back_ios_new_rounded, color: txtS, size: 16),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                colors: [Color(0xFFFF4D4D), _accentRed],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(
              Icons.emergency_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Emergency Support',
                  style: TextStyle(
                    color: txtP,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  'Immediate help and crisis support',
                  style: TextStyle(color: txtS, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickExitFab(bool isDark) {
    return FloatingActionButton(
      backgroundColor: _accentRed,
      elevation: 0,
      onPressed: () => Get.offAllNamed('/home'),
      child: const Icon(Icons.exit_to_app_rounded, color: Colors.white),
    );
  }
}

class _CrisisCard extends StatelessWidget {
  final EmergencyController controller;
  final bool isDark;

  const _CrisisCard({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      isDark: isDark,
      color: _accentRed,
      icon: Icons.warning_amber_rounded,
      title: 'Immediate Danger',
      subtitle:
          'If you are in immediate danger, call Rescue 1122 or Police 15 now.',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  text: 'Call 1122',
                  icon: Icons.local_hospital_rounded,
                  color: _accentRed,
                  onTap: () =>
                      controller.callNumber(EmergencyConstants.rescue1122),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ActionButton(
                  text: 'Call Police 15',
                  icon: Icons.local_police_rounded,
                  color: _accentBlue,
                  onTap: () =>
                      controller.callNumber(EmergencyConstants.police15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _OutlineActionButton(
                  text: 'Fire 16',
                  icon: Icons.local_fire_department_rounded,
                  color: _accentOrange,
                  onTap: () => controller.callNumber(EmergencyConstants.fire16),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _OutlineActionButton(
                  text: 'Ambulance 115',
                  icon: Icons.medical_services_rounded,
                  color: _accentGreen,
                  onTap: () =>
                      controller.callNumber(EmergencyConstants.ambulance115),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MentalHealthCard extends StatelessWidget {
  final EmergencyController controller;
  final bool isDark;

  const _MentalHealthCard({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      isDark: isDark,
      color: _violet,
      icon: Icons.psychology_alt_rounded,
      title: 'Mental Health Support',
      subtitle: 'Talk to verified Pakistan mental health support services.',
      child: Column(
        children: [
          _HelplineTile(
            isDark: isDark,
            name: EmergencyConstants.umangName,
            number: EmergencyConstants.umangPhone,
            label: EmergencyConstants.umangLabel,
            color: _violet,
            onCall: () => controller.callNumber(EmergencyConstants.umangPhone),
            onWhatsApp: () => controller.shareViaWhatsApp(
              EmergencyConstants.umangPhone,
              'Hello, I need mental health support.',
            ),
          ),
          const SizedBox(height: 10),
          _HelplineTile(
            isDark: isDark,
            name: EmergencyConstants.taskeenName,
            number: EmergencyConstants.taskeenPhone,
            label: EmergencyConstants.taskeenLabel,
            color: _teal,
            onCall: () =>
                controller.callNumber(EmergencyConstants.taskeenPhone),
            onWhatsApp: () => controller.shareViaWhatsApp(
              EmergencyConstants.taskeenPhone,
              'Hello, I need mental health support.',
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustedContactsCard extends StatelessWidget {
  final EmergencyController controller;
  final bool isDark;

  const _TrustedContactsCard({required this.controller, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      isDark: isDark,
      color: _accentGreen,
      icon: Icons.people_alt_rounded,
      title: 'Trusted Contacts',
      subtitle: 'Add someone you trust and share your location quickly.',
      trailing: TextButton.icon(
        onPressed: () => _showAddContactDialog(controller, isDark),
        icon: const Icon(Icons.add_rounded, size: 16),
        label: const Text('Add'),
      ),
      child: Obx(() {
        if (controller.userContacts.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _accentGreen.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _accentGreen.withOpacity(0.22)),
            ),
            child: Text(
              'No trusted contact added yet. Add a family member or friend for quick emergency sharing.',
              style: TextStyle(color: _ts(isDark), fontSize: 12, height: 1.5),
            ),
          );
        }

        return Column(
          children: controller.userContacts
              .map(
                (contact) => _TrustedContactTile(
                  contact: contact,
                  controller: controller,
                  isDark: isDark,
                ),
              )
              .toList(),
        );
      }),
    );
  }

  void _showAddContactDialog(EmergencyController controller, bool isDark) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final relationController = TextEditingController();

    Get.defaultDialog(
      title: 'Add Trusted Contact',
      backgroundColor: _bc(isDark),
      titleStyle: TextStyle(color: _tp(isDark), fontWeight: FontWeight.w700),
      content: Column(
        children: [
          _DialogTextField(
            controller: nameController,
            hint: 'Name',
            isDark: isDark,
          ),
          const SizedBox(height: 10),
          _DialogTextField(
            controller: phoneController,
            hint: 'Phone e.g. 03001234567',
            isDark: isDark,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 10),
          _DialogTextField(
            controller: relationController,
            hint: 'Relationship optional',
            isDark: isDark,
          ),
        ],
      ),
      textConfirm: 'Save',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: _accentGreen,
      cancelTextColor: _ts(isDark),
      onConfirm: () {
        controller.addContact(
          nameController.text,
          phoneController.text,
          relationship: relationController.text,
        );
        Get.back();
      },
    );
  }
}

class _TrustedContactTile extends StatelessWidget {
  final EmergencyContact contact;
  final EmergencyController controller;
  final bool isDark;

  const _TrustedContactTile({
    required this.contact,
    required this.controller,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _bi(isDark),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: _accentGreen.withOpacity(0.16),
                child: const Icon(Icons.person_rounded, color: _accentGreen),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: TextStyle(
                        color: _tp(isDark),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      contact.relationship?.isNotEmpty == true
                          ? '${contact.relationship} • ${contact.phone}'
                          : contact.phone,
                      style: TextStyle(color: _ts(isDark), fontSize: 11),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => controller.deleteContact(contact.id),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: _accentRed,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _SmallContactButton(
                  text: 'Call',
                  icon: Icons.call_rounded,
                  color: _accentBlue,
                  onTap: () => controller.callNumber(contact.phone),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SmallContactButton(
                  text: 'SMS',
                  icon: Icons.sms_rounded,
                  color: _accentOrange,
                  onTap: () => controller.openSMS(contact.phone),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SmallContactButton(
                  text: 'Location',
                  icon: Icons.location_on_rounded,
                  color: _accentGreen,
                  onTap: () =>
                      controller.shareLocationViaWhatsApp(contact.phone),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickCalmCard extends StatelessWidget {
  final bool isDark;

  const _QuickCalmCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      isDark: isDark,
      color: _teal,
      icon: Icons.spa_rounded,
      title: 'Calm Down Now',
      subtitle: 'Use a quick grounding method while help is being contacted.',
      child: Column(
        children: [
          _CalmStep(
            isDark: isDark,
            number: '1',
            text: 'Take one slow breath in for 4 seconds.',
          ),
          _CalmStep(
            isDark: isDark,
            number: '2',
            text: 'Hold gently for 2 seconds.',
          ),
          _CalmStep(
            isDark: isDark,
            number: '3',
            text: 'Breathe out slowly for 6 seconds.',
          ),
          _CalmStep(
            isDark: isDark,
            number: '4',
            text: 'Name 5 things you can see around you.',
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _teal.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _teal.withOpacity(0.25)),
            ),
            child: const Text(
              'You are not alone. Try to stay near people, move away from anything dangerous, and contact someone you trust.',
              style: TextStyle(
                color: _teal,
                fontWeight: FontWeight.w600,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DisclaimerCard extends StatelessWidget {
  final bool isDark;

  const _DisclaimerCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Text(
        'MindCare is not a replacement for emergency services or professional medical care. If there is immediate danger, call local emergency services right away.',
        style: TextStyle(color: _ts(isDark), fontSize: 12, height: 1.5),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final bool isDark;
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  const _SectionCard({
    required this.isDark,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _bc(isDark),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withOpacity(0.28)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(isDark ? 0.12 : 0.07),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: _tp(isDark),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: _ts(isDark),
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white, size: 17),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _OutlineActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _OutlineActionButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: color, size: 16),
        label: Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: color.withOpacity(0.45)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _HelplineTile extends StatelessWidget {
  final bool isDark;
  final String name;
  final String number;
  final String label;
  final Color color;
  final VoidCallback onCall;
  final VoidCallback onWhatsApp;

  const _HelplineTile({
    required this.isDark,
    required this.name,
    required this.number,
    required this.label,
    required this.color,
    required this.onCall,
    required this.onWhatsApp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _bi(isDark),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _bd(isDark)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.14),
            child: Icon(Icons.support_agent_rounded, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: _tp(isDark),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$number • $label',
                  style: TextStyle(color: _ts(isDark), fontSize: 11),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onCall,
            icon: Icon(Icons.call_rounded, color: color),
          ),
          IconButton(
            onPressed: onWhatsApp,
            icon: const FaIcon(
              FontAwesomeIcons.whatsapp,
              color: _accentGreen,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallContactButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _SmallContactButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 13, color: color),
      label: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        side: BorderSide(color: color.withOpacity(0.35)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _CalmStep extends StatelessWidget {
  final bool isDark;
  final String number;
  final String text;

  const _CalmStep({
    required this.isDark,
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: _teal.withOpacity(0.14),
            child: Text(
              number,
              style: const TextStyle(
                color: _teal,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: _ts(isDark), fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool isDark;
  final TextInputType? keyboardType;

  const _DialogTextField({
    required this.controller,
    required this.hint,
    required this.isDark,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: _tp(isDark)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: _tm(isDark)),
        filled: true,
        fillColor: _bi(isDark),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _bd(isDark)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _bd(isDark)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: _teal, width: 1.5),
        ),
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  final double size;
  final Color color;

  const _Glow({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, Colors.transparent]),
        ),
      ),
    );
  }
}
