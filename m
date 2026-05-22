From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jedi-language-server: fix test with jedi 0.20.0
Date: Fri, 22 May 2026 21:48:46 +0000
Message-ID: <522705.r4349001946@nixpkgs.nixlore.dev>
In-Reply-To: <522705@nixpkgs.nixlore.dev>
References: <522705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522705#pullrequestreview-4349001946
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Welcome to nixpkgs! 🌟

- Diff LGTM
- Verified that all of `python3{13,14}Packages.jedi-language-server` build on `x86_64-linux`
- Verified that the language server starts in both stdio and tcp modes for all of `python3{13,14}Packages.jedi-language-server` on `x86_64-linux`

Thanks!

Closes https://github.com/NixOS/nixpkgs/issues/523129
ZHF: https://github.com/NixOS/nixpkgs/issues/516381

Reviewed-by: thunze <thunze@users.noreply.github.com>
