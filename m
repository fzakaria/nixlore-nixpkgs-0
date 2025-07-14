From: "Fjorge0" <Fjorge0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: rebuild fails when flake modules include path from local non-flake input
Date: Mon, 14 Jul 2025 19:45:45 +0000
Message-ID: <425171.c3070756984@nixpkgs.nixlore.dev>
In-Reply-To: <425171@nixpkgs.nixlore.dev>
References: <425171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425171#issuecomment-3070756984
X-GitHub-Login: Fjorge0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I don't know the exact commit, but it should be the latest for 25.05. I have
```
nixpkgs.url = "https://channels.nixos.org/nixos-25.05/nixexprs.tar.xz";
```
in my inputs.
