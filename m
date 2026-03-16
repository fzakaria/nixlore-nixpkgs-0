From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] msbuild-structured-log-viewer: miscellaneous updates
Date: Mon, 16 Mar 2026 20:28:43 +0000
Message-ID: <500060.c4070407784@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060#issuecomment-4070407784
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood What do you think about [8bfb9ec](https://github.com/NixOS/nixpkgs/commit/8bfb9ec4010dbe8875af01b7c7ca511bba5a812d) ?

I like it.  It's a perfect use of patchcil, and it's great if we can do it in a central place.  We'll want to do some testing of the other avalonia stuff and get reviews from maintainers.  Should it be a separate PR?
