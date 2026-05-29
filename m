From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencloud: collaboration server wopi timeout
Date: Fri, 29 May 2026 19:34:53 +0000
Message-ID: <525684.c4579154761@nixpkgs.nixlore.dev>
In-Reply-To: <525684@nixpkgs.nixlore.dev>
References: <525684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525684#issuecomment-4579154761
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see this error in the browser console, but I don't know if it's relevant:
```
Error parsing Collabora PostMessage SyntaxError: JSON.parse: unexpected character at line 1 column 2 of the JSON data
    ze https://cloud.rharish.dev/js/web-app-external-DlF0tMos.mjs:1
    setup https://cloud.rharish.dev/js/web-app-external-DlF0tMos.mjs:1
    gs https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:3
    ma https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    ha https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    __weh https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:3
    ja https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    Na https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    promise callback*Oa https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    Da https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    scheduler https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:3
    trigger https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    _r https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    notify https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    trigger https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    set value https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    X https://cloud.rharish.dev/js/chunks/src-D0Eb6RrM.mjs:1
    e https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    Rd https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    kd https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    sf https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    _run https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    of https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    o https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    run https://cloud.rharish.dev/js/chunks/design-system-components-BwTjgxr6.mjs:1
    perform https://cloud.rharish.dev/js/chunks/composables-BWRDVzKT.mjs:2
    setup https://cloud.rharish.dev/js/chunks/src-D0Eb6RrM.mjs:1
web-app-external-DlF0tMos.mjs:1:19577
```
