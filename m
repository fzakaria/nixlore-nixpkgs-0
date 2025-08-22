From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Fri, 22 Aug 2025 11:17:53 +0000
Message-ID: <435641.c3214013649@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3214013649
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 2.4 will reach EOL after 25.11, so as long as we sort this for the 26.05 release it’s okay to handle this after branch‐off. That seems like the conservative choice given the attendant LibrePGP shenanigans.

FWIW, for new installations I recommend Sequoia…
