From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libarcus: fix build for GCC 15
Date: Fri, 15 May 2026 18:26:33 +0000
Message-ID: <520442.r4300427353@nixpkgs.nixlore.dev>
In-Reply-To: <520442@nixpkgs.nixlore.dev>
References: <520442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520442#pullrequestreview-4300427353
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message should say `python3Packages.libarcus` instead of `libarcus`. (There is no `libarcus` attr, see [OfBorg](https://github.com/NixOS/nixpkgs/pull/520442/checks?check_run_id=76231208572).) Otherwise diff LGTM.
