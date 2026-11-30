### Assignment 7
1. A widget tree is a hierarchical, tree-like structure of nested UI elements (widgets) that defines a user interface's layout, appearance, and behavior. It is the logical representation of all the UIs widgets. 

2. MyApp is a StatelessWidget that acts as the root of my application. MyHomePage is a StatelessWidget that will hold fullname, npm, class, and menu items. Infocard is a StatelessWidget that is a reusable card that shows title and content. ItemCard is a StatelessWidget that acts as a button.

3. MaterialApp is a convenience widget that wraps together everything an app following Material Design needs. It’s the root widget because all of these designs must be accesible by every descendant. Placing it at the root means every screen automatically inherits the same theme, navigation, and configuration.

4.  StatefulWidget is dynamic, it can change its appearance or behavior while the app is running. StatelessWidget is static, its configuration
and appearance never change after being built. 
StatelessWidget is ideal for displaying static information like text, icons, or labels that doesn't depend on user input or data updates.
StatefulWidget is useful for interactive components like forms, sliders, or buttons that respond to user input.

5. BuildContext is a handle to a widget’s location in the widget tree. Each widget gets its own context, which knows its ancestors. It allows a widget look up the tree to find information or services provided by ancestors.

6. Hot reload loads code changes into the VM and re-builds the widget tree, preserving the app state; it doesn’t rerun main() or initState()
Hot restart loads code changes into the VM, and restarts the Flutter app, losing the app state. You need a full restart when for example change app permissions or launcher/app configuration.

AI Disclosure:
I used AI as a learning tool for me to explore about more concepts about flutter and dart that is not covered in the tutorial or slides. For the most part this assignment is mainly copy and pasting from the tutorial. So I was able to do the assignment without using AI. I have zero understanding on what I'm doing do since I am just blindly copy pasting. So I use the AI the explain what the code was doing.


### Assignment 8
1. Navigator.push() puts a new screen on top of the stack, so the previous screen stays underneath and the user can go back to it. 
Navigator.pushReplacement() puts a new screen on top and removes the current one, so there is nothing to go back to. 
Navigator.pop() removes the top screen and reveals the one below it.

Form uses Navigator.push(). So underneath the Form there's the homepage the user can go back to

The Home option in the drawer uses Navigator.pushReplacement() to replace the current form with a new MyHomePage. So no form underneath the homepage

2. Every page is built from the same three pieces: a Scaffold that provides the page frame, an AppBar at the top, and the same LeftDrawer widget in the drawer: slot. Because the drawer is one reusable widget, the Home, Add Project, Add Experience, and Add Achievement options are identical and always available, and every page has the same layout and navigation behavior.

So for the colors I did not make it banner consistent because of design choice. They do share similarities though, like they share the same drawer, white AppBar text, outlined fields and indigo Save button.

3. The form uses a single Column of fields, each wrapped in Padding, so inputs are stacked vertically with consistent spacing.
When the screen is small or the keyboard covers part of it the user is able to scroll so every field and the Save button stay reachable. Without it, Flutter would show the yellow and black overflow error. User can't access everything

4. The GlobalKey FormState is attached to the Form widget and gives the code access to the form's state from outside like the Save button's onPressed. Each TextFormField has a validator function that checks its value and returns an error message if it's invalid, or null if it's valid. When Save is pressed, _formKey.currentState!.validate() runs every validator. If any returns a message, it appears under that field and validate() returns false, so the dialog doesn't open. If all pass, it returns true and the AlertDialog shows the values the user entered.

For example, the form rejects a name made only of spaces (" "), because the validator checks value.trim().isEmpty. It also rejects a URL like abc, because it isn't a valid http or https link. Choosing an input widget or keyboard type alone isn't enough because those only affect how the user types, not what can end up in the field. A URL keyboard still lets the user type or paste any text, a text field accepts spaces, and a user can also leave a field empty. Only the validator checks the actual value against the rules.

AI Disclosure:
I used Claude to help understand Flutter concepts (padding, navigation, widgets), debug errors (a missing return, hot reload errors), review my code against the assignment checklist, and draft suggestions for validators and the shared AppBar.

### Assignment 9
1. fieldRename: FieldRename.snake maps Dart's camelCase (starCount) to Django's snake_case (star_count) automatically.

@JsonKey(includeToJson: false) keeps server-owned fields (id, starCount, isStarred, starredByNames) out of the POST body. Sending them would be redundant since the Django server is already able to calculate it.

Raw maps are untyped (Map<String, dynamic>), so a typo/bug like json['star_cout'] compiles and silently returns null, and the mistake only shows up at runtime in a random widget.

2. build() can run many times, if Future were created in build() there would be unnecessary HTTP request sent everytime build() runs. initState() runs once per screen instance, so the request is sent once.

null doesn't give information/detail on what went wrong. Meanwhile ApiException can give out custom messages that inform the user on what went wrong depending on the HTTP response status code. Example like 401 logs the user out and asks them to log in again, 403 shows "Only the portfolio owner can delete this,"

3. SessionAuthentication stores login state on the server in a session and gives the browser a cookie, which the browser sends automatically. TokenAuthentication has the client log in once at /api/v1/auth/token/, receive a key, and send it as Authorization: Token <key> on each request. 

The mobile app uses tokens because a Flutter app has no browser cookie handling or CSRF flow, and cross-origin cookies are awkward for Flutter Web. SessionAuthentication stays enabled because the Django website still needs it. If it is removed the main website will no longer be working as intended.

4. The build job reuses very_good_workflows to run build_runner, then checks formatting, runs static analysis, and runs tests with coverage. 

The build_apk job depends on it, builds a release APK, and uploads it as the app-release-apk artifact. 

*.g.dart files are gitignored because they're generated from the annotated model classes, so committing them would be redundant, cause merge conflicts, and risk stale code. CI doesn't need them in the repository because both jobs run build_runner to regenerate them before analyzing and building.

### AI Disclosure
I used claude

### How I used it:
I pasted screenshots of the tutorial and assignment steps, including the TODO comments, and asked how to complete them for my own models (Achievement, Experience, Project) instead of the tutorial's sample Project.

I pasted my real files (settings.py, models.py, api_views.py, serializers.py, permissions.py, api_urls.py, and my Flutter screens) so the answers matched my code.
When something broke, I pasted the error message or a screenshot and asked what it meant before changing anything.

I asked "what does this do?" questions about concepts I didn't understand, such as dynamic, positional vs. named constructors, includeToJson, headers, and the .g.dart files.

I asked for feedback on my own edits and had it point out mistakes in code I wrote, such as includeFromJson vs includeToJson and a typo in the Project constructor.

Where the AI was wrong and I had to correct it:

### Where it got wrong, I had to fix it:
It assumed Achievement.flamed_by was a list of integers. The real JSON sends flame_count, is_flamed, and flamed_by_names, and I found this by comparing the model against the actual API response.

It assumed starred_by_names was a list. The serializer returns a comma-separated string.

It suggested a DRF ViewSet and router, but my project uses function-based views.

Conclusion, AI was really helpful in explaining concepts and help learn syntax, but it struggled understanding the full concept of the application. So I had to intervene everytime it made assumptions about the application structure since it doesn't have full access to the project.


[![CI](https://github.com/WilliamJesUI/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/WilliamJesUI/myportofolio_mobile/actions/workflows/main.yaml)

# MyPortfolio Mobile

## Backend
- Django backend repository: https://github.com/WilliamJesUI/myportofolio
- Deployed API: https://william-jesiel-myportofolio.pws.cs.ui.ac.id/api/v1/projects/

## Setup
1. Install Flutter (3.47.9 stable was used) and clone this repository.
2. Install packages:
   `flutter pub get`
3. Generate the JSON serialization code (`*.g.dart` is gitignored):
   `dart run build_runner build --delete-conflicting-outputs`
4. Run the app against the deployed API (Chrome):
   `flutter run -d chrome --dart-define=API_BASE_URL=https://william-jesiel-myportofolio.pws.cs.ui.ac.id`
5. Or run against a local Django server:
   `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000`
   (Android emulator: omit the define; it defaults to `http://10.0.2.2:8000`.)

   