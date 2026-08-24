use tauri::Manager;

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .plugin(tauri_plugin_notification::init())
        .plugin(tauri_plugin_opener::init())
        .setup(|app| {
            #[cfg(desktop)]
            {
                let window = app
                    .get_webview_window("main")
                    .expect("main window not found");

                window
                    .navigate("https://mail.google.com/mail/u/0/".parse().unwrap())
                    .expect("failed to navigate to Gmail");
            }

            Ok(())
        })
        .run(tauri::generate_context!())
        .expect("error while running tauri application");
}
