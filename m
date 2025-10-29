From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Wed, 29 Oct 2025 15:39:50 +0000
Message-ID: <456256.c3462333015@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3462333015
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sunshowers this PR/patch is just a stop-gap to get helix building for me again. I had planned to figure out a way to provide a feature-flag type setup that I could contribute and obsolete this patch, `default-no-update-and-usdt` sounds like the way for ward here. I do miss autoconf in times like these, but only just a little.
