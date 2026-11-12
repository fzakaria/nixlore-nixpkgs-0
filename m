From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] go_1_27: 1.27.3 -> 1.27.4
Date: Thu, 12 Nov 2026 14:04:31 +0000
Message-ID: <586946.r5875767353@nixpkgs.nixlore.dev>
In-Reply-To: <586946@nixpkgs.nixlore.dev>
References: <586946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586946#pullrequestreview-5875767353
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `go_1_27{,.tests}` on the three major platforms, and about half the revdeps on x86_64-linux with no related breakage.

would like to get this out, so this is good enough for me. yell if something breaks, i guess.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
