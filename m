From: "CrazyChaoz" <CrazyChaoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Sun, 19 Oct 2025 21:43:04 +0000
Message-ID: <452714.c3419980440@nixpkgs.nixlore.dev>
In-Reply-To: <452714@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#issuecomment-3419980440
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @mschwaig already pointed out, I am currently testing a "re-implememtation" of the tflite flake based on cmake.

I have successfully built&tested x86_64 -> x86_64, x86_64 -> aarch64-linux-gnu, and built aarch64->aarch64.

We can probably talk about upstreaming our version soon ™
