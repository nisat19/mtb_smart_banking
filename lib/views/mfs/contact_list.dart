import 'dart:io';
import 'dart:typed_data';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final selectedPhoneNumberProvider = StateProvider<String?>((ref) => null);

final selecteContact = StateProvider<String>((ref) => 'Select Contact');
final selectedContactName = StateProvider<String>((ref) => '');
final selectedContactPositionInt = StateProvider((ref) => -1);
final selectedContactPostion = StateProvider<int>((ref) => -1);

class ContactList extends ConsumerStatefulWidget {
  ContactSelectionCallbacks contactSelectionCallbacks;
  List<Contact> storedContactListiOS;
  List<Contact> storedContactListAndroid;

  ContactList(
      {super.key,
      required this.contactSelectionCallbacks,
      required this.storedContactListiOS,
      required this.storedContactListAndroid});

  @override
  ConsumerState<ContactList> createState() => _ContactListState();
}

class _ContactListState extends ConsumerState<ContactList>
    implements ContactSelectedRowCallbacks {
  late Future<List<Contact>> _futureContacts;
  final TextEditingController _searchController = TextEditingController();
  String? selectedPhoneNumber;
  final FocusNode _focusNode = FocusNode();
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      _futureContacts = Future.value(widget.storedContactListAndroid);
    } else {
      _futureContacts = Future.value(widget.storedContactListiOS);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
          Colors.white,
      child: FutureBuilder<List<Contact>>(
          future: _futureContacts,
          builder: (context, AsyncSnapshot<List<Contact>> snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(S.of(context).failed_load_info),
              );
            } else if (!snapshot.hasData) {
              return builderLoader(MediaQuery.of(context).size.height,
                  MediaQuery.of(context).size.width);
            } else {
              return buildContactList(snapshot.data!);
            }
          }),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Widget buildContactList(List<Contact> contacts) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 1.2,
      child: Column(
        children: [
          Container(
            // color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
            //       Colors.white,
            width: double.infinity,
            //decoration: BoxDecoration(color: Colors.grey),
            decoration:
                BoxDecoration(color: Theme.of(context).colorScheme.primary),
            padding: const EdgeInsets.all(8.0),
            alignment: Alignment.center,

            child: Text(
              'Contact List',
              style: textBody.copyWith(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ),
          Container(
            color: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              //height: MediaQuery.of(context).size.height / 1.2,
              child: TextField(
                focusNode: _focusNode,
                controller: _searchController,
                onChanged: (text) {
                  // Do something with the typed text
                  //print('Typed Text one: $text');
                  // String query1 = _searchController.text.trim();
                  // print('Typed Text two is: $query1');
                  String query = text.trim();
                  Future<List<Contact>> data = fetchContacts(query: query);
                  setState(() {
                    _futureContacts = data;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search Contacts',
                  hintStyle: TextStyle(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context)
                            .colorScheme
                            .primary, // Change color as needed
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.search,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                    onPressed: () {
                      String query = _searchController.text.trim();
                      Future<List<Contact>> data = fetchContacts(query: query);
                      setState(() {
                        _futureContacts = data;
                      });
                    },
                  ),
                ),
                onEditingComplete: () {
                  // Handle keyboard return action
                  String query = _searchController.text.trim();
                  Future<List<Contact>> data = fetchContacts(query: query);
                  setState(() {
                    _futureContacts = data;
                  });
                },
                onSubmitted: (_) {
                  // Dismiss the keyboard when "Done" button is pressed
                  _focusNode.unfocus();
                },
              ),
            ),
          ),
          Expanded(
            child: contacts.isEmpty
                ? const Center(
                    child: Text("Contact not available"),
                  )
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: contacts.length, //snapshot.data.length,
                    itemBuilder: (context, index) {
                      // String contactId = contacts[index].id;
                      // Uint8List? imgData = await FastContacts.getContactImage(contactId);
                      return ExpansionTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.secondary,
                          radius: 20,
                          child: const Icon(
                            FontAwesomeIcons.user,
                            color: Colors.white,
                          ),
                        ),
                        // title: Text(z[index].name),
                        title: Text(
                          contacts[index].displayName.isNotEmpty
                              ? contacts[index].displayName
                              : "Not available.",
                          style: textBody.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        children: [
                          for (Phone phoneNumber in contacts[index].phones)
                            PhoneNumberTile(
                              phoneNumber: phoneNumber.number,
                              customerName: contacts[index].displayName,
                              contactSelectedRowCallbacks: this,
                            ),
                        ],
                      );
                    }),
          ),
        ],
      ),
    );
  }

  List<String> separateAndAddToArray(String concatenatedNumbers) {
    // Split the input string based on commas
    List<String> separated = concatenatedNumbers.split(',');

    return separated;
  }

//String contactName, String contactNumber
  @override
  void onContactRowSelection(String contactNumber, String contactname) {
    // TODO: implement onContactRowSelection

    widget.contactSelectionCallbacks
        .onContactSelection(contactname, contactNumber);
  }

  Future<List<Contact>> fetchContacts({String? query}) async {
    if (Platform.isAndroid) {
      if (query == null) {
        contacts = widget.storedContactListAndroid;
      } else {
        contacts = await filterContactsForAndroid(query);
      }
    } else {
      if (query == null) {
        contacts = widget.storedContactListiOS;
      } else {
        contacts = await filterContactsForiOS(query);
      }
    }

    return contacts;
  }

  Future<List<Contact>> filterContactsForiOS(String query) async {
    final List<Contact> filteredContacts =
        widget.storedContactListiOS.where((contact) {
      final String displayName = contact.displayName.toLowerCase();

      return displayName.contains(query.toLowerCase());
    }).toList();

    return filteredContacts;
  }

  Future<List<Contact>> filterContactsForAndroid(String query) async {
    final List<Contact> filteredContacts =
        widget.storedContactListAndroid.where((contact) {
      final String displayName = contact.displayName.toLowerCase();

      return displayName.contains(query.toLowerCase());
    }).toList();

    return filteredContacts;
  }
}

mixin ContactSelectionCallbacks {
  void onContactSelection(String contactname, String contactNumber) {}
}

class ContactObject {
  final String name;
  final List<String> phoneNumbers;

  ContactObject({required this.name, required this.phoneNumbers});
}

class PhoneNumberTile extends StatefulWidget {
  final String phoneNumber;
  final String customerName;
  final ContactSelectedRowCallbacks contactSelectedRowCallbacks;

  const PhoneNumberTile(
      {super.key,
      required this.phoneNumber,
      required this.customerName,
      required this.contactSelectedRowCallbacks});

  @override
  _PhoneNumberTileState createState() => _PhoneNumberTileState();
}

class _PhoneNumberTileState extends State<PhoneNumberTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(widget.phoneNumber,
              style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
              )),
          onTap: () {
            widget.contactSelectedRowCallbacks.onContactRowSelection(
                widget.phoneNumber, widget.customerName); //phoneNumber
            //handlePhoneTap(widget.customerName, widget.phoneNumber);
            Navigator.pop(context);
          },
        ),
        Container(
          height: 1, // Adjust the height as needed
          color: Colors.grey, // Change the color as needed
        ),
      ],
    );
  }
  /* void handlePhoneTap(String contactName, String phoneNumber) {
    // Perform action on phone number tap
    print('nadia akbar tumpa is here');
    print('Tapped on phone number $phoneNumber for contact $contactName');
    // You can replace this with your desired logic
    //Navigator.pop(context);
    
  } */
}

mixin ContactSelectedRowCallbacks {
  void onContactRowSelection(String contactNumber, String contactname) {}
}
