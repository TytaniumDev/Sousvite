/// The web page [text] names, or null when it isn't one.
///
/// Takes what someone typed or pasted as a recipe's source: surrounding
/// space is trimmed, and a bare address ("seriouseats.com/chili") gets
/// `https://`. Only `http` and `https` links to a named host count, so
/// "1.5" or "notes" is not a link.
Uri? parseWebLink(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return null;
  final hasScheme = _scheme.hasMatch(trimmed);
  if (!hasScheme && trimmed.contains(_space)) return null;
  final link = Uri.tryParse(hasScheme ? trimmed : 'https://$trimmed');
  if (link == null || !const {'http', 'https'}.contains(link.scheme)) {
    return null;
  }
  return _namedHost.hasMatch(link.host) ? link : null;
}

/// The site [link] is on, as people say it: its host without `www.`
/// ("seriouseats.com").
String webLinkSite(Uri link) => link.host.replaceFirst(_www, '');

/// A scheme such as `https:` or `mailto:`. Dots aren't allowed, so the
/// port in `example.com:8080` isn't read as one.
final _scheme = RegExp('^[a-zA-Z][a-zA-Z0-9+-]*:');
final _space = RegExp(r'\s');
final _www = RegExp(r'^www\.');

/// A host whose last label is a word, like `example.com`, not an address
/// like `1.5`.
final _namedHost = RegExp(r'^[^.]+(\.[^.]+)*\.[a-z][a-z0-9-]*[a-z0-9]$');
