import 'package:cntact/core/home/widgets/contact_item_widget.dart';
import 'package:cntact/core/home/widgets/empty_list_widget.dart';
import 'package:cntact/core/models/contact_model.dart';
import 'package:flutter/material.dart';

import '../theme/app_assets.dart';
import '../theme/app_colors.dart';
import 'widgets/add_contact_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'Home-screen';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  void addContact(ContactModel contact) {
    setState(() {
      contacts.add(contact);
    });
  }

  void deleteContact(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Image(
                image: AssetImage(AppAssets.routeTitle),
                height: 40,
              ),
            ),
            Expanded(
              child: contacts.isEmpty
                  ? const EmptyListWidget()
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.62,
                      ),
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        return ContactItemWidget(
                          contact: contacts[index],
                          onDelete: () => deleteContact(index),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 12, right: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (contacts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: FloatingActionButton(
                  heroTag: 'deleteBtn',
                  backgroundColor: AppColors.red,
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  onPressed: () {
                    setState(() {
                      contacts.removeLast();
                    });
                  },
                  child: const Icon(Icons.delete_rounded, color: AppColors.white, size: 28),
                ),
              ),
            if (contacts.length < 6)
              FloatingActionButton(
                heroTag: 'addBtn',
                backgroundColor: AppColors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => AddContactBottomSheet(
                      onAdd: (contact) => addContact(contact),
                    ),
                  );
                },
                child: const Icon(Icons.add_rounded, color: AppColors.darkBlue, size: 36),
              ),
          ],
        ),
      ),
    );
  }
}
