import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/card_status_change.dart';
import 'package:mtb_smart_banking/views/history/models/history_item.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:tuple/tuple.dart';

class DashboardItem {
  String name;
  String image;
  String route;
  String serviceType;
  List<TransferTypeResponseData>? items;
  IconData? iconData;
  dynamic contentName;
  DashboardItem({
    required this.name,
    required this.image,
    required this.route,
    required this.serviceType,
    this.items,
    this.iconData,
    this.contentName,
  });
}

class DashboardItemFormat {
  String title;
  List<DashboardItem> data;
  DashboardItemFormat({required this.title, required this.data});
}

List<DashboardItemFormat> dashboardData = [
  DashboardItemFormat(title: 'Header', data: [
    DashboardItem(
      image: "assets/svg/ic_mtb_transfer.svg",
      name: "MTB Transfer",
      route: '',
      serviceType: "INTERNAL",
      items: [
        TransferTypeResponseData(
            name: "Own Account\nor Card",
            image: "assets/svg/ic_own_account.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/OwnAccountCardTransfer"),
        TransferTypeResponseData(
          name: "Other Account\n or Card",
          image: "assets/svg/ic_other_account.svg",
          serviceType: "INTERNAL",
          serviceUrl: "/OtherMTBAccountCardTransfer",
        ),
        TransferTypeResponseData(
          name: "",
          image: "",
          serviceType: "",
          serviceUrl: "",
        )
      ],
    ),
    DashboardItem(
      name: "MFS Transfer",
      image: "assets/svg/ic_mfs_transfer.svg",
      route: '/MFSTransfer',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
        image: "assets/svg/ic_own_card_payment.svg",
        name: "Card Payment",
        route: '',
        serviceType: "POPUP",
        items: [
          TransferTypeResponseData(
              name: "Own Card",
              image: "assets/svg/ic_card_payment.svg",
              serviceType: "INTERNAL",
              serviceUrl: "/OwnCardBillPaymentScreen",
              contentName: null),
          TransferTypeResponseData(
            name: "MTB Card",
            image: "assets/svg/ic_other_card_payment.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/MtbCardBillPaymentScreen",
          ),
          TransferTypeResponseData(
            name: "Other Bank Card",
            image: "assets/svg/ic_other_bank_card_payment.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/OtherBankCardBillPaymentScreen",
          )
        ]),
  ]),
  DashboardItemFormat(title: 'Accounts', data: [
    DashboardItem(
        image: "assets/svg/ic_accounts.svg",
        name: "Accounts",
        route: '/AccountListScreen',
        serviceType: "INTERNAL"),
    DashboardItem(
      image: "assets/svg/ic_mtb_transfer.svg",
      name: "MTB Transfer",
      route: '/CardListInfo',
      serviceType: "INTERNAL",
      items: [
        TransferTypeResponseData(
            name: "Own Account\nor Card",
            image: "assets/svg/ic_own_account.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/OwnAccountCardTransfer"),
        TransferTypeResponseData(
          name: "Other Account\n or Card",
          image: "assets/svg/ic_other_account.svg",
          serviceType: "INTERNAL",
          serviceUrl: "/OtherMTBAccountCardTransfer",
        ),
        TransferTypeResponseData(
          name: "",
          image: "",
          serviceType: "",
          serviceUrl: "",
        )
      ],
    ),
    DashboardItem(
      name: "Other Bank Transfer",
      image: "assets/svg/ic_other_bank.svg",
      route: '',
      serviceType: "INTERNAL",
      items: [
        TransferTypeResponseData(
          name: "Other Bank",
          image: "assets/svg/ic_other_bank.svg",
          serviceType: "INTERNAL",
          serviceUrl: "/OtherBankTransferScreen",
        ),
        TransferTypeResponseData(
          name: "Binimoy",
          image: "assets/svg/ic_binimoy.svg",
          serviceType: "BINIMOY",
          serviceUrl: "",
          contentName: "binimoyView",
        ),
        TransferTypeResponseData(
          name: "",
          image: "",
          serviceType: "",
          serviceUrl: "",
        )
      ],
    ),
    DashboardItem(
      name: "MFS Transfer",
      image: "assets/svg/ic_mfs_transfer.svg",
      route: '/MFSTransfer',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "Transfer History",
      image: "assets/svg/ic_transfer_history.svg",
      route: '/AccountHistory',
      contentName: HistoryItem(title: "Transfer History", items: [
        "BEFTN",
        "NPSB",
        "RTGS",
        "MTB",
        "MFS",
      ], names: [
        "BEFTN",
        "NPSB",
        "RTGS",
        "MTB",
        "MFS"
      ]),
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "Statement",
      image: "assets/svg/ic_statement.svg",
      serviceType: "INTERNAL",
      route: "/StatementView", // "/LoanCalculatorView", 
      contentName: "ACCOUNT",
    ),
  ]),
  DashboardItemFormat(title: 'Cards', data: [
    DashboardItem(
        name: "Cards",
        image: "assets/svg/ic_cards.svg",
        serviceType: "INTERNAL",
        route: '/CardListInfo'),
    DashboardItem(
        image: "assets/svg/ic_own_card_payment.svg",
        name: "Card Payment",
        route: '',
        serviceType: "POPUP",
        items: [
          TransferTypeResponseData(
              name: "Own Card",
              image: "assets/svg/ic_card_payment.svg",
              serviceType: "INTERNAL",
              serviceUrl: "/OwnCardBillPaymentScreen",
              contentName: null),
          TransferTypeResponseData(
            name: "MTB Card",
            image: "assets/svg/ic_other_card_payment.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/MtbCardBillPaymentScreen",
          ),
          TransferTypeResponseData(
            name: "Other Bank Card",
            image: "assets/svg/ic_other_bank_card_payment.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/OtherBankCardBillPaymentScreen",
          )
        ]),
    DashboardItem(
      name: "Fast Fund\n(Card to A/C)",
      image: "assets/svg/ic_fast_fund.svg",
      serviceType: "INTERNAL",
      route: "/FastFundTransfer",
      contentName: "cardFastFund",
    ),
    DashboardItem(
        name: "Cash By Code",
        image: "assets/svg/ic_cash_by_code.svg",
        serviceType: "INTERNAL",
        route: '/CashByCodeRequest'),
    DashboardItem(
        name: "Virtual Card",
        image: "assets/svg/ic_virtual_card.svg",
        serviceType: "INTERNAL",
        route: "",
        items: [
          TransferTypeResponseData(
            name: "New Virtual Card",
            image: "assets/svg/ic_virtual_card.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/VirtualCardView",
          ),
          TransferTypeResponseData(
            name: "My Virtual Card",
            image: "assets/svg/ic_virtual_card.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/MyVirtualCard",
          ),
          // TransferTypeResponseData(
          //     name: "New Virtual Card",
          //     image: "assets/svg/ic_virtual_card.svg",
          //     serviceType: "ACTION_NATIVE",
          //     serviceUrl: "",
          //     contentName: "newVirtualCard"),
          // TransferTypeResponseData(
          //   name: "My Virtual Card",
          //   image: "assets/svg/ic_virtual_card.svg",
          //   serviceType: "ACTION_NATIVE",
          //   serviceUrl: "",
          //   contentName: "myVirtualCard",
          // ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceType: "",
            serviceUrl: "",
          )
        ]),
    DashboardItem(
        name: "Reward Points",
        image: "assets/svg/ic_reward_point.svg",
        serviceType: "INTERNAL",
        route: '/RewardPointView'),
    DashboardItem(
      name: "Card Limit Setting",
      image: "assets/svg/ic_card_limit.svg",
      serviceType: "INTERNAL",
      route: "/CardLimitUpdateScreen",
    ),
    DashboardItem(
      name: "Card Activation",
      image: "assets/svg/ic_card_activation.svg",
      serviceType: "INTERNAL",
      route: "/CardStatusChangeWidget",
      contentName: CardStatusAction.CARD_ACTIVE,
    ),
    DashboardItem(
        name: "More",
        image: "assets/svg/ic_more.svg",
        route: '',
        serviceType: "POPUP",
        items: [
          TransferTypeResponseData(
            name: "PIN Generation",
            image: "assets/svg/ic_pin_generation.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/CardPinChangeResetScreen",
          ),
          TransferTypeResponseData(
            name: "Card Block",
            image: "assets/svg/ic_card_block.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/CardStatusChangeWidget",
            contentName: CardStatusAction.CARD_BLOCK,
          ),
          TransferTypeResponseData(
            name: "Card Bill History",
            image: "assets/svg/ic_card_bill_history.svg",
            serviceUrl: '/AccountHistory',
            serviceType: "INTERNAL",
            contentName: HistoryItem(title: "Card Bill History", items: [
              "OWN_CARD_PAYMENT",
              "CARD_PAYMENT",
              "CARD_PAYMENT_OTHERBANK"
            ], names: [
              "OWN",
              "MTB",
              "Other Bank"
            ]),
          ),
        ])
  ]),
  DashboardItemFormat(title: 'Products', data: [
    DashboardItem(
      name: "DPS",
      image: "assets/svg/ic_dps.svg",
      route: '/DpsSelectionWidget',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "FDR",
      image: "assets/svg/ic_fdr.svg",
      route: '/FdrSelectionWidget',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
        name: "Loan",
        image: "assets/svg/ic_loan.svg",
        route: 'https://mtbekyc.mutualtrustbank.com/loanapp/Home/OTP?mobileno=',
        serviceType: "INAPP_BROWSE",
        contentName: "eLoan"),
  ]),
  DashboardItemFormat(title: 'Payments', data: [
    DashboardItem(
      image: "assets/svg/ic_mobile_recharge.svg",
      name: "Mobile Recharge",
      route: '/MobileContactsScreen',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
        name: "Utility Payment",
        image: "assets/svg/ic_utility.svg",
        route: '/ServiceInstitute',
        serviceType: "INTERNAL",
        contentName:
            const Tuple3("UTILITY", "Utility Bill Payment", "REGULAR")),
    DashboardItem(
      name: "Insurance",
      image: "assets/svg/ic_insurance.svg",
      route: '/ServiceInstitute',
      serviceType: "INTERNAL",
      contentName:
          const Tuple3("INSURANCE", "Insurance Scheme Payment", "REGULAR"),
    ),
    DashboardItem(
        name: "Tuition Fees",
        image: "assets/svg/ic_tuition_fees.svg",
        route: '/ServiceInstitute',
        serviceType: "INTERNAL",
        contentName: const Tuple3("FEES", "Tuition Fees Payment", "REGULAR")),
    DashboardItem(
        name: "Pension Scheme",
        image: "assets/svg/ic_pension_scheme.svg",
        serviceType: "POPUP",
        route: '',
        items: [
          TransferTypeResponseData(
            name: "Registration",
            image: "assets/svg/ic_pension_registration.svg",
            serviceType: "EXTERNAL",
            serviceUrl: "https://www.upension.gov.bd/Public/Registration",
          ),
          TransferTypeResponseData(
            name: "Payment",
            image: "assets/svg/ic_pension_payment.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/PensionSchemeGetBill",
          ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceType: "",
            serviceUrl: "",
          )
        ]),
    DashboardItem(
        name: "Ticketing",
        image: "assets/svg/ic_ticketing.svg",
        contentName: "SHOHOZ",
        route: '',
        serviceType: "INTERNAL",
        items: [
          TransferTypeResponseData(
            name: "SHOHOZ",
            image: "assets/svg/ic_shohoz.svg",
            // serviceType: "ACTION_NATIVE",
            // serviceUrl: "",
            // contentName: "shohozView",
            serviceUrl: "/MicrositeHistory",
            contentName: const Tuple4(
                "SHOHOZ", "Ticketing", "Purchase New", "Ticketing"),
          ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceType: "",
            serviceUrl: "",
          ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceType: "",
            serviceUrl: "",
          )
        ]),
    DashboardItem(
        name: "OTT",
        image: "assets/svg/ic_ott.svg",
        route: '/ServiceInstitute',
        serviceType: "INTERNAL",
        contentName: const Tuple3("OTT", "OTT", "REGULAR")),
    DashboardItem(
      name: "Payment History",
      image: "assets/svg/ic_payment_history.svg",
      route: '/AccountHistory',
      serviceType: "INTERNAL",
      contentName: HistoryItem(
          title: "Bill Payment History",
          items: ["TOPUP", "UTILITY", "DONATION", "FEES", "INSURANCE"],
          names: ["Topup", "Utility", "Donation", "Fees", "Insurance"]),
    ),
    DashboardItem(
        name: "More",
        image: "assets/svg/ic_more.svg",
        route: '',
        serviceType: "INTERNAL",
        items: [
          TransferTypeResponseData(
            name: "Donation",
            image: "assets/svg/ic_donation.svg",
            serviceType: "INTERNAL",
            serviceUrl: '/DonationInstitute',
            contentName: const Tuple3("DONATION", "DONATION", "DIRECT_PAY"),
          ),
          TransferTypeResponseData(
            name: "Indian VISA",
            image: "assets/svg/ic_indian_visa.svg",
            // serviceType: "ACTION_NATIVE",
            // serviceUrl: "",
            // contentName: "ivacView",
            serviceUrl: "/MicrositeHistory",
            contentName: const Tuple4("iVAC", "Indian VISA Application",
                "Book a Schedule", "Booking"),
          ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceUrl: '',
            serviceType: "",
          )
        ]),
  ]),
  DashboardItemFormat(title: 'Services', data: [
    DashboardItem(
        name: "Beneficiaries",
        image: "assets/svg/ic_beneficiaries.svg",
        route: '',
        serviceType: "INTERNAL",
        items: [
          TransferTypeResponseData(
            name: "Account",
            image: "assets/svg/ic_ac_beneficiaries.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/AccountBeneficiary",
          ),
          TransferTypeResponseData(
            name: "Card",
            image: "assets/svg/ic_card_beneficiaries.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/CardBeneficiary",
          ),
          TransferTypeResponseData(
            name: "MFS & Wallet",
            image: "assets/svg/ic_mfs_beneficiaries.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/MFSBeneficiary",
          ),
        ]),
    DashboardItem(
      name: "Statement",
      image: "assets/svg/ic_statement.svg",
      serviceType: "INTERNAL",
      route: "/StatementView",
      contentName: "ACCOUNT",
    ),
    DashboardItem(
      name: "Airport Pick & Drop",
      image: "assets/svg/ic_pick_drop.svg",
      serviceType: "INTERNAL",
      route: "/PicknDropServiceRequestListScreen",
      contentName: "picknDrop",
    ),
    DashboardItem(
      name: "Airport Meet & Greet",
      image: "assets/svg/ic_meet_greet.svg",
      serviceType: "INTERNAL",
      route: "/MeetnGreetServiceRequestListScreen",
      contentName: "meetnGreet",
    ),
    DashboardItem(
        name: "Certificates",
        image: "assets/svg/ic_certificate.svg",
        serviceType: "INTERNAL",
        route: '',
        items: [
          TransferTypeResponseData(
            name: "Account Tax Deduction",
            image: "assets/svg/ic_tax_deduction.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/TaxDeductionCertificateScreen",
          ),
          TransferTypeResponseData(
            name: "Loan Tax Deduction",
            image: "assets/svg/ic_certificate.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/LoanCertificateDownloadView",
          ),
          TransferTypeResponseData(
            name: "Solvency",
            image: "assets/svg/ic_solvency.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/SolvencyCertificateNewDownloadScreen",
          ),
          TransferTypeResponseData(
            name: "Sanchayapatra",
            image: "assets/svg/ic_sanchayapatra.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/SanchayapatraCertificateDownload",
          ),
        ]),
    DashboardItem(
        name: "Tax Return Ack.",
        image: "assets/svg/ic_tax_return.svg",
        //serviceType: "ACTION_NATIVE",
        serviceType: "INTERNAL",
        route: "/TaxReturnSummary",
        contentName: "TaxReturnSummary"),
    DashboardItem(
      name: "Transaction Limit",
      image: "assets/svg/ic_transaction_limit.svg",
      serviceType: "INTERNAL",
      route: "/Transactionlimitsscreen",
    ),
    DashboardItem(
      name: "Exchange Rate",
      image: "assets/svg/ic_exchange_rate.svg",
      route: '/CurrencyRateView',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
        name: "More",
        image: "assets/svg/ic_more.svg",
        route: '',
        serviceType: "INTERNAL",
        items: [
          TransferTypeResponseData(
              name: "A-Challan",
              image: "assets/svg/ic_a_challan.svg",
              serviceType: "EXTERNAL",
              serviceUrl:
                  'https://ibas.finance.gov.bd/acs/general/sales#/home/dashboard'),
          TransferTypeResponseData(
            name: "Form-C",
            image: "assets/svg/ic_form_c.svg",
            serviceType: "INTERNAL",
            serviceUrl: "/DynamicFormList",
            contentName: const Tuple2('FORM_C', 'Form-C'),
          ),
          TransferTypeResponseData(
            name: "",
            image: "",
            serviceUrl: '',
            serviceType: "",
          )
        ])
  ]),
  DashboardItemFormat(title: 'Cheque Service', data: [
    DashboardItem(
      name: "Cheque Book Request",
      image: "assets/svg/ic_cheque_book_request.svg",
      // serviceType: "ACTION_NATIVE",
      serviceType: "INTERNAL",
      // route: "",
      route: "/ChequebookRequestView",
      contentName: "chequebookRequest",
    ),
    DashboardItem(
      name: "Cheque Book History",
      image: "assets/svg/ic_cheque_book_history.svg",
      //serviceType: "ACTION_NATIVE",
      serviceType: "INTERNAL",
      //route: "",
      route: "/ChequebookHistoryView",
      contentName: "chequebookHistory",
    ),
    DashboardItem(
      name: "Positive Pay",
      image: "assets/svg/ic_positive_pay.svg",
      //serviceType: "ACTION_NATIVE",
      serviceType: "INTERNAL",
      // route: "",
      route: "/PositivePayScreen",
      contentName: "positivePay",
    ),
    DashboardItem(
      image: "assets/svg/ic_inward_cheque.svg",
      name: "Inward Cheque",
      route: '/InWardCheque',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      image: "assets/svg/ic_outward_cheque.svg",
      name: "Outward Cheque",
      route: '/OutWardCheque',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      image: "assets/svg/ic_cheque_stop.svg",
      name: "Stop Cheque",
      route: '/StopChequeScreen',
      serviceType: "INTERNAL",
    ),
  ]),
  DashboardItemFormat(title: 'Suggestion', data: [
    DashboardItem(
      image: "assets/svg/ic_mobile_recharge.svg",
      name: "Mobile Recharge",
      route: '/MobileContactsScreen',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "MFS Transfer",
      image: "assets/svg/ic_mfs_transfer.svg",
      route: '/MFSTransfer',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
        name: "Utility Payment",
        image: "assets/svg/ic_utility.svg",
        route: '/ServiceInstitute',
        serviceType: "INTERNAL",
        contentName:
            const Tuple3("UTILITY", "Utility Bill Payment", "REGULAR")),
    DashboardItem(
      name: "Insurance",
      image: "assets/svg/ic_insurance.svg",
      route: '/ServiceInstitute',
      serviceType: "INTERNAL",
      contentName:
          const Tuple3("INSURANCE", "Insurance Scheme Payment", "REGULAR"),
    ),
    DashboardItem(
        name: "School Fees",
        image: "assets/svg/ic_tuition_fees.svg",
        route: '/ServiceInstitute',
        serviceType: "INTERNAL",
        contentName: const Tuple3("FEES", "School Fees Payment", "REGULAR")),
  ]),
];

List<DashboardItemFormat> exploreData = [
  DashboardItemFormat(
    title: 'Offers & Privilege',
    data: [
      DashboardItem(
        image: "assets/svg/ic_mtb_offer.svg",
        name: "MTB Offers",
        route: 'https://www.mutualtrustbank.com/cards/mtb-delight/',
        serviceType: "EXTERNAL",
      ),
      DashboardItem(
        name: "MTB Privilege",
        image: "assets/svg/ic_mtb_privilege.svg",
        serviceType: "INTERNAL",
        route: "/PriviledgeView",
      ),
      DashboardItem(
          name: "Retail e-Loan",
          image: "assets/svg/e_loan.svg",
          serviceType: "INAPP_BROWSE",
          route:
              'https://mtbekyc.mutualtrustbank.com/loanapp/Home/OTP?mobileno=',
          contentName: "eLoan"),
    ],
  ),
  DashboardItemFormat(
    title: 'Knowledge Point',
    data: [
      DashboardItem(
        image: "assets/svg/ic_mtbiz.svg",
        name: "MTBiz",
        serviceType: "EXTERNAL",
        route: 'https://www.mutualtrustbank.com/mtbiz/',
      ),
      DashboardItem(
        name: "Annual Report",
        image: "assets/svg/ic_annual_report.svg",
        route: 'https://www.mutualtrustbank.com/annual-report/',
        serviceType: "EXTERNAL",
      ),
      DashboardItem(
        name: "Sustainability Report",
        image: "assets/svg/ic_sustainability_report.svg",
        route:
            'https://www.mutualtrustbank.com/sustainable-finance/sustainability-report/',
        serviceType: "EXTERNAL",
      ),
    ],
  ),
  DashboardItemFormat(title: 'Locations', data: [
    DashboardItem(
      image: "assets/svg/ic_atm_location.svg",
      name: "ATM Location",
      route: '/AtmInfoView',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "Branch Location",
      image: "assets/svg/ic_branch_location.svg",
      route: '/BranchInfoView',
      serviceType: "INTERNAL",
    ),
    DashboardItem(
      name: "Agent Banking",
      image: "assets/svg/ic_agent_banking.svg",
      route: '/AgentBankingView',
      serviceType: "INTERNAL",
    ),
  ]),
  DashboardItemFormat(
    title: 'Contact & Support',
    data: [
      DashboardItem(
        image: "assets/svg/ic_support.svg",
        name: "Support",
        route: '/SupportView',
        serviceType: "INTERNAL",
      ),
      // DashboardItem(
      //     name: "Report Issue",
      //     image: "assets/svg/ic_e_card.svg",
      //     route: '',
      //     serviceType: "FEEDBACK",
      //),
      DashboardItem(
          name: "FAQ",
          image: "assets/svg/ic_faq.svg",
          route: 'https://mbank.mutualtrustbank.com/IBAPP/html/faq.html',
          serviceType: "INAPP_BROWSE",
          contentName: "faq"),
      DashboardItem(
        name: "",
        image: "",
        route: '',
        serviceType: "",
      ),
    ],
  ),
];

mixin OnMenuSelectionCallback {
  void onMenuSelected(String type);
}
