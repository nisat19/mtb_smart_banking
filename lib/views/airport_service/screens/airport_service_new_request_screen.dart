import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/airport_service/commons/airport_service_commons.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_final.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/airport_service/viewmodels/AirportServiceViewModel.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_selection_widget.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

/*
 * Created on Wed Dec 18 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class AirportServiceNewRequestScreen extends ConsumerStatefulWidget {
  AirportServiceType airportServiceType;
  AirportServiceNewRequestScreen({super.key, required this.airportServiceType});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AirportServiceNewRequestScreenState();
}

class _AirportServiceNewRequestScreenState
    extends ConsumerState<AirportServiceNewRequestScreen>
    implements CardSelectionCallback {
  //RiverPod Variable Decleration for this scope
  final serviceTypeSelectionPosiProvider = StateProvider<int>((ref) {
    return 0;
  });
  String selectedCardNumber = '';
  TextEditingController departureDateController = TextEditingController();
  TextEditingController pickUpTimeController = TextEditingController();
  TextEditingController flightNumberController = TextEditingController();
  TextEditingController flightDateController = TextEditingController();
  TextEditingController flightTimeController = TextEditingController();
  TextEditingController airlinesController = TextEditingController();
  TextEditingController countriesController = TextEditingController();
  TextEditingController vichelController = TextEditingController();
  TextEditingController passengerNumberController = TextEditingController();
  TextEditingController passengerLuggageController = TextEditingController();
  TextEditingController pickupAddressController = TextEditingController();

  //Variables Declerations
  List<DataObject> countries = [];
  List<DataObject> airlines = [];
  List<DataObject> vichels = [];
  final _formKey = GlobalKey<FormState>();
  var isSubitClicked = false;

  List<DataObject> personLuggag = [
    DataObject(id: 1, name: '1', code: '1'),
    DataObject(id: 2, name: '2', code: '2'),
    DataObject(id: 3, name: '3', code: '3'),
    DataObject(id: 4, name: '4', code: '4')
  ];

  @override
  void dispose() {
    departureDateController.dispose();
    pickUpTimeController.dispose();
    flightNumberController.dispose();
    flightDateController.dispose();
    flightTimeController.dispose();
    airlinesController.dispose();
    countriesController.dispose();
    vichelController.dispose();
    passengerNumberController.dispose();
    passengerLuggageController.dispose();
    pickupAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Riverpod Varibale Watch Mode
    final serviceTypeSelectionPosi =
        ref.watch(serviceTypeSelectionPosiProvider);
    //Airport Request Data Provider
    final airportServiceDataProvider =
        ref.watch(airportServiceRequestDataProvider);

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
              extendedAppbar(
                  context,
                  'Airport ${widget.airportServiceType == AirportServiceType.airportPicknDrop ? 'Pick & Drop' : 'Meet & Greet'}',
                  true),
              Expanded(
                child: airportServiceDataProvider.when(data: (data) {
                  if (data.globalResponse!.isValid! && data.data != null) {
                    countries = data.data!.countires ?? [];
                    airlines = data.data!.airlines ?? [];
                    vichels = data.data!.vehicles ?? [];
                    return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Expanded(
                              child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  CardSelectionWidget(
                                      cardSelectionCallback: this,
                                      sourceOrDestination:
                                          SourceOrDestination.destination,
                                      isLoadCardDetails: false,
                                      removePadding: true,
                                      cardFor: widget.airportServiceType ==
                                              AirportServiceType
                                                  .airportPicknDrop
                                          ? 'pick_and_drop'
                                          : 'meet_and_greet'),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  widgetTitle(context, 'Select Service Type'),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Radio<int>(
                                                  value: 0,
                                                  groupValue:
                                                      serviceTypeSelectionPosi,
                                                  onChanged: (int? value) {
                                                    ref
                                                        .read(
                                                            serviceTypeSelectionPosiProvider
                                                                .notifier)
                                                        .state = value!;
                                                  },
                                                ),
                                                Text(
                                                  'Departure',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Radio<int>(
                                                  value: 1,
                                                  groupValue:
                                                      serviceTypeSelectionPosi,
                                                  onChanged: (int? value) {
                                                    ref
                                                        .read(
                                                            serviceTypeSelectionPosiProvider
                                                                .notifier)
                                                        .state = value!;
                                                  },
                                                ),
                                                Text('Arrival',
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  dateSelectionWidget(
                                      context,
                                      departureDateController,
                                      'Date of ${serviceTypeSelectionPosi == 0 ? 'Departure' : 'Arrival'}',
                                      'Select ${serviceTypeSelectionPosi == 0 ? 'Departure' : 'Arrival'} Date'),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  dateSelectionWidget(
                                      context,
                                      pickUpTimeController,
                                      widget.airportServiceType ==
                                              AirportServiceType
                                                  .airportMeetnGreet
                                          ? 'Reporting Time'
                                          : 'Time of Pickup',
                                      widget.airportServiceType ==
                                              AirportServiceType
                                                  .airportMeetnGreet
                                          ? 'Select Reporting Time'
                                          : 'Select Pickup Time',
                                      isDate: false),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  textFieldWidget(
                                      context,
                                      flightNumberController,
                                      'Flight Number',
                                      'Enter Flight Number',
                                      null),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  dateSelectionWidget(
                                      context,
                                      flightDateController,
                                      'Flight Date',
                                      'Select Flight Date'),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  dateSelectionWidget(
                                      context,
                                      flightTimeController,
                                      'Flight Time',
                                      'Select Flight Time',
                                      isDate: false),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  textFieldWidget(context, airlinesController,
                                      'Select Airlines', 'Select Airlines', () {
                                    showBottomSheetWithSearch(
                                        context, airlines, 'Airline');
                                  }, isReadOnly: true, isTailArrow: true),
                                  Visibility(
                                    visible: widget.airportServiceType ==
                                        AirportServiceType.airportPicknDrop,
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        textFieldWidget(
                                            context,
                                            countriesController,
                                            'Select Country',
                                            'Select Country', () {
                                          showBottomSheetWithSearch(
                                              context, countries, 'Country');
                                        }, isReadOnly: true, isTailArrow: true),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  textFieldWidget(
                                      context,
                                      passengerNumberController,
                                      'Number of Person',
                                      'Number of Person', () {
                                    showBottomSheetWithSearch(
                                        context, personLuggag, 'Person',
                                        isSearchEnable: false);
                                  }, isReadOnly: true, isTailArrow: true),
                                  Visibility(
                                    visible: widget.airportServiceType ==
                                        AirportServiceType.airportMeetnGreet,
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        textFieldWidget(
                                            context,
                                            passengerLuggageController,
                                            input: TextInputType.number,
                                            limitToTwoDigits: true,
                                            'Number of Luggage',
                                            'Number of Luggage',
                                            //     () {
                                            //   showBottomSheetWithSearch(
                                            //       context, personLuggag, 'Luggage',
                                            //       isSearchEnable: false);
                                            // },
                                            null,
                                            isReadOnly: false,
                                            isTailArrow: false),
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: widget.airportServiceType ==
                                        AirportServiceType.airportPicknDrop,
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        textFieldWidget(
                                            context,
                                            vichelController,
                                            'Select Vehicle',
                                            'Select Vehicle', () {
                                          showBottomSheetWithSearch(
                                              context, vichels, 'Vehicle');
                                        }, isReadOnly: true, isTailArrow: true),
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: widget.airportServiceType ==
                                        AirportServiceType.airportPicknDrop,
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        textFieldWidget(
                                            context,
                                            pickupAddressController,
                                            'Pickup Address',
                                            'Enter Pickup Address',
                                            null),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    padding: const EdgeInsets.all(16.0),
                                    child: Center(
                                        child: Text(
                                      'This service is currently available only Dhaka Metro',
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    )),
                                  )
                                ],
                              ),
                            ),
                          )),
                          CustomButton(
                            onPressed: () {
                              isSubitClicked = true;
                              if (_formKey.currentState!.validate()) {
                                selectedCardNumber.isEmpty
                                    ? AppHelper.showSnackbar(
                                        context, 'Select Card')
                                    : processData();
                              }
                            },
                            text: S.of(context).submit,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary,
                          ),
                        ],
                      ),
                    );
                  } else {
                    return noDataFoundWidget(
                        context, data.globalResponse!.executionMessage!);
                  }
                }, error: (error, stacktrace) {
                  return noDataFoundWidget(context, error.toString());
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                }),
              ),
            ],
          )),
    );
  }

  Container textFieldWidget(
    BuildContext context,
    TextEditingController controller,
    String hint,
    String label,
    VoidCallback? callback, {
    TextInputType input = TextInputType.text, // Default value
    bool isReadOnly = false,
    bool isTailArrow = false,
    bool limitToTwoDigits = false, // New optional parameter
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      child: FormFieldStyle(
        label: label,
        hint: hint,
        controller: controller,
        readOnly: isReadOnly,
        contentPadding: 8,
        inputFormatters: limitToTwoDigits
            ? [
                FilteringTextInputFormatter.digitsOnly, // Allow only digits
                LengthLimitingTextInputFormatter(2), // Limit input to 2 digits
              ]
            : null, // No restrictions if limitToTwoDigits is false
        validator: (input) {
          if (input!.isEmpty) {
            return S.of(context).fieldShouldNotBeEmpty;
          } else {
            return null;
          }
        },
        onTap: callback,
        suffixIcon: isTailArrow
            ? Icon(
                Icons.arrow_drop_down,
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary,
              )
            : null,
        textInputType: input, // Uses the default value if not explicitly passed
      ),
    );
  }

  // Container textFieldWidget(
  //   BuildContext context,
  //   TextEditingController controller,
  //   String hint,
  //   String label,
  //   VoidCallback? callback, {
  //   TextInputType input = TextInputType.text, // Default value
  //   bool isReadOnly = false,
  //   bool isTailArrow = false,
  // }) {
  //   return Container(
  //     padding: const EdgeInsets.symmetric(vertical: 8.0),
  //     decoration: CustomStyle.of(context).getCBoxdecortion(),
  //     child: FormFieldStyle(
  //       label: label,
  //       hint: hint,
  //       controller: controller,
  //       readOnly: isReadOnly,
  //       contentPadding: 0,
  //       validator: (input) {
  //         if (input!.isEmpty) {
  //           return S.of(context).fieldShouldNotBeEmpty;
  //         } else {
  //           return null;
  //         }
  //       },
  //       onTap: callback,
  //       suffixIcon: isTailArrow ? const Icon(Icons.arrow_drop_down) : null,
  //       textInputType: input, // Uses the default value if not explicitly passed
  //     ),
  //   );
  // }

  Container dateSelectionWidget(BuildContext context,
      TextEditingController controller, String hintText, String labelText,
      {bool isDate = true}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      child: FormFieldStyle(
        label: hintText,
        hint: labelText,
        contentPadding: 8,
        controller: controller,
        validator: (input) {
          if (input!.isEmpty) {
            return S.of(context).fieldShouldNotBeEmpty;
          } else {
            return null;
          }
        },
        textInputType: TextInputType.datetime,
        readOnly: true,
        suffixIcon: Icon(
          isDate ? Icons.calendar_month : Icons.access_time,
          color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
              Theme.of(context).colorScheme.primary,
        ),
        onTap: () async {
          isDate
              ? selectDate(context, controller)
              : selectTime(context, controller);
        },
      ),
    );
  }

  //Select Date
  Future<String?> selectDate(
      BuildContext context, TextEditingController controller) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(hours: 48)),
      firstDate: DateTime.now().add(const Duration(hours: 48)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            primaryColor: Theme.of(context).colorScheme.primary,
            colorScheme: ColorScheme.light(
                primary: Theme.of(context).colorScheme.primary),
            buttonTheme:
                const ButtonThemeData(textTheme: ButtonTextTheme.primary),
          ),
          child: child ?? const Text(""),
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate =
          DateFormat('dd-MM-yyyy', "en_US").format(pickedDate);
      controller.text = formattedDate;
      isSubitClicked ? _formKey.currentState!.validate() : null;
      return formattedDate;
    } else {
      showCustomSnackBar(context, S.of(context).noDatePicked);
      return null;
    }
  }

  //select Time
  Future<String?> selectTime(
      BuildContext context, TextEditingController controller) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            primaryColor: Theme.of(context).colorScheme.primary,
            colorScheme: ColorScheme.light(
                primary: Theme.of(context).colorScheme.primary),
            buttonTheme:
                const ButtonThemeData(textTheme: ButtonTextTheme.primary),
          ),
          child: child ?? const Text(""),
        );
      },
    );

    if (pickedTime != null) {
      // Format the time to a string
      // 12:00 AM DateFormat('hh:mm a', "en_US")
      final now = DateTime.now();
      final formattedTime = DateFormat('HH:mm', "en_US").format(
        DateTime(
          now.year,
          now.month,
          now.day,
          pickedTime.hour,
          pickedTime.minute,
        ),
      );

      controller.text = formattedTime;
      isSubitClicked ? _formKey.currentState!.validate() : null;
      return formattedTime;
    } else {
      showCustomSnackBar(context, 'No Time Picked');
      return null;
    }
  }

  //select country bottomsheet
  void showBottomSheetWithSearch(
      BuildContext context, List<DataObject> dataObjects, String title,
      {bool isSearchEnable = true}) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return ProviderScope(
              overrides: [
                dataProvider.overrideWithValue(dataObjects),
                filteredListProvider.overrideWith(
                  (_) => DataNotifier(dataObjects),
                ),
              ],
              child: BottomSheetWithSearch(
                title: title,
                isSearchEnable: isSearchEnable,
              ));
        }).then((selectedItem) {
      if (selectedItem != null) {
        title == 'Airline'
            ? airlinesController.text = selectedItem.name
            : title == 'Country'
                ? countriesController.text = selectedItem.name
                : title == 'Person'
                    ? passengerNumberController.text = selectedItem.name
                    : title == 'Luggage'
                        ? passengerLuggageController.text = selectedItem.name
                        : vichelController.text = selectedItem.name;
      }
      isSubitClicked ? _formKey.currentState!.validate() : null;
    });

    // showModalBottomSheet<DataObject>(
    //   context: context,
    //   isScrollControlled: true,
    //   builder: (context) {
    //     return ProviderScope(
    //       parent: container,
    //       child: DraggableScrollableSheet(
    //         expand: false,
    //         maxChildSize: 0.9,
    //         minChildSize: 0.5,
    //         builder: (context, scrollController) {
    //           return const BottomSheetWithSearch();
    //         },
    //       ),
    //     );
    //   },
    // ).then((selectedItem) {
    //   if (selectedItem != null) {
    //     print('Selected Item: ${selectedItem.name}');
    //   }
    // });
  }

  void processData() {
    AirportServiceRequestFinalData requestFinalData =
        AirportServiceRequestFinalData(
      cardNo: selectedCardNumber,
      departureDate: departureDateController.text,
      pickupTime: pickUpTimeController.text,
      flightNo: flightNumberController.text,
      airline: airlinesController.text,
      country: countriesController.text,
      totalPerson: passengerNumberController.text,
      totalLuggage: passengerLuggageController.text.isEmpty
          ? '0'
          : passengerLuggageController.text,
      vehicleType: vichelController.text,
      pickupAddress: pickupAddressController.text,
      flightDate: flightDateController.text,
      flightTime: flightTimeController.text,
      arrivalOrDeparatureDate: departureDateController.text,
      arrivalOrDeparatureTime: flightTimeController.text,
      reportingDate: departureDateController.text,
      reportingTime: pickUpTimeController.text,
      serviceType: ref.read(serviceTypeSelectionPosiProvider) == 0 ? 'D' : 'A',
    );

    log(ref.read(serviceTypeSelectionPosiProvider) == 0 ? 'D' : 'A');
    log(requestFinalData.toJson().toString());

    //Navigate to Next Screen
    Navigator.of(context)
        .pushNamed('/AirportServiceUploadTicketScreen', arguments: {
      Tuple2(widget.airportServiceType, requestFinalData),
    });
  }

  @override
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index) async {
    selectedCardNumber = await selectedAccdNumber.decrypted();
  }

  @override
  void onPaymentSelected(String paymentStandard) {}
}
