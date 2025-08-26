From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-slim: .slim-state saved in nonsensical '"$(pwd)"' directory
Date: Tue, 26 Aug 2025 13:37:57 +0000
Message-ID: <437097.c3224220188@nixpkgs.nixlore.dev>
In-Reply-To: <437097@nixpkgs.nixlore.dev>
References: <437097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437097#issuecomment-3224220188
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124320131 for the likely cause of this.
Should be trivial to fix. ~I'll open~ I've opened a PR.
