From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Nushell updates
Date: Tue, 25 Aug 2026 06:08:52 +0000
Message-ID: <556007.c5406277853@nixpkgs.nixlore.dev>
In-Reply-To: <556007@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007#issuecomment-5406277853
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering, why this PR only builds one package (skim, which btw is already addressed in #554618) and all the other packages are not recognized by `nixpkgs-review`?

Also wanted to make you aware of #556319, so potentially you want to bump the plugins versions to `0.115.1` as well.

The PR title could imo be more descriptive what it actually does, especially since this barely touches the nushell package itself.
