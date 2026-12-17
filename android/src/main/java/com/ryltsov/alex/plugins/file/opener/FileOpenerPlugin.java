package com.ryltsov.alex.plugins.file.opener;

import android.app.Activity;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import androidx.core.content.FileProvider;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.io.File;

@CapacitorPlugin(name = "FileOpener")
public class FileOpenerPlugin extends Plugin {

    @PluginMethod()
    public void open(PluginCall call) {
        String filePath = call.getString("filePath");
        if (filePath == null || filePath.trim().isEmpty()) {
            call.reject("Must provide a filePath", "2");
            return;
        }
        String contentType = call.getString("contentType");
        boolean openWithDefault = call.getBoolean("openWithDefault", true);

        Activity activity = getActivity();
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) {
            call.reject("No active activity", "1");
            return;
        }

        try {
            Uri uri = Uri.parse(filePath);
            boolean inferType = contentType == null || contentType.trim().isEmpty();
            if (ContentResolver.SCHEME_CONTENT.equals(uri.getScheme())) {
                ContentResolver resolver = activity.getContentResolver();
                try (Cursor cursor = resolver.query(uri, null, null, null, null)) {
                    if (cursor == null || !cursor.moveToFirst()) {
                        call.reject("File not found", "9");
                        return;
                    }
                }
                if (inferType) {
                    contentType = resolver.getType(uri);
                }
            } else {
                String path = filePath.startsWith("/") ? filePath : uri.getPath();
                if (path == null || path.isEmpty()) {
                    call.reject("Invalid file path", "2");
                    return;
                }
                File file = new File(path);
                if (!file.isFile()) {
                    call.reject("File not found", "9");
                    return;
                }
                uri = FileProvider.getUriForFile(activity, activity.getPackageName() + ".file.opener.provider", file);
                if (inferType) {
                    contentType = activity.getContentResolver().getType(uri);
                }
            }

            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(uri, contentType);
            intent.setClipData(ClipData.newRawUri("file", uri));
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            activity.startActivity(openWithDefault ? intent : Intent.createChooser(intent, "Open File in..."));
            call.resolve();
        } catch (android.content.ActivityNotFoundException exception) {
            call.reject("Activity not found: " + exception.getMessage(), "8", exception);
        } catch (Exception exception) {
            call.reject(exception.getLocalizedMessage(), "1", exception);
        }
    }
}
