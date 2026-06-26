From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "gcc15: 15.2.0 -> 15.3.0"
Date: Fri, 26 Jun 2026 12:28:21 +0000
Message-ID: <535556.c4809563424@nixpkgs.nixlore.dev>
In-Reply-To: <535556@nixpkgs.nixlore.dev>
References: <535556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535556#issuecomment-4809563424
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can confirm that `stdenv` and `stdenvNoCC` build on both x86_64-linux and aarch64-linux after this revert. thanks!
