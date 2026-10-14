From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Wed, 14 Oct 2026 17:15:02 +0000
Message-ID: <573955.c6174038408@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6174038408
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m too tired to review the code, but I applied this PR’s patch via Nixtamal. Thru my overlays, my Factor application, darcs-hooks2, was built to success.

@spacefrogg But just the high-level checks from the release notes: 

* `aarch64-{darwin,linux}` support now?
* GTK4 default
* GTK3 for `i686`?
