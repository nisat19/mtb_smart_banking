package com.mtb.mobilebanking;

import android.content.Context;
import android.content.SharedPreferences;

public class PrefHelper {

    private static PrefHelper prefHelper;
    private final SharedPreferences mPrefs;

    private final String PREF_SHOULD_SHOW_ACTIVATION_SCREEN = "PREF_SHOULD_SHOW_ACTIVATION_SCREEN";
    private final String PREF_IS_LOGOUT_ON_SCREEN_LOCK = "PREF_IS_LOGOUT_ON_SCREEN_LOCK";
    private final String PREF_IS_LOGOUT_ON_APP_SWITCH = "PREF_IS_LOGOUT_ON_APP_SWITCH";
    private final String PREF_IS_TOUCH_ID_ENABLED = "PREF_IS_TOUCH_ID_ENABLED";
    private final String PREF_IS_DEVICE_UNIQUE_ID = "PREF_IS_DEVICE_UNIQUE_ID";
    private final String PREF_IS_UNION_PAY_CARD_ACTIVATED = "PREF_IS_UNION_PAY_CARD_ACTIVATED";
    private final String FCM_TOKEN = "FCM_TOKEN";
    private final String PREF_IS_USER_READ_ONLY = "PREF_IS_USER_READ_ONLY";
    private final String PREF_HAS_USER_EMAIL = "PREF_HAS_USER_EMAIL";
    private final String PREF_SHOW_SETTING_DIALOG = "PREF_SHOW_SETTING_DIALOG";


    private PrefHelper(Context context) {
        mPrefs = context.getSharedPreferences("mtb_pref", Context.MODE_PRIVATE);
    }

    public static PrefHelper getInstance(Context context) {
        if (prefHelper == null) {
            return new PrefHelper(context);
        } else {
            return prefHelper;
        }
    }

    public void prefSetShouldShowActivationScreen(boolean shouldShow) {
        mPrefs.edit().putBoolean(PREF_SHOULD_SHOW_ACTIVATION_SCREEN, shouldShow).apply();
    }

    public boolean prefGetShouldShowActivationScreen() {
        return mPrefs.getBoolean(PREF_SHOULD_SHOW_ACTIVATION_SCREEN, true);
    }

    public void prefSetIsLogoutOnScreenLock(boolean status) {
        mPrefs.edit().putBoolean(PREF_IS_LOGOUT_ON_SCREEN_LOCK, status).apply();
    }

    public boolean prefGetIsLogoutOnScreenLock() {
        return mPrefs.getBoolean(PREF_IS_LOGOUT_ON_SCREEN_LOCK, false);
    }


    public void prefSetIsLogoutOnAppSwitch(boolean status) {
        mPrefs.edit().putBoolean(PREF_IS_LOGOUT_ON_APP_SWITCH, status).apply();
    }

    public boolean prefGetIsLogoutOnAppSwitch() {
        return mPrefs.getBoolean(PREF_IS_LOGOUT_ON_APP_SWITCH, false);
    }
    //new

    public void prefSetIsTouchIdEnabled(boolean status) {
        mPrefs.edit().putBoolean(PREF_IS_TOUCH_ID_ENABLED, status).apply();
    }


    public boolean prefGetIsTouchIdEnabled() {
        return mPrefs.getBoolean(PREF_IS_TOUCH_ID_ENABLED, false);
    }

    public void prefSetIsDeviceUniqueId(String devId) {
        mPrefs.edit().putString(PREF_IS_DEVICE_UNIQUE_ID,devId).apply();
    }

    public String prefGetIsDeviceUniqueId() {
        return mPrefs.getString(PREF_IS_DEVICE_UNIQUE_ID, "");
    }
    //new

    public void prefSetIsUnionPayCardActivated(boolean status) {
        mPrefs.edit().putBoolean(PREF_IS_UNION_PAY_CARD_ACTIVATED, status).apply();
    }

    public boolean prefGetIsUnionPayCardActivated() {
        return mPrefs.getBoolean(PREF_IS_UNION_PAY_CARD_ACTIVATED, false);
    }

    //FCM Token
    public void prefSetFcmToken(String fcmToken){
        mPrefs.edit().putString(FCM_TOKEN,fcmToken).apply();
    }

    public String prefGetScmToken(){
        return mPrefs.getString(FCM_TOKEN,"");
    }

    public void setPREF_IS_USER_READ_ONLY(boolean status) {
        mPrefs.edit().putBoolean(PREF_IS_USER_READ_ONLY, status).apply();
    }

    public boolean getPREF_IS_USER_READ_ONLY() {
        return mPrefs.getBoolean(PREF_IS_USER_READ_ONLY, false);
    }

    public void setPREF_HAS_USER_EMAIL(boolean status) {
        mPrefs.edit().putBoolean(PREF_HAS_USER_EMAIL, status).apply();
    }

    public boolean getPREF_HAS_USER_EMAIL() {
        return mPrefs.getBoolean(PREF_HAS_USER_EMAIL, false);
    }

    public void setPREF_SHOW_SETTING_DIALOG(boolean status) {
        mPrefs.edit().putBoolean(PREF_SHOW_SETTING_DIALOG, status).apply();
    }
    public boolean getPREF_SHOW_SETTING_DIALOG() {
        return mPrefs.getBoolean(PREF_SHOW_SETTING_DIALOG, false);
    }
}
