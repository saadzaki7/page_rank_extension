document.addEventListener("DOMContentLoaded", function(event) {
    safari.extension.dispatchMessage("Hello World!");
});

safari.self.addEventListener("message", function(event) {
    var maxLinks = event.message.maxLinks;
    var linkCounts = {};
    var links = document.links;

    for (var i = 0; i < links.length; i++) {
        var url = links[i].href;
        var host = links[i].hostname;

        if (url.indexOf("https://") !== 0 || host === window.location.hostname) {
            continue;
        }

        if (linkCounts[url] === undefined) {
            linkCounts[url] = 0;
        }

        linkCounts[url] += 1;
    }

    var outlinks = [];
    for (var link in linkCounts) {
        outlinks.push({
            url: link,
            count: linkCounts[link]
        });
    }

    outlinks.sort(function(a, b) {
        return b.count - a.count;
    });

    safari.extension.dispatchMessage("PageText", {
        title: document.title,
        url: window.location.href,
        topOutlinks: outlinks.slice(0, maxLinks),
        totalOutlinks: outlinks.length
    });
});
