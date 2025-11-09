//
//  WebServiceUrls.swift
//  MTBSmsBanking
//
//  Created by Nadia Akbar Tumpa on 9/20/17.
//  Updated by Md Arifur Rahaman from 27/12/2020
//  Copyright © 2017 MTB. All rights reserved.
//

import Foundation

let smartBankingServiceBaseUrl = "https://mbank.mutualtrustbank.com/ibweb/IBServices.svc/" //this one was the get service main url
let smartBankingServiceBaseUrlVersion2 = "https://mbank.mutualtrustbank.com/ibwebV2/IBServices.svc/"
let smartBankingOthereBaseUrl = "https://mbank.mutualtrustbank.com/IBMWTCS/"
let coreServiceUrl = "IBMWAcctService/api/v1/accountService/"



//app images server base url
let appImageServerBaseUrl = "https://app.xtragift.com/"


let smartBankingUATLink = "https://mbank.mutualtrustbank.com/ibwebUAT/IBServices.svc/"

let getBranchInfo = "LoadBranchAllInfo_iphone"
let getAtmInfo = "LoadATMAllInfo_iphone"
let getMerchantDiscountCategory = "LoadMTBMerchantCategory_iphone"
let getMerchatFlexipayCategory = "LoadMTBInstaMerchantCategory_iphone"
let getDiscountMerchantListByCatid = "LoadMTBMerchantListAllInfo_iphone?"
let getFlexipayMerchantListByCatid = "LoadMTBInstaMerchantListAllInfo_iphone?"

let getDiscountMerchantDetailsByid = "LoadMTBMerchantDetail_iphone?"
let getFlexipayMerchantDetailsByid = "LoadMTBINstaMerchantDetail_iphone?"
let getAllMerchantCount = "LoadMTBAllMerchantCount_iphone"
let getAllMerchant = "LoadMTBAllMerchant_iphone"
//login
let getSmsBankingActivationPin = "SMSBangkingActivateRequest_iphone?"
let getSmsBankingUpdateActivation = "SMSBangkingUpdateActivation_iphone?"
let getAccountsAfterSucessfullLogin = "SMSBangkingListOfAccounts_iphone?"

let getEncryptionPassword = "24411392003331040" //"1234567891123456" //new realse check
let getSmsBankingAccountWiseTransaction = "SMSBangkingAccountWiseTransaction_iphone?"
//https://mbank.mutualtrustbank.com/IBWebLV/IBServices.svc/
let panelOfferImagesUrl = "JSON/imageslider.json"
let newAddedFeature = "https://uat.mutualtrustbank.com/ibapp/IBServices.svc/GetPanelImages"

//"https://mbank.mutualtrustbank.com/ibwebv5/JSON/imageslider.json"
//account
let getAccountSummary = "accountsummary_iphone?"
let getAccountDetails = "accountdetails_iphone?"
let getAccountTransaction = "GetAccountTransaction"
let saveSmsBankingFireBaseID = "SMSBangkingSaveDeviceId_iphone?"

let  inactiveSmsBankingPushNotification = "SMSBangkingInactivePushNotification_iphone?"

//smart Banking
let getActivationCode = "activationCode_iphone?"
let getSmartBankingActivationApp = "ActivateApplication_iphone?"
let getAllTransferAccount  = "AllTransferAccount_iphone?" //getAllTransferAccount
let getFundTransferHistory = "FundTransferHistory_iphone?"
let getAuthenticateWithActivation = "AuthenticateWithActivation_iphone?"
let biometricLogin = "LogInUser_BioMetricLogIn_IPhone"
let getPinForVerification = "SendSMSPIN_iphone?"
let makeFundTransfer = "SaveFundTransferRequest_iphone?"
let getResendPin = "ReSendSMSPIN_iphone?"
let validateRoutingNo = "EFTValidateRoutingNo_iphone?"
let addBeneficiary = "EFTAddBeneficiary_iphone?"
let loadBeneficiaryList = "EFTLoadBeneficiaryList_iphone?"
let electronicOtherBankFundTransfer = "EFTOtherBankFundTransfer_iphone?"
let electronicFundTransferHistoryOfOtheBank = "EFTOtherBankFundTransferHistory_iphone?"
let getBillerInfo = "BillerAccountInfo_iphone?"
let saveQubeeBill = "SaveQubeeBillPayRequest_iphone?"
let saveBanglalionBill = "SaveBanglalionBillPayRequest_iphone?"
let getDescoBill = "DescobillInfo_iphone?"//"descobillno_iphone?"
let saveDescoBill = "SaveDESCOBillPayRequest_iphone?"
let billCLient = "BillerClient_iphone?"
let getDpdcBill = "dpdcbillinfo_iphone" //"dpdcbillno_iphone?" //eta r use hoi na
let saveDpdcBill = "SaveDPDCBillPayRequest_iphone?"
let addBillerClientInfo = "AddBillerInfo_iphone?"
let getMobileClient = "GetUserMobileOperatorAccount_iphone?"
let getMobileOperatorDetails = "GetMobileOperator_iphone?"
let saveMobileNumberDetails = "Topup_SaveBeneficiaryInformation_iphone"//"SavemobileNumber_iphone?"
let getCardStatementInformtion = "GetCardInfo_iphone" //"LoadCardStatementInfo_iphone?" //"GetCardInfo_iphone"//
let getCardInfo = "GetCardInfo_iphone?"
let cardBillPayment = "savecardbillpayrequest_iphone?"
let cardDetailsTransaction = "LoadCardDetailsInfo_iphone?"
//Old Card details service url ---GetCreditCardDetail---
let cardDetails = "GetCreditCardDetailNew"
let isValidCard = "CreditCard_Validation"
let cardBeneficiaryList = "CreditCard_GetAllBeneficiaryList"
let cardLimitService = "CardStatus_GetCardLimit"
let cardLimitUsdRate = "common/currencyconversionrate"


let accountDetails = "AccountInfo_Detail"
let verifySelfAccount = "SelfAccountAdd_IsValidtoAddAccount"
let verifySelfAccountForRegistration = "RegistrationByAccount_VerifyAccount"
let registrationByAccount = "RegistrationByAccount"
let getChequeEnableAccount = "LoadChequeEnableAccount_iphone?"
let getChequeBookLeaves = "LoadChequeLeafCount_iphone?"
let submitChequeBookRequest = "SubmitCheueBookRequest_iphone?"
let transferRecharge = "TransferFundAndRecharge_iphone?"
let getVirtualCardInfo = "CheckAvailableVirtualCard_iphone?"

let getVirtualCardInfoVersion2 = "CheckAvailableVirtualCard_iphoneV2?"

let getUnionPauMerchatList = "https://mbank.mutualtrustbank.com/ibweb/json/unionpay_merchants.json"
//2020 dpdc
let findDpdcBillInfo = "dpdcbillInfo_iphone"
let getDpdcLocationInfo = "dpdcLocationInfo_iphone"

//SMSBangkingInactivePushNotification_iphone?mobileNo={mobileNo}

//messages

let msg_From = "Please select transfer from."
let msg_To = "Please select transfer to."
let msg_Amount = "Please put amount."
let msg_Reason = "Please enter reason for transferring fund."
let msg_FromToCheck = "Transfer from & to account can't be same."
let msg_BanglalionInvoiceID = "Please put banglalion invoice id."

let msg_NPSBType = "Please select NPSB type."
let msg_NPSBBank = "Please select beneficiary bank."
let msg_NPSBBenName = "Please enter beneficiary name."
let msg_NPSBAccountNumber = "Please enter account number."
let msg_NPSBAccountName = "Please enter beneficiary account name."
let msg_NPSBMobileNum = "Please enter beneficiary mobile number."
let msg_NPSBEmailAdd = "Please enter beneficiary email address."

//notification
//new
let branchSaved = "BranchSaved"
let atmsSaved = "AtmsSaved"
let flexiPaySaved = "FlexiPaySaved"
let discountCategorySaved = "DiscountCategorySaved"

let savedDataFromRemote = "SavedDataFromRemote" //not used
let savedActivationPinNumber = "SavedActivationPinNumber"
//new
let accountInformationFetched = "AccountInformationFetched"
let ibAccountInformationFetched = "InternetBankingAccountInformationFetched"
let panelOfferImagesFetched = "PanelOfferImagesFetched"
let getPushNotification = "GetPushNotification"

let transactionHistoryFetched = "TransactionHistoryFetched"

//NPSB
let npsbTransferHistory = "IBFTTransferFundHistory_iphone"
let checkNPSBAvailableBeneficiaryBank = "CheckAvailableIBFTBenenificiaryBank_iphone"
let addNPSBBeneficiary = "AddIBFTBenenificiary_iphone"
let getNPSBBeneficiary = "GetIBFTBenenificiary_iphone"
let getAvailableNPSBType = "CheckAvailableIBFTBenenificiary_iphone"
let npsbFundTransfer = "IBFTTransferFund_iphone"

//BFTN
let bpftnLoadDistrict = "BEFTN_LoadDistrictList_iphone"
let bpftnLoadBank = "BEFTN_LoadBankList_iphone"
let bftnLoadBankBranch = "BEFTN_LoadBranchList_iphone"
let bftnIsBenAccountAlreadyAdded = "BEFTN_IsBeneficairyAccountAlreadyAdded_iphone"
let bftnSaveBeneficiary = "BEFTN_SaveBeneficiary_iphone"
let bftnLoadBranchRoutingNo = "BEFTN_LoadBranchRoutingNo_iphone"
let bftnLoadBeneficiaryList = "BEFTN_LoadBeneficiaryList_iphone"
let creditCardsList = "GetCreditCardsForTransaction"
let cardToAccountFees = "CardToAccount_GetChargeCalculation"
let ownAccountListForTransfer = "GetMyActiveDestinationAccounts"
let mtbAccountListForTransfer = "GetMyActiveMTBBeneficiaryAccounts"
let bftnDoTransaction = "BEFTN_DoTransaction_iphone"
let bftnTransferHistory = "BEFTN_TransferFundHistory_iphone"

//Bkash
let getbKashBeneficiary = "GetbkashBenenificiary_iphone"
let addbKashBeneficiary = "AddbkashBenenificiary_iphone"
let doTransferFundbKash = "TransferFundbKash_iphone"
let bKashTransferFundHistory = "bKashTransferFundHistory_iphone"

//topup Request
let isTopUpValid = "Topup_IsValidMobile_iphone"
let getPaymentType = "GetPaymentType_iphone"
let getMobileOperator = "GetMobileOperator_iphone"

//mtbBeneficiary while find transfer
let saveBeneficiaryRequest = "SaveBeneficiaryRequest_iphone"

//mastercard account
let masterAccount = "masteraccount_iphone"
let getAvailableBalance = "GetAvailableBalance_iphone"
let sessionOutDone = "SessionOutDone_iphone"

//Verify pin sms
let verifyPinSms = "VerifySMSPIN_iphone" //not used now

//check iOS App version
let checkiOSVersion = "CheckVersion_iphone"

//tcs URL
let tcsBaseUrl = "https://ort.mutualtrustbank.com/IBWEBLV/IBServices.svc/LoadBranchAllInfo_iphone"

//IB self registration
//let  selfRegistrationIsValidDebitCard = "SelfRegistration_IsValidDebitCard" // not used
//let  selfRegistrationIsValidAccount = "SelfRegistration_IsValidAccount" //not used

let selfRegistrationAccountValidation = "SelfRegistration_AccountValidation" //used
let debitCardValidation = "SelfRegistration_DebitCardValidation"
let debitCardPARequest = "SelfRegistration_DebitCardPARequest" //3rd Request

let verifyCardInformation = "VerifyCardInformation"

let creditCardValidation = "SelfRegistration_CreditCardValidation"
let creditCardPARequest = "SelfRegistration_CreditCardPARequest"

let updatePARESValue = "UpdatePARESValue"
let getSelfRegistrationDetail = "GetSelfRegistrationDetail"
let debitCardPARESAuthentication = "SelfRegistration_DebitCardPARESAuthentication"
let creditCardPARESAuthentication = "SelfRegistration_CreditCardPARESAuthentication"
let registrationByDebitCard = "RegistrationByDebitCard"
let registrationByCreditCard = "RegistrationByCreditCard"
let sendOTPBySMS = "SendOTPBySMS"
let sendOTPByEmail = "SendOTPByEmail"
let validateSMSOTP = "ValidateSMSOTP"
let validateEmailOTP = "ValidateEmailOTP"
let isValidRegistrationData = "IsValidRegistrationData"

//self password Reset
let requestForPasswordResetEmailVerification = "RequestForPasswordResetEmailVerification"
let validateEmailOTPForPasswordReset = "ValidateEmailOTPForPasswordReset"
let requestForPasswordResetMobileVerification = "requestForPasswordResetMobileVerification"
let vlidateSMSOTPForPasswordReset = "ValidateSMSOTPForPasswordReset" //not used
let resetUserPassword = "ResetUserPassword" //may be will not be used
let requestForUserPasswordResetValidation = "RequestForUserPasswordResetValidation" //eta call dibo
let validateOTPForForUserPasswordResetValidation = "ValidateOTPForForUserPasswordResetValidation"

//Self credit card add
let addSelfCrCard_VerifiyCardInfo = "AddSelfCrCard_VerifiyCardInfo"
//let selfCrCardAdd_SendVerificationCodeRequest = "SelfCrCardAdd_SendVerificationCodeRequest"
let addSelfCrCard_SendVerificationCode  = "AddSelfCrCard_SendVerificationCode"
let addSelfCrCard_SaveCreditCard = "AddSelfCrCard_SaveCreditCard"

let getAccountStatus = "GetAccountStatus"
let getUserAllAccounts = "GetUserAllAccounts" /*GetUserAllAccountsTemporary"*///"GetUserAllAccounts"

//Mark: MTB Beneficiary New Service Name
let getMtbBeneficiary = "GetUserSelfAndBeneficiaryAccounts"

let getAllMFSBeneficiaryList  = "GetAllMFSBeneficiaryList"
let isValidMFSBeneficiary  = "MFS_IsValidMFSAccount"
let generateMFSOTP = "GenerateOTP"
let mfsAddBeneficiary  = "MFS_AddBeneficiary"
//Insurance
let addInsuranceBeneficiary = "Insurance_AddBeneficiary"
let insuranceBeneficiary = "Insurance_GetAllBeneficiaryList"
let insurancePaymentUrl = "Insurance_FundTransfer"
let insuranceGetDueBill = "Insurance_GetDueBill"
let addSelftAccount = "AddSelfAccount"
let addCardBeneficiary = "CreditCard_AddBeneficiary"
let mtbCardPayment = "CreditCard_SaveOwnBankBillPayment"
let otherCardPayment = "CreditCard_SaveOtherBankBillPayment"
let cardPaymentHistory = "CreditCard_GetBillPaymentHistory"
let insurancePaymentHistory = "Insurance_GetTransactionHistory"
let transferMFSFund = "TransferMFSFund"
let cardToAccountTransfer = "CardToAccount_FundTransfer"
let donationPaymnetUrl = "Donation_FundTransfer"
let donationHistoryUrl = "Donation_GetTransactionHistory"
let giftMerchantistUrl = "Gifts_GetMerchantList"
let giftPaymentUrl = "Gifts_FundTransfer"
let usdRateUrl = "CreditCard_FetchEquivalentBDTAmountOfUSD"

let allDeleteBeneficiary = "All_DeleteBeneficiary"
let getAvailableBalanceforTap = "GetAvailableBalance"
let getTransactionHistoryServices = "GetTransactionHistoryServices"
let getCommonTransactionHistory = "GetTransactionHistory"
let getChequeBookRequestHistory = "ChequeBookRequestHistory_iphone"
let getCreditCardAccountDetail = "GetCreditCardAccountDetail"
let biometricRegistration = "BiometricRegistration"
let getOtpProfile = "GetUserOTPProfile"
let updateOtpProfile = "UserOTPProfileManage"



//card new services
let cardStatusBlockCard = "CardStatus_BlockCard"
let cardLimitChange = "CardStatus_LimitChange"
let generateOTPForCardMobileNo = "GenerateOTPForCardMobileNo"
let cardStatusLoadCardBlockReason = "CardStatus_LoadCardActiveBlockReason"
let cardPINResetChange = "CardPinChangeReset"

let getCardDetailsByStatus = "GetCardDetailsByStatus"
let transactionTypeList = "MTBTransactionTypeList"

//Cash by pull
let inPullGetCashByCode = "InPull_GetCashByCode"
let checkTransactionLimit = "CheckTransactionLimit"

//Collection Services
let collectionDealerInfo = "Dealer_GetDealerInfo"
let collectionAccounts = "Dealer_GetDealerAccountList"
let collectionPaymentUrl = "Dealer_FundTransfer"

//Utility Bill Payment use new IBM Base Url
let utilityBillInfoUrl = "utility/utilityinfo"
let utilityBillPaymentUrl = "utility/utilitypayment"
//new utility end point
let utilityRestBillDetails = "IBMWPAYBILLS/api/paybills/getbill"
let utilityRestBillPayment = "IBMWPAYBILLS/api/paybills/payment"
let utilityBillCancle = "IBMWPAYBILLS/api/paybills/cancelbill"
let ispListUrl = "IBMWPAYBILLS/api/paybills/getIspList"
let merchantOrderHistoryUrl = "IBMWPAYBILLS/api/paybills/getbills"





//Recharge Bundle
let rechargeBundleUrl = "utility/topupbundle"
let recentRechargeListUrl = "utility/lasttopupinfo"




//Cheque Book Services
let chequeBookHistory = "ChequeBookHistory"
let chequeBookLeafDetails = "ChequeBookLeafDetails"
let positivePayUrl = "PositivePay"
let stopChequeRequest = "StopCheque"

let inwardOutwardChequeUrl = "ClearingTxnDetails"
let inwardOutwardChequeImage = "ClearingChequeImage"

//student fees
let feesGetStudentInfo = "Fees_GetStudentInfo"
let feesAddBeneficiary = "Fees_AddBeneficiary"
let feesGetAllBeneficiaryList = "Fees_GetAllBeneficiaryList"
let feesFundTransfer = "Fees_FundTransfer"
let feesGetTransactionHistory = "Fees_GetTransactionHistory"





let mfsTransferHistory = "MFS_GetTransactionHistory"
let msfAmountCharge = "MFS_TransactionValidation"

let qrDetails = "GetQRDetail"
let qrPayment = "QRPayment"
let qrPaymentNewUrl = "ibmwcardservice/CardService/QRPayment"
let qrPaymentMerchantOTPUrl = "IBMWAcctService/api/SendOtpEMIMarchent"

let qrMerchantEMIStatusUrl = "ibmwcardservice/cardService/GetMerchantEMIStatus"

let regexCP = "GetRegularExpressionPassword"
let changePassword = "ChangeUserPassword"

//Desco Dpdc new services
let descoBillPayment = "DESCOBillPayment"
let dpdcBillPayment = "DPDCBillPayment"

//OTP V2
let generateOTPV2 = "GenerateOTPV2"
let generateOTPForCardMobileNoV2 = "GenerateOTPForCardMobileNoV2"

//DPS
let loadLinkAccount = "accountService/loadLinkAccount"
let loadAccountProductInfo = "accountService/loadAccountProductInfo"
let getAccountProductInterestRate = "accountService/getAccountProductInterestRate"//unused
let createAccountProduct = "accountService/createAccountProduct"
let createAdvise = "accountService/createAdvise"
let loadAccountProductInfoV2 = "accountService/loadAccountProductInfoV2"
let getCustomerAndNomineeInfo = "accountService/getCustomerAndNomineeInfo"

//Binimoy
let binimoyUserDetails = "IDTP_GetCustomerDetail"
let idtpCreateUser = "IDTP_CreateUser"
let getIDTPRequestTemplate = "GetIDTPRequestTemplate"
let getBinimoyStatus = "IDTP_IsExistsUser"
let getBinimoyDeviceRegistrationUrl = "IDTP_DeviceRegistration"
let binimoyAddVIDUrl = "IDTP_AddUser"
let binimoyPINResetUrl = "ResetIDTPPin"
let binimoyUserVIDDetailsUrl = "IDTP_GetUserDetail"
let binimoyFeesUrl = "IDTP_GetFee"
let binimoyRTPReceivedList = "IDTP_GetRequestToPay"
let binimoyPINChangeURL = "ChangeIDTPPin"
let binimoyHistoryURL = "GetTransactionHistory"
let binimoyUserProfileURL = "IDTP_GetUserDetail"
let binimoyRTPAcceptRejectURL = "IDTP_AcceptRejectRTP"
let binimoyRTPCreateURL = "IDTP_CreateRTP"
let binimoyProfileURL = "GetIDTPDefaultAccount"
let binimoyAddAccountURL = "SetIDTPDefaultAccount"
let binimoyTransactionNewUrl = "IDTP_DirectPay"
let binimoyAddAccout = "AddIDTPAccount"













//Virtual Card
let getCardType = "ibmwcardservice/cardservice/getCardType"
let getCardPromotion = "ibmwcardservice/cardservice/getCardPromotion"
let getCustomerDetails = "ibmwcardservice/accountService/getCustomerDetails" //old method
let createVirtualCard = "ibmwcardservice/cardservice/createVirtualCard" //new
let activateVirtualCard = "ibmwcardservice/cardservice/activateVirtualCard"
let virtualCardPinSetup = "ibmwcardservice/cardservice/virtualCardPinSetup"
let getVirtualCardList  = "ibmwcardservice/cardservice/getVirtualCard"
let getVirtualCardDetails = "ibmwcardservice/cardservice/getVirtualCardDetails"
let getCustomerDetailsNew = "ibmwcardservice/cardService/getCustomerDetails"

//Card Offer Middleware service
let getCardSummary = "offers/summary"
let getCardMerchants = "offers/merchants"
let getMerchantDetailsUrl = "offers/details"
let getPromotionDetailsUrl = "offers/promo_details"

//New Transaction History Middleware Service
let transactionHistoryUrl = "IBMWReport/api/statement/getstatement"
let downloadFileUrl = "IBMWReport/api/download/getdownload"
let getCardListSummary = "GetCardSummary"
let getCardChargeBalanceUrl = "IBMWCardService/cardService/GetCardServiceCharge"




//New Account List Service
let accountListServiceNew = "IBMWAcctService/api/v1/accountService/GetAccountSummary"

//Beneficiary New Services
//let saveBeneficiaryUrl = "ibmw_beneficiary/api/Beneficiary/SaveBeneficiary"
let saveBeneficiaryUrl = "IBMWBeneficiary/api/Beneficiary/SaveBeneficiary"

//let getBeneficiaryListUrl = "ibmw_beneficiary/api/Beneficiary/GetBeneficiary"
let getBeneficiaryListUrl = "IBMWBeneficiary/api/Beneficiary/GetBeneficiary"
let getMtbBeneficiaryListUrl = "IBMWBeneficiary/api/Beneficiary/GetMTBBeneficiaryWithOwnAccount"

//let deleteBeneficiaryNewUrl = "ibmw_beneficiary/api/Beneficiary/DeleteBeneficiary"
let deleteBeneficiaryNewUrl = "IBMWBeneficiary/api/Beneficiary/DeleteBeneficiary"

//Receipt Download url
let receiptDownloadUrl = "IBMWReport/api/download/getreceipt"
let mbotUrl = "IBMWGuest/api/v1/messenger/mboturl"

let sourceAccountCombo = "IBMWAcctService/api/v1/accountService/SourceAccountCombo"//"accountService/SourceAccountCombo"

//self registration: New Flow
let selfRegVerifyAccount = "IBMWSELFREG/self_onboard/selfRegVerifyAccount"
let validationSmsOTP = "IBMWSELFREG/self_onboard/validateSMSOTP"
let validationEmailOTP = "IBMWSELFREG/self_onboard/validateEMAILOTP"
let registrationSendOtpBySms = "IBMWSELFREG/self_onboard/sendOtpBySms"
let registrationSendOTPByEmail = "IBMWSELFREG/self_onboard/SendOTPByEmail"
let registationValidateUserId = "IBMWSELFREG/self_onboard/validateUserId"
let selfRegistrationByAccount = "IBMWSELFREG/self_onboard/registrationByAccount"
let validationCardInformation = "IBMWSELFREG/self_onboard/verifyCardInformation"

let selfRegistrationByCreditCard = "IBMWSELFREG/self_onboard/registrationByCreditCard"
let selfRegistrationByDebitCard = "IBMWSELFREG/self_onboard/registrationByDebitCard"

//utility change: using cardPayment
let getTransactionSource = "IBMWTXN/api/transaction/getTransactionSource"
let getServiceCharge = "IBMWTXN/api/transaction/serviceCharge"

let ramadanCalendar = "IBMWGuest/api/v1/utility/ramadaninfo"

//Financial Graph Data URL
let monthlyTrnxGraphUrl = "IBMWReport/api/Graph/GetMonthlyTrxGraph"
let monthwiseTranxUrl = "IBMWReport/api/Graph/GetCategorizeTrxGraph"

//Airport Pick And Drop
let airportPickDropStatusUrl = "IBMWGuest/api/additional-service/GeAirportPicknDropSummary"
let airportPickDropInfoUrl = "IBMWGuest/api/additional-service/GetAirportPicknDropInfo"
let addAirportPicknDropUrl = "IBMWGuest/api/additional-service/AddAirportPicknDrop"
let cancelAirportPicknDropUrl = "IBMWGuest/api/additional-service/CancelAirportPicknDrop"

//Airport Meet And Greet
let airportMeetnGreetSummaryUrl = "IBMWGuest/api/additional-service/GetAirportMeetnGreetSummary"
let cancelAirportMeetnGreet = "IBMWGuest/api/additional-service/CancelAirportMeetnGreet"
let addAirportMeetnGreetUrl = "IBMWGuest/api/additional-service/AddAirportMeetnGreet"


let getSanchayapatraSummary = "IBMWGuest/api/additional-service/GetSanchayapatraSummary"
let sanchayapatraDownload = "IBMWReport/api/download/getdownload"

//Tax certificate
let addTaxReturn = "IBMWGuest/api/additional-service/AddTaxReturn"
let getTaxReturnInfo = "IBMWGuest/api/additional-service/GetTaxReturnInfo"
let getTaxReturnSummary = "IBMWGuest/api/additional-service/GetTaxReturnSummary"

//new common otp
let commonSendOtp = "IBMWAcctService/api/SendOtp"
let commonFundTransfer = "IBMWTXN/api/transaction/fundTransfer"






 let USER_API_KEY: [UInt8] = [119, 69, 68, 119, 87, 93]
 let PASS_API_KEY: [UInt8] = [118, 18, 71, 124, 93, 14, 81, 2, 76, 22, 7, 118, 98, 98, 86, 9, 3, 83, 89, 32, 67, 20, 119, 72, 13, 0, 3, 87, 70, 92, 125, 55, 46, 4, 82, 93]
