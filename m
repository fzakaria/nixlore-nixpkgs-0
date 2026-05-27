From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsi and dnst: NLNetLabs's command-line DNS utilities
Date: Wed, 27 May 2026 18:38:21 +0000
Message-ID: <521435.c4557537765@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435#issuecomment-4557537765
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to use `fetchFromGitHub`. From my conversation with NLnet, the only thing we need to watch out for is their move to Codeberg from GitHub, though that's something I can make a PR for to update the source when that happens.
