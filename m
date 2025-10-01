From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fetch patch to fix failing tests
Date: Wed, 01 Oct 2025 14:11:59 +0000
Message-ID: <447685.c3356545623@nixpkgs.nixlore.dev>
In-Reply-To: <447685@nixpkgs.nixlore.dev>
References: <447685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447685#issuecomment-3356545623
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please try applying https://github.com/imageio/imageio/issues/1139 as a patch (only if it applies cleanly)? See https://github.com/imageio/imageio/issues/1148.
