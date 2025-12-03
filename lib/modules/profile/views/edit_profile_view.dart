import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/l10n/app_localizations.dart';

class EditProfileView extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String profileImg;

  const EditProfileView({
    super.key,
    this.name = "John Doe",
    this.email = "johndoe@email.com",
    this.phone = "+91 9876543210",
    this.profileImg = "",
  });

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  File? pickedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    phoneController = TextEditingController(text: widget.phone);
  }

  final ImagePicker _picker = ImagePicker();

  // ------------------ OPEN CAMERA ------------------
  Future<void> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        pickedImage = File(image.path);
      });
    }
  }

  // ------------------ OPEN GALLERY ------------------
  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        pickedImage = File(image.path);
      });
    }
  }

  // ------------------ SHOW BOTTOM SHEET ------------------
  void showImagePickerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return SizedBox(
          height: 160,
          child: Column(
            children: [
              const SizedBox(height: 15),
              Container(height: 4, width: 40, color: Colors.grey[300]),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Camera
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          pickFromCamera();
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: ThemeConfig.appColorLight,
                          child: const Icon(Icons.camera_alt, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Camera"),
                    ],
                  ),
                  // Gallery
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          pickFromGallery();
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.orange,
                          child: const Icon(Icons.photo, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Gallery"),
                    ],
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ThemeConfig.whiteColor,
      appBar: AppBar(
        backgroundColor: ThemeConfig.whiteColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          t.editProfileTitle,
          style: ThemeConfig.primary20medium,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          children: [
            SizedBox(height: h * 0.02),

            /// ⭐ PROFILE IMAGE
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: pickedImage != null
                        ? FileImage(pickedImage!)
                        : widget.profileImg.isNotEmpty
                            ? NetworkImage(widget.profileImg)
                            : null as ImageProvider?,
                    child: (pickedImage == null && widget.profileImg.isEmpty)
                        ? const Icon(Icons.person, size: 50, color: Colors.grey)
                        : null,
                  ),
                  /// CHANGE PHOTO BUTTON
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: showImagePickerSheet, // <-- OPEN BOTTOM SHEET
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: ThemeConfig.appColorLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          size: 22,
                          color: ThemeConfig.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: h * 0.04),
            /// ⭐ INPUT FIELDS
            _buildInputField(
              title: t.editFullName,
              controller: nameController,
              icon: Icons.person_outline,
            ),
            _buildInputField(
              title: t.editEmail,
              controller: emailController,
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            _buildInputField(
              title: t.editPhoneNumber,
              controller: phoneController,
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: h * 0.04),
            /// ⭐ SAVE BUTTON
            GestureDetector(
              onTap: () {
                _saveChanges(t);
              },
              child: Container(
                height: 55,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ThemeConfig.appColorLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    t.editSaveChanges,
                    style: ThemeConfig.white16medium,
                  ),
                ),
              ),
            ),
            SizedBox(height: h * 0.03),
          ],
        ),
      ),
    );
  }
  // ---------------- REUSABLE INPUT FIELD ----------------
  Widget _buildInputField({
    required String title,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: ThemeConfig.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: title,
          prefixIcon: Icon(icon, color: ThemeConfig.appColorLight),
          border: InputBorder.none,
        ),
      ),
    );
  }
  /// ⭐ SAVE LOGIC
  void _saveChanges(AppLocalizations t) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t.editProfileSuccess),
        backgroundColor: ThemeConfig.appColorLight,
      ),
    );

    Navigator.pop(context);
  }
}
