From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 16:54:36 +0000
Message-ID: <425831.c3079449413@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3079449413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish we would've made an issue to talk about the best way to do this, before immediately making a PR. I had some neat ideas for how to structure this, by having the contributor select what KIND of PR they're making (package bump, package addition, new module, etc). That section would then have checkboxes specific to their PR. I don't think it makes sense to bikeshed about that here - but it's the kind of thing that would've been nice to discuss in an issue, before we went straight to an implementation.

I don't see how that's related to this PR - it's orthogonal. And it's a missing feature in GitHub. GitHub actually supports multiple different PR templates, but they can only be used by direct links (via query param in the URL), there is no way to create a "let's select a template first, before opening the PR". Unfortunately.
