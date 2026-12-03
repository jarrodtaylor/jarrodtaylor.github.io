---
pageTitle: "jarrodtaylor.me: README"
pageClass: ""
---

<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8">
    <meta name="description" content="jarrodtaylor.me">
    <meta name="keywords" content="Jarrod Taylor">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="apple-touch-icon" href="/@/images/touch-icon.png">
    <link rel="icon" sizes="192x192" href="/@/images/touch-icon.png">
    <link rel="icon" type="image/x-icon" href="/@/images/favicon.ico">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/300.woff2">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/300i.woff2">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/400.woff2">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/400i.woff2">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/500.woff2">
    <link rel="preload" as="font" type="font/woff2" href="/@/fonts/500i.woff2">
    <link rel="stylesheet" href={Site.cache_path("/@/styles.css")}>
    <script src={Site.cache_path("/@/async.js")} async></script>
    <script src={Site.cache_path("/@/defer.js")} defer></script>
    <title>{@pageTitle}</title>
  </head>
  <body class={@pageClass}>
    <header>
      <h1>jarrodtaylor.me</h1>
      <nav>
        [<a href="/">README</a>]
      </nav>
      <p class="hr">
        ================================================================================
      </p>
    </header>
    <main>
      {Site.render @inner_content}
    </main>
    <footer>
      <p class="hr">
        ================================================================================
      </p>
      <p>
        [<a href="mailto:email@jarrodtaylor.me">email@jarrodtaylor.me</a>]
        [<a href="https://github.com/jarrodtaylor/jarrodtaylor.github.io">View Source</a>]
      </p>
    </footer>
  </body>
</html>
