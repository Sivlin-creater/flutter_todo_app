Riverpod is a state management library, use providers(data container)
# Flow:
You create a provider (store data)
UI “watches” the provider
When data changes → UI rebuilds automatically

Sqflite is plugin let me use SQLite database, helps store data permanently on the device

flutter create -e todoflutter --platforms=android,ios --org=com.bersyte
# dependency
equatable
flex_color_scheme
flutter_riverpod
font_awesome_flutter
gap
go_router
google_fonts
intl
path
sqflite
flutter_local_notifications

npm install -g firebase-tools
firebase --version
firebase login
dart pub global run flutterfire_cli:flutterfire configure --project=todo-app-1ee6f