import 'package:flutter/material.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() =>
      _BusinessProfileScreenState();
}

class _BusinessProfileScreenState
    extends State<BusinessProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final businessNameController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final websiteController =
      TextEditingController();

  final addressController =
      TextEditingController();

  final facebookController =
      TextEditingController();

  final youtubeController =
      TextEditingController();

  final instagramController =
      TextEditingController();

  final whatsappController =
      TextEditingController();

  final linkedinController =
      TextEditingController();

  @override
  void dispose() {
    businessNameController.dispose();
    descriptionController.dispose();
    phoneController.dispose();
    emailController.dispose();
    websiteController.dispose();
    addressController.dispose();
    facebookController.dispose();
    youtubeController.dispose();
    instagramController.dispose();
    whatsappController.dispose();
    linkedinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Business Profile',
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(
              right: 12,
            ),
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.purple
                  .withOpacity(.15),
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Text(
              '🟣 Mode 3',
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(16),
          child: Column(
            children: [

              /// Logo
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor:
                          theme.colorScheme
                              .surfaceContainerHighest,
                      child: const Icon(
                        Icons.business,
                        size: 50,
                      ),
                    ),

                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: InkWell(
                        onTap: () {
                          /// Pick Logo
                        },
                        child: CircleAvatar(
                          radius: 16,
                          child: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: theme
                                .colorScheme
                                .onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              _sectionTitle(
                context,
                'Business Information',
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller:
                    businessNameController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Business Name',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    descriptionController,
                maxLines: 4,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Business Description',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              _sectionTitle(
                context,
                'Contact Information',
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: phoneController,
                keyboardType:
                    TextInputType.phone,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Phone Number',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: emailController,
                keyboardType:
                    TextInputType.emailAddress,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Email Address',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    websiteController,
                decoration:
                    const InputDecoration(
                  labelText: 'Website',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    addressController,
                maxLines: 3,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Business Address',
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              _sectionTitle(
                context,
                'Google Map',
              ),

              const SizedBox(height: 10),

              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                  border: Border.all(
                    color: theme
                        .dividerColor,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Google Map Preview',
                  ),
                ),
              ),

              const SizedBox(height: 20),

              _sectionTitle(
                context,
                'Social Media',
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller:
                    facebookController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Facebook',
                  prefixIcon: Icon(
                    Icons.facebook,
                  ),
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    youtubeController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'YouTube',
                  prefixIcon: Icon(
                    Icons.play_circle,
                  ),
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    instagramController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Instagram',
                  prefixIcon: Icon(
                    Icons.camera_alt,
                  ),
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    whatsappController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'WhatsApp',
                  prefixIcon:
                      Icon(Icons.chat),
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller:
                    linkedinController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'LinkedIn',
                  prefixIcon:
                      Icon(Icons.work),
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {

                    if (_formKey
                        .currentState!
                        .validate()) {
                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Business Profile Saved',
                          ),
                        ),
                      );
                    }
                  },
                  icon: const Icon(
                    Icons.save,
                  ),
                  label: const Text(
                    'Save Profile',
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 50,
                child:
                    OutlinedButton.icon(
                  onPressed: () {

                    /// Generate Business QR
                  },
                  icon: const Icon(
                    Icons.qr_code,
                  ),
                  label: const Text(
                    'Generate QR',
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(
    BuildContext context,
    String title,
  ) {
    return Align(
      alignment:
          Alignment.centerLeft,
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(
              fontWeight:
                  FontWeight.bold,
            ),
      ),
    );
  }
}