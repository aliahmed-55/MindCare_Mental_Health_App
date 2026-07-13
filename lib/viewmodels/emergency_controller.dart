import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mindcare_chatbot/constants/emergency_constants.dart';
import 'package:mindcare_chatbot/models/emergency_contact_model.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyController extends GetxController {
  final box = GetStorage();

  var isLoading = false.obs;
  var isSharingLocation = false.obs;
  var isSharingWhatsApp = false.obs;

  var userContacts = <EmergencyContact>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUserContacts();
  }

  void loadUserContacts() {
    final stored = box.read('emergency_contacts');

    if (stored is List) {
      userContacts.value = stored
          .map((e) => EmergencyContact.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } else {
      userContacts.clear();
    }
  }

  void saveUserContacts() {
    box.write(
      'emergency_contacts',
      userContacts.map((c) => c.toJson()).toList(),
    );
  }

  void addContact(String name, String phone, {String? relationship}) {
    if (name.trim().isEmpty || phone.trim().isEmpty) {
      Get.snackbar(
        'Missing Details',
        'Please enter contact name and phone number',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final newContact = EmergencyContact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      phone: phone.trim(),
      relationship: relationship?.trim(),
    );

    userContacts.add(newContact);
    saveUserContacts();

    Get.snackbar(
      'Contact Added',
      'Trusted contact saved successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void updateContact(
    String id,
    String name,
    String phone, {
    String? relationship,
  }) {
    final index = userContacts.indexWhere((c) => c.id == id);

    if (index == -1) return;

    userContacts[index] = EmergencyContact(
      id: id,
      name: name.trim(),
      phone: phone.trim(),
      relationship: relationship?.trim(),
    );

    userContacts.refresh();
    saveUserContacts();
  }

  void deleteContact(String id) {
    userContacts.removeWhere((c) => c.id == id);
    saveUserContacts();

    Get.snackbar(
      'Deleted',
      'Trusted contact removed',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> callNumber(String number) async {
    try {
      isLoading.value = true;

      final uri = Uri.parse('tel:$number');

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        Get.snackbar(
          'Error',
          'Could not open phone dialer',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not place call',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> openSMS(String number, {String? message}) async {
    try {
      final uri = Uri.parse(
        'sms:$number?body=${Uri.encodeComponent(message ?? EmergencyConstants.emergencyMessage)}',
      );

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        Get.snackbar(
          'Error',
          'Could not open messaging app',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not open SMS',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  String formatPakistanNumber(String phoneNumber) {
    String formatted = phoneNumber.replaceAll(RegExp(r'\s+|-'), '');

    if (formatted.startsWith('+')) return formatted;

    if (formatted.startsWith('03')) {
      return '+92${formatted.substring(1)}';
    }

    if (formatted.startsWith('3')) {
      return '+92$formatted';
    }

    return formatted;
  }

  Future<void> shareViaWhatsApp(String phoneNumber, String message) async {
    try {
      isSharingWhatsApp.value = true;

      final formattedNumber = formatPakistanNumber(phoneNumber);

      final whatsappUri = Uri.parse(
        'whatsapp://send?phone=$formattedNumber&text=${Uri.encodeComponent(message)}',
      );

      final webUri = Uri.parse(
        'https://wa.me/${formattedNumber.replaceAll('+', '')}?text=${Uri.encodeComponent(message)}',
      );

      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri);
      } else if (await canLaunchUrl(webUri)) {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar(
          'WhatsApp Not Available',
          'Please install WhatsApp or try SMS/call.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not open WhatsApp',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSharingWhatsApp.value = false;
    }
  }

  Future<String?> getCurrentLocationUrl() async {
    try {
      isSharingLocation.value = true;

      final status = await Permission.location.request();

      if (!status.isGranted) {
        Get.snackbar(
          'Permission Needed',
          'Location permission is required to share your location',
          snackPosition: SnackPosition.BOTTOM,
        );
        return null;
      }

      final isEnabled = await Geolocator.isLocationServiceEnabled();

      if (!isEnabled) {
        Get.defaultDialog(
          title: 'Location Disabled',
          middleText: 'Please enable location services to share your location.',
          textConfirm: 'Open Settings',
          textCancel: 'Cancel',
          onConfirm: () async {
            Get.back();
            await Geolocator.openLocationSettings();
          },
        );
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 12),
      );

      return 'https://maps.google.com/?q=${position.latitude},${position.longitude}';
    } catch (e) {
      Get.snackbar(
        'Location Error',
        'Could not get your current location',
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } finally {
      isSharingLocation.value = false;
    }
  }

  Future<void> shareLocationViaSMS(String number) async {
    final locationUrl = await getCurrentLocationUrl();

    if (locationUrl == null) return;

    final message = '${EmergencyConstants.locationMessage} $locationUrl';

    await openSMS(number, message: message);
  }

  Future<void> shareLocationViaWhatsApp(String number) async {
    final locationUrl = await getCurrentLocationUrl();

    if (locationUrl == null) return;

    final message = '${EmergencyConstants.locationMessage} $locationUrl';

    await shareViaWhatsApp(number, message);
  }

  Future<void> shareLocationWithAnyTrustedContact() async {
    if (userContacts.isEmpty) {
      Get.snackbar(
        'No Trusted Contacts',
        'Please add a trusted contact first.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.defaultDialog(
      title: 'Share Location',
      content: SizedBox(
        height: 260,
        width: double.maxFinite,
        child: ListView.builder(
          itemCount: userContacts.length,
          itemBuilder: (context, index) {
            final contact = userContacts[index];

            return ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.person_rounded, color: Colors.white),
              ),
              title: Text(contact.name),
              subtitle: Text(contact.phone),
              trailing: const FaIcon(
                FontAwesomeIcons.whatsapp,
                color: Colors.green,
                size: 20,
              ),
              onTap: () {
                Get.back();
                shareLocationViaWhatsApp(contact.phone);
              },
            );
          },
        ),
      ),
    );
  }

  void showCrisisSupportDialog({String? detectedText}) {
    if (Get.isDialogOpen == true) return;

    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF111827),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red, size: 24),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Urgent Support',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        content: const Text(
          'It sounds like you may need urgent support. You are not alone. Would you like to open Emergency Support or call Rescue 1122?',
          style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Continue',
              style: TextStyle(color: Colors.white70),
            ),
          ),
          TextButton.icon(
            onPressed: () {
              Get.back();
              callNumber('1122');
            },
            icon: const Icon(Icons.call_rounded, color: Colors.red),
            label: const Text('Call 1122', style: TextStyle(color: Colors.red)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Get.back();

              // Agar tumhare routes mein /emergency registered hai to ye use karo
              Get.toNamed('/emergency');

              // Agar route error de to upar wali line comment karo
              // aur ye direct screen navigation use karo:
              // Get.to(() => EmergencySupportScreen());
            },
            child: const Text('Open Support'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  bool containsHarmfulMessage(String text) {
    final t = text.toLowerCase().trim();

    final harmfulPatterns = [
      // English direct self harm
      'suicide',
      'kill myself',
      'end my life',
      'i want to die',
      'want to die',
      'i do not want to live',
      'i dont want to live',
      'i cannot live',
      'can not live',
      'hurt myself',
      'harm myself',
      'self harm',
      'cut myself',
      'hang myself',
      'poison myself',
      'overdose',
      'take my life',
      'finish my life',

      // English urgent danger/support
      'i feel unsafe',
      'feeling unsafe',
      'i am unsafe',
      'i need help',
      'need urgent help',
      'emergency help',
      'i am in danger',
      'i feel in danger',
      'someone will hurt me',
      'i might hurt myself',
      'i may hurt myself',
      'i am not safe',
      'not safe',
      'please help me',
      'urgent support',

      // Roman Urdu self harm / crisis
      'mar jana',
      'marna chahta',
      'marna chahti',
      'marna chahta hoon',
      'marna chahti hoon',
      'khud ko maar',
      'khudkushi',
      'khud kushi',
      'zinda nahi rehna',
      'jeena nahi chahta',
      'jeena nahi chahti',
      'jeena nahi chahta hoon',
      'jeena nahi chahti hoon',
      'apni jaan',
      'jaan dena',
      'mujhe help chahiye',
      'mujhe madad chahiye',
      'mujhe bachao',
      'main safe nahi hoon',
      'mai safe nahi hoon',
      'me safe nahi hoon',
      'mujhe khatra hai',
      'bohat zyada masla hai',
    ];

    return harmfulPatterns.any((pattern) => t.contains(pattern));
  }

  bool handleTextSafetyCheck(String text) {
    if (containsHarmfulMessage(text)) {
      showCrisisSupportDialog(detectedText: text);
      return true;
    }

    return false;
  }
}
