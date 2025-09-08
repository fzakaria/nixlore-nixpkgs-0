From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 08 Sep 2025 21:28:24 +0000
Message-ID: <440681.c3268085827@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3268085827
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron, I'd put off the merge until we've addressed some regressions that shouldn't be exposed to a wide userbase. In particular https://github.com/NixOS/nix/pull/13940.
