From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumanpp: 2.0.0-rc3 -> 2.0.0-rc4 and fix build error in aarch64-darwin
Date: Tue, 21 Oct 2025 16:30:45 +0000
Message-ID: <448581.c3427564752@nixpkgs.nixlore.dev>
In-Reply-To: <448581@nixpkgs.nixlore.dev>
References: <448581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448581#issuecomment-3427564752
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm sorry but I didn't see your PR before I finished mine: https://github.com/NixOS/nixpkgs/pull/454249
I'm running nixpkgs-review and as soon as it finishes and post results here you will see that a cmake4 issue will cause the build to fail now without the fix. I applied the fix into my PR.

Do you want to change your PR to included my changes, or change your PR to contain just your maintainer entry + adding you as maintainer in jumanpp? It is up to you, I'm fine either way.
