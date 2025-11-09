import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/last_topup_response.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/operator_connection_type_selection.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/operator_selection.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/view_model/mobile_recharge_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tuple/tuple.dart';

String appSignature = "";

class MobileContactsScreen extends ConsumerStatefulWidget {
  const MobileContactsScreen({super.key});
  @override
  ConsumerState<MobileContactsScreen> createState() => _MobileContactsScreen();
}

class _MobileContactsScreen extends ConsumerState<MobileContactsScreen>
    implements
        ContactSelectionCallbacks,
        OperatorSelectionCallbacks,
        OperatorTypeSelectionCallbacks {
  late OverlayEntry loader;
  String searchQuery = '';
  TextEditingController searchController = TextEditingController();

  bool isGrantedForiOS = false;
  bool isGrantedForAndroid = false;
  String operatorName = "";
  String operatorNameId = "";
  String selectedMobileNumber = '';
  String selectedContactName = '';
  String operatorImagePath = '';
  List<Contact> allContacts = [];
  List<LastTopUpData> lastTopUpList = [];
  List<Contact> deviceContacts = [];
  List<Contact> filteredContacts = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }

    fetchContacts();
    loadDeviceContactsData();
    searchController.addListener(() {
      filterContacts();
    });
  }

  void fetchContacts() async {
    List<LastTopUpData> topUpList = [];
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }

    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    LastTopupResponse data = await ref.watch(lastTopUpInfoListProvider.future);
    AppHelper.hideLoader(loader);

    if (data.data != null) {
      topUpList = data.data!;
      // print('nadia top up list is: $topUpList');
      setState(() {
        lastTopUpList = data.data!;
      });
    } else if (data.globalResponse != null &&
        data.globalResponse!.isValid == false) {
      showCustomSnackBar(context, data.globalResponse!.message ?? "",
          isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  Future<void> loadDeviceContactsData() async {
    if (Platform.isIOS) {
      deviceContacts = await fetchContactsiOS();
      if (isGrantedForiOS) {
        setState(() {
          allContacts = deviceContacts;
          filteredContacts = deviceContacts;
        });
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return const AlertDialog(
                content: Text('Not getting contact permission'),
              );
            });
      }
    } else {
      deviceContacts = await fetchContactsAndroid();

      if (isGrantedForAndroid) {
        setState(() {
          allContacts = deviceContacts;
          filteredContacts = deviceContacts;
        });
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return const AlertDialog(
                content: Text('Not getting contact permission'),
              );
            });
      }
    }
  }

  Future<List<Contact>> fetchContactsAndroid() async {
    List<Contact> contacts = [];
    if (Platform.isAndroid) {
      isGrantedForAndroid = await Permission.contacts.status.isGranted;
      if (!isGrantedForAndroid) {
        isGrantedForAndroid = await Permission.contacts.request().isGranted;
      }
      if (isGrantedForAndroid) {
        contacts = await FastContacts.getAllContacts();
        // Filter out contacts without phone numbers
        contacts = contacts
            .where((contact) =>
                contact.phones.isNotEmpty && contact.displayName.isNotEmpty)
            .toList();
        // Sort contacts alphabetically by display name
        contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
      }
    }
    return contacts;
  }

  Future<List<Contact>> fetchContactsiOS() async {
    List<Contact> contacts = [];
    var result = await AppHelper.platform
        .invokeMethod('checkContactPermission', {'data': ''});
    final data = jsonDecode(result);
    if (data.length < 1) {
      debugPrint('data length');
      isGrantedForiOS = false;
    } else {
      isGrantedForiOS = true;
    }
    for (var i = 0; i < data.length; i++) {
      var dataObj = data[i];
      var phoneNumbers = dataObj['phones'];

      if (phoneNumbers.length > 0 && dataObj['displayName'].isNotEmpty) {
        List<Phone> phones = [];
        for (var j = 0; j < phoneNumbers.length; j++) {
          var phoneObj = Phone(number: phoneNumbers[j], label: '');
          phones.add(phoneObj);
        }
        var contact = Contact(
            id: '',
            phones: phones,
            emails: const [],
            structuredName: StructuredName(
                // displayName: '${dataObj['displayName']} >>> ${phones.length}',
                displayName: dataObj['displayName'],
                namePrefix: dataObj['displayName'],
                givenName: dataObj['displayName'],
                middleName: dataObj['displayName'],
                familyName: dataObj['displayName'],
                nameSuffix: dataObj['displayName']),
            organization: null);
        contacts.add(contact);
      }
    }
    // Sort contacts alphabetically by display name
    contacts.sort((a, b) => a.displayName.compareTo(b.displayName));
    return contacts;
  }
/*
  void showPhoneNumberDialog(Contact contact) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.black, // Set the overall dialog background color to black
        title: Container(
          color: Colors.black, // Title background color
          padding: const EdgeInsets.all(8.0),
          child: Text(
            contact.displayName,
            style: const TextStyle(color: Colors.white), // Title text color
          ),
        ),
        content: Container(
          color: Colors.black, // Content background color
          child: SingleChildScrollView(
            child: ListBody(
              children: contact.phones.map((number) {
                return ListTile(
                  title: Text(
                    number.number,
                    style: const TextStyle(color: Colors.white), // Phone numbers text color
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    selectedMobileNumber = number.number;
                    selectedContactName = contact.displayName;
                    AppHelper.of(context)
                        .showOperatorSelectionBottomSheet(this);
                  },
                );
              }).toList(),
            ),
          ),
        ),
      );
    },
  );
}
*/

  void showPhoneNumberDialog(Contact contact) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          title: Text(contact.displayName,
              style:  textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,)),
          content: SingleChildScrollView(
            child: ListBody(
              children: contact.phones.map((number) {
                return ListTile(
                  title: Text(number.number),
                  onTap: () {
                    Navigator.pop(context);
                    selectedMobileNumber = number.number;
                    selectedContactName = contact.displayName;
                    AppHelper.of(context)
                        .showOperatorSelectionBottomSheet(this);
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  // Filter contacts based on the search query
  void filterContacts() {
    String query = searchQuery.toLowerCase();

    setState(() {
      filteredContacts = allContacts.where((contact) {
        // Search by name
        bool matchesName = contact.displayName.toLowerCase().contains(query);

        // Search by single or multiple phone numbers
        bool matchesPhoneNumber = contact.phones.any(
          (number) => number.number.contains(query),
        );

        return matchesName || matchesPhoneNumber;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).mobile_recharge, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search bar with arrow button
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: TextField(
                              onChanged: (value) {
                                setState(() {
                                  searchQuery = value;
                                });
                              },
                              controller: searchController,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 20),
                                hintText: 'Search Name or Number...',
                                hintStyle:
                                    textBody.copyWith(color: Colors.grey),
                                border: InputBorder
                                    .none, // Removes the default border
                                suffixIcon: const Padding(
                                  padding: EdgeInsets.only(right: 10.0),
                                  child: Icon(Icons.search, color: Colors.grey),
                                ), // Search icon inside the search bar
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                            width:
                                10), // Adds space between the search bar and the arrow button
                        Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary, // Button background color
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(
                                    0, 3), // creates a shadow effect
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_forward,
                                color: Colors.white), // Arrow icon color
                            onPressed: () {
                              if (searchQuery == "" ||
                                  searchQuery.contains(RegExp(r'[A-Za-z]')) ||
                                  searchQuery.length <= 10) {
                                showCustomSnackBar(context,
                                    "Please enter mobile number to proceed",
                                    isWarning: true);
                              } else {
                                selectedMobileNumber = searchQuery;
                                selectedContactName = searchQuery;
                                AppHelper.of(context)
                                    .showOperatorSelectionBottomSheet(this);
                              }
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Recent Contacts List
                    if (lastTopUpList.isNotEmpty) ...[
                      Text('Recent Contacts',
                          style:
                              textBody.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Expanded(
                        flex: 1,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: lastTopUpList.length,
                          itemBuilder: (context, index) {
                            LastTopUpData recentContact = lastTopUpList[index];
                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor:
                                    Theme.of(context).colorScheme.secondary,
                                radius: 20,
                                child: const Icon(
                                  FontAwesomeIcons.user,
                                  color: Colors.white,
                                ),
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    recentContact.name!,
                                    style: textBodyBold,
                                  ),
                                  Text(
                                    recentContact.mobileNo!,
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ),
                                ],
                              ),
                              onTap: () {
                                selectedMobileNumber = recentContact.mobileNo!;
                                selectedContactName = recentContact.name!;
                                AppHelper.of(context)
                                    .showOperatorSelectionBottomSheet(this);
                              },
                            );
                          },
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // All Contacts List
                    Text('All Contacts',
                        style: textBody.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Expanded(
                      flex: 2,
                      child: deviceContacts.isEmpty && allContacts.isEmpty
                          ? SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppHelper.of(context).emptyView(),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                   Text(
                                    "Contact not available",
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  )
                                ],
                              ),
                            )
                          : ListView.separated(
                              padding: EdgeInsets.zero,
                              itemCount: filteredContacts.length,
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return CustomDivider(
                                    dividerColor: Colors.grey.shade300,
                                    horizontalPadding: 8.0);
                              },
                              itemBuilder: (context, index) {
                                Contact singleData = filteredContacts[index];
                                // Filtering contacts based on search query

                                return Row(
                                  children: [
                                    Expanded(
                                      child: ListTile(
                                        leading: CircleAvatar(
                                          backgroundColor: Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                          radius: 20,
                                          child: const Icon(
                                            FontAwesomeIcons.user,
                                            color: Colors.white,
                                          ),
                                        ),
                                        // title: Text(z[index].name),
                                        title: Text(
                                          filteredContacts[index]
                                                  .displayName
                                                  .isNotEmpty
                                              ? filteredContacts[index]
                                                  .displayName
                                              : "Not available",
                                          style: textBodyBold,
                                        ),
                                        subtitle: Text(
                                          singleData.phones.isNotEmpty
                                              ? singleData.phones.first.number
                                              : '${singleData.phones.length} saved numbers',
                                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        ),
                                        onTap: () {
                                          if (singleData.phones.length > 1) {
                                            // Show dialog if there are multiple numbers
                                            showPhoneNumberDialog(singleData);
                                          } else {
                                            // Perform an action with the first number
                                            selectedMobileNumber =
                                                singleData.phones.first.number;
                                            selectedContactName =
                                                singleData.displayName;
                                            AppHelper.of(context)
                                                .showOperatorSelectionBottomSheet(
                                                    this);
                                          }
                                        },
                                      ),
                                    ),
                                    if (singleData.phones.length > 1)
                                       Icon(FontAwesomeIcons.angleRight, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary)
                                  ],
                                );
                              }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection
    selectedContactName = contactname;
    selectedMobileNumber = contactNumber;
  }

  @override
  void onOperatorSelection(
      String operatorname, String operatorId, String imagePath) {
    // TODO: implement onOperatorSelection

    Navigator.of(context).pop();
    operatorName = operatorname;
    operatorNameId = operatorId;
    operatorImagePath = imagePath;

    AppHelper.of(context)
        .showOperatorTypeSelectionBottomSheet(this, operatorname);
  }

  @override
  void onOperatorTypeSelection(String operatorType, String operatorTypeCode) {
    // TODO: implement onOperatorTypeSelection
    Navigator.of(context).pop();
    Navigator.of(context).pushNamed('/MobileRecharge',
        arguments: Tuple6(operatorName, operatorNameId, operatorType,
            selectedContactName, selectedMobileNumber, operatorImagePath));
  }
}

Future<void> getSignature() async {
  String signature = await AppHelper.appsSignatureCode();
  appSignature = signature;
}
