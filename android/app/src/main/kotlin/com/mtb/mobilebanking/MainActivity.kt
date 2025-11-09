package com.mtb.mobilebanking

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.Log
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.security.crypto.EncryptedSharedPreferences
import androidx.security.crypto.MasterKey
import com.google.android.gms.auth.api.phone.SmsRetriever
import com.mtb.mobilebanking.AppSignatureHelper
import com.mtb.stealth.AndroidCypher
import com.yalantis.ucrop.UCrop
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.UnsupportedEncodingException
import java.net.Inet4Address
import java.net.NetworkInterface
import java.net.SocketException
import java.security.InvalidAlgorithmParameterException
import java.security.InvalidKeyException
import java.security.NoSuchAlgorithmException
import java.text.DecimalFormat
import java.util.Calendar
import java.util.Collections
import java.util.Objects.hash
import java.util.UUID
import javax.crypto.BadPaddingException
import javax.crypto.IllegalBlockSizeException
import javax.crypto.NoSuchPaddingException


class MainActivity : FlutterFragmentActivity(), BroadcastCallBack {
    private var result: MethodChannel.Result? = null
    var channel: MethodChannel? = null
    var channelName = "smartbanking.mtb.com/data";
    val AUDIO_REQUEST_CODE: Int = 1003
    val CAMERA_REQUEST_CODE: Int = 1002

    override fun onCreate(savedInstanceState: Bundle?) {
//        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
//            enableEdgeToEdge()
//            window.isNavigationBarContrastEnforced = false
//        }
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)

        channel?.setMethodCallHandler { call, result ->
            this.result = result
            var args = call.arguments as Map<String, String>
            var message = args["message"]

            if (call.method == "showToast") {
                Toast.makeText(this, message, Toast.LENGTH_LONG).show()
            } else if (call.method == "getLoggedInUserName") {
                val userName = getLoggedInUserName()
                print("User Name Is : $userName")
                if (userName != null) {
                    result.success(userName)
                } else {
                    result.error("UNAVAILABLE", "User name not found", null)
                }
            } else if (call.method == "getDeviceIdBiometric") {
                val deviceId = getDeviceIdBio()
                if (deviceId != null) {
                    result.success(deviceId)
                } else {
                    result.error("UNAVAILABLE", "Device ID not found", null)
                }
            } else if (call.method == "getEncrypted") {
                val cypher = AndroidCypher()
                val data = call.argument<String>("data")
                try {
                    val res = cypher.encrypt(data ?: "")
                    result.success(res)
                } catch (e: Exception) {
                    result.success(data)
                }
            } else if (call.method == "getDecrypted") {
                val cypher = AndroidCypher()
                val data = call.argument<String>("data")
                try {
                    val res = cypher.decrypt(data ?: "")
                    result.success(res)
                } catch (e: Exception) {
                    result.success(data)
                }
            } else if (call.method == "getDeviceActivationKey") {
                val cypher = AndroidCypher()
                val data = cypher.encrypt("91583,8582,133612");
                result.success(data)
            } else if (call.method == "getGlobalRequest") {
                try {
                    val cypher = AndroidCypher()
                    val total_time = getTotal_time()
                    result.success(
                        "{\"ChannelId\":\"102\",\"ClientIPAddress\":\"sn6UoUY3b4WTnKKGmzok5g==\",\"EncryptedToken\":\"gYWF59Lg4DUhnV1dddtVb42zZT47kKmJ2R8SH8IjdDcbNovZLBMVuM+oOl1/rgHu\",\"RequestReferenceCode\":\"wX6Ogg/+tjS+8wwsuPZl0GaQMNTvtMzMyEN7OgAlF9M=\",\"SID\":\"UsNV/UZ1i8eYb5XAqUDL7e2JXVNlyH4nAYwwAm0d2lYTgvcPIabTSX2kZ76i8MSb\",\"Version\":\"3\"}"
                    )
                } catch (e: UnsupportedEncodingException) {
                    throw RuntimeException(e)
                } catch (e: InvalidKeyException) {
                    throw RuntimeException(e)
                } catch (e: NoSuchAlgorithmException) {
                    throw RuntimeException(e)
                } catch (e: NoSuchPaddingException) {
                    throw RuntimeException(e)
                } catch (e: InvalidAlgorithmParameterException) {
                    throw RuntimeException(e)
                } catch (e: IllegalBlockSizeException) {
                    throw RuntimeException(e)
                } catch (e: BadPaddingException) {
                    throw RuntimeException(e)
                }
            } else if (call.method.uppercase().equals("LAUNCHURL")) {
                val data = call.argument<String>("data")
                if (data != null && data.isNotEmpty()) {
                    launchURL(data)
                    result.success("Successfully opened in browser");
                } else {
                    result.success("Failed to open in browser");
                }
            } else if (call.method == "deviceActivationKey") {
                result.success("{\"encrToken\":\"cfFDD0zK+OBglUMVOjVUZuhplD5kFP4+WA2Xn/2NuBc=\"}")
            } else if (call.method == "getNIDText") {
                result.success("{\"dob\":\"15-Jul-1994\",\"nid\":\"775 297 5024\"}")
            } else if (call.method == "appsReferenceCode") {
                val cypher = AndroidCypher()
                result.success(getAppSignatures()?.get(0)?.let { cypher.encrypt(it) })
            } else if (call.method.equals("appSignature")) {
                val helper = AppSignatureHelper(this)
                val otpAutoRefCode = helper.appSignatures[0]
                startSMSListener()
                SmsBroadcastReceiver.callBack = this;
//                registerReceiver(responseReceiver, null)
                result.success(otpAutoRefCode)
            } else if (call.method.equals("authSessionID")) {
                result.success("774764C3-54B6-43A1-AD06-B0B6BC954F9F");
            } else if (call.method.equals("getUserName")) {
                result.success("Dashboard User Dashboard User");
            } else if (call.method.equals("authUserID")) {
                result.success("91583");
            } else if (call.method == "resizeImage") {
                val imagePath = call.argument<String>("data")
                imagePath?.let { startUCropActivity(it) }
            } else if (call.method == "getUserReadOnly") {
                result.success(false)
            } else if (call.method == "getHasUserEmail") {
                result.success(false)
            } else if (call.method == "getUserImageLarge") {
                result.success("https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aW1hZ2V8ZW58MHx8MHx8fDA%3D")
            } else if (call.method == "getLocalIpAddress") {
                result.success(getLocalIpAddress())
            } else if (call.method == "checkCameraPermission") {
                if (ContextCompat.checkSelfPermission(
                        this,
                        Manifest.permission.CAMERA
                    ) == PackageManager.PERMISSION_GRANTED
                ) {
                    result.success(true)
                } else {
                    ActivityCompat.requestPermissions(
                        this,
                        arrayOf<String>(Manifest.permission.CAMERA),
                        CAMERA_REQUEST_CODE
                    )
                }
            } else if (call.method == "checkAvatarPermission") {
                if (ContextCompat.checkSelfPermission(
                        this,
                        Manifest.permission.CAMERA
                    ) == PackageManager.PERMISSION_GRANTED
                ) {

                    if (ContextCompat.checkSelfPermission(
                            this,
                            Manifest.permission.RECORD_AUDIO
                        ) == PackageManager.PERMISSION_GRANTED
                    ) {
                        result.success(true)
                    } else {
                        ActivityCompat.requestPermissions(
                            this,
                            arrayOf<String>(Manifest.permission.CAMERA),
                            AUDIO_REQUEST_CODE
                        )
                    }

                } else {
                    ActivityCompat.requestPermissions(
                        this,
                        arrayOf<String>(Manifest.permission.CAMERA),
                        CAMERA_REQUEST_CODE
                    )
                }
            } else if (call.method == "getSecureAndroidID") {
                var uniqueID: String =
                    PrefHelper.getInstance(this).prefGetIsDeviceUniqueId()
                if (uniqueID.isEmpty()) {
                    uniqueID = UUID.randomUUID().toString()
                }
                PrefHelper.getInstance(this).prefSetIsDeviceUniqueId(uniqueID)
                result.success(uniqueID)
            } else if (call.method == "getStoredUserId") {
                val prefs = getSharedPreferences("com.mtb.mobilebanking", MODE_PRIVATE)
                result.success(prefs.getString("loggin_in_username", null))
            } else {
                result.notImplemented()
            }
        }
    }

    //Get Secure UserName by Arifur Rahaman
    private fun getLoggedInUserName(): String? {
        return try {
            // Initialize EncryptedSharedPreferences
            val masterKey = MasterKey.Builder(applicationContext)
                .setKeyScheme(MasterKey.KeyScheme.AES256_GCM)
                .build()

            val sharedPreferences: SharedPreferences = EncryptedSharedPreferences.create(
                applicationContext,
                "secret_shared_prefs",
                masterKey,
                EncryptedSharedPreferences.PrefKeyEncryptionScheme.AES256_SIV,
                EncryptedSharedPreferences.PrefValueEncryptionScheme.AES256_GCM
            )

            // Fetch the username
            sharedPreferences.getString("loggin_in_username", null)
        } catch (e: Exception) {
            e.printStackTrace()
            null
        }
    }

    //Get Old Device Id
    private fun getDeviceIdBio(): String? {
        return try {
            val prefs: SharedPreferences = getSharedPreferences("mtb_pref", MODE_PRIVATE)
            prefs.getString("PREF_IS_DEVICE_UNIQUE_ID", null)
        } catch (e: Exception) {
            print("Old Device ID : $e")
            e.printStackTrace()
            null
        }
    }


    fun getTotal_time(): String? {
        val year = Calendar.getInstance()[Calendar.YEAR]
        val month = Calendar.getInstance()[Calendar.MONTH]
        val date = Calendar.getInstance()[Calendar.DATE]
        val hour = Calendar.getInstance()[Calendar.HOUR]
        val minute = Calendar.getInstance()[Calendar.MINUTE]
        val second = Calendar.getInstance()[Calendar.SECOND]
        val milisecond = Calendar.getInstance()[Calendar.MILLISECOND]
        val formatter = DecimalFormat("00")
        return year.toString() + formatter.format(month.toLong()) + formatter.format(date.toLong()) + formatter.format(
            hour.toLong()
        ) + formatter.format(minute.toLong()) + formatter.format(second.toLong()) + milisecond
    }

    private fun getLocalIpAddress(): String? {
        try {
            val en = NetworkInterface.getNetworkInterfaces()
            while (en.hasMoreElements()) {
                val intf = en.nextElement()
                val enumIpAddr = intf.inetAddresses
                while (enumIpAddr.hasMoreElements()) {
                    val inetAddress = enumIpAddr.nextElement()
                    if (!inetAddress.isLoopbackAddress && inetAddress is Inet4Address) {
                        return inetAddress.getHostAddress()
                    }
                }
            }
        } catch (ex: SocketException) {
            ex.printStackTrace()
        }
        return ""
    }

    fun getAppSignatures(): ArrayList<String>? {
        val appCodes = ArrayList<String>()
        try {
            // Get all package signatures for the current package
            val packageName = packageName
            val packageManager = packageManager
            val signatures = packageManager.getPackageInfo(
                packageName,
                PackageManager.GET_SIGNATURES
            ).signatures

            // For each signature create a compatible hash
            if (signatures != null) {
                for (signature in signatures) {
                    val hash: String = hash(
                        packageName,
                        signature.toCharsString()
                    ).toString()
                    if (hash != null) {
                        appCodes.add(String.format("%s", hash))
                    }
                }
            }
        } catch (e: PackageManager.NameNotFoundException) {
            //Log.e(TAG, "Unable to find package to obtain hash.", e);
        }
        return appCodes
    }

    fun launchURL(url: String) {
        val browserIntent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
        startActivity(browserIntent)
    }

    private fun startUCropActivity(imagePath: String) {
        val options = UCrop.Options().apply {
//            setCompressionQuality(80)
            setFreeStyleCropEnabled(true)
        }
        val sourceUri = Uri.fromFile(File(imagePath))
        val destinationUri = Uri.fromFile(File(cacheDir, "cropped_image.jpg"))

        UCrop.of(sourceUri, destinationUri)
            .withOptions(options)
            .withAspectRatio(1f, 1f)
            .withMaxResultSize(200, 200)
            .start(this)
    }

//    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
//        super.onActivityResult(requestCode, resultCode, data)
//
//        if (requestCode == UCrop.REQUEST_CROP) {
//            print("Result Code : ${UCrop.REQUEST_CROP}")
//            if (resultCode == Activity.RESULT_OK) {
//                val resultUri = UCrop.getOutput(data!!)
//                if (resultUri != null) {
//                    print("Result Path : ${resultUri.path}")
//                    result?.success(resultUri.path) // Use the result object
//                    result = null // Set result to null after use
//                }
//            } else if (resultCode == UCrop.RESULT_ERROR) {
//                val cropError = UCrop.getError(data!!)
//                if (cropError != null) {
//                    print("Result Error : ${cropError.message}")
//                    result?.error("CROP_ERROR", cropError.message, null) // Use the result object
//                    result = null // Set result to null after use
//                }
//            }
//            result = null
//        }
//    }

    fun startSMSListener() {
        val mClient = SmsRetriever.getClient(this)
        val mTask = mClient.startSmsRetriever()
        mTask.addOnSuccessListener {
            Log.d(
                "Hello",
                "onReceive: Success addOnSuccess"
            )
        }
        mTask.addOnFailureListener {
            Log.d(
                "Hello",
                "onReceive: Success OnFailure"
            )
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == CAMERA_REQUEST_CODE) {
            if (grantResults.size > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                result!!.success(true)
            } else {
                result!!.success(false)
            }
        }
    }

    override fun receivedValue(value: String) {
        channel!!.invokeMethod(
            "updateMessage",
            Collections.singletonMap<String, String>("message", value)
        )
    }
}