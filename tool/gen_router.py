import json
import os

root = os.path.join(os.path.dirname(__file__), "..")
lib = os.path.join(root, "lib")
config_path = os.path.join(os.path.dirname(__file__), "screens_config.json")

with open(config_path, encoding="utf-8") as f:
    screens = json.load(f)

imports = []
routes = []
for s in screens:
    imports.append(
        f"import 'package:rhythmquest/features/{s['feature']}/presentation/screens/{s['file']}.dart';"
    )
    routes.append(
        f"""    GoRoute(
      path: {s['class']}::routePath,
      name: {s['class']}::routeName,
      builder: (context, state) => const {s['class']}(),
    ),"""
    )

content = (
    """import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
"""
    + "\n".join(sorted(set(imports)))
    + """

/// Navigation redirect logic placeholder.
String? authRedirect(BuildContext context, GoRouterState state) {
  // TODO: Read auth state from Riverpod and redirect unauthenticated users.
  return null;
}

/// Application GoRouter configuration.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: SplashScreen.routePath,
    debugLogDiagnostics: true,
    redirect: authRedirect,
    routes: [
"""
    + "\n".join(routes)
    + """
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route not found: ${state.uri}')),
    ),
  );
});
"""
)

path = os.path.join(lib, "core", "router", "app_router.dart")
os.makedirs(os.path.dirname(path), exist_ok=True)
with open(path, "w", encoding="utf-8") as out:
    out.write(content)
print("Wrote", path)
