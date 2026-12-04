(function () {
  // Match the bare resource overview URL, e.g. /repositories/2/resources/47
  // Exclude anything with a trailing path segment (tabs, anchors, etc.)
  var match = window.location.pathname.match(
    /^\/repositories\/(\d+)\/resources\/(\d+)\/?$/,
  );

  if (match) {
    var repoId = match[1];
    var resourceId = match[2];
    var targetPath =
      "/repositories/" +
      repoId +
      "/resources/" +
      resourceId +
      "/collection_organization";

    // Preserve any query string (e.g. search params, pagination) if present
    var target = targetPath + window.location.search;

    window.location.replace(target);
  }
})();
