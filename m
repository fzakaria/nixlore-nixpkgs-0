From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii: Wrong language
Date: Thu, 12 Feb 2026 06:17:43 +0000
Message-ID: <489039.c3888895924@nixpkgs.nixlore.dev>
In-Reply-To: <489039@nixpkgs.nixlore.dev>
References: <489039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489039#issuecomment-3888895924
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're unable to pull in all languages as upstream does, so currently internationalisation is unsupported.

@PatrickDaG This would require pulling in the built tarball from upstream. Do you think we can switch to that?
