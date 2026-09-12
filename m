From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Sat, 12 Sep 2026 11:15:14 +0000
Message-ID: <560589.c5645541483@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5645541483
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @JohnRTitor , since you approved and merged the previous init PR . Could you please have a look at this follow-up when available ? It's a small delta (15 lines in package.nix) , `glib-networking` for the webview TLS fix (diagnosed by wyndon in this thread), pciutils for AMD GPU detection, plus the updateScript and version bump. Thank you very much
