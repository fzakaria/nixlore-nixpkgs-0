From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 4.15.0 -> 4.15.2
Date: Thu, 09 Jul 2026 14:18:23 +0000
Message-ID: <539619.c4925997220@nixpkgs.nixlore.dev>
In-Reply-To: <539619@nixpkgs.nixlore.dev>
References: <539619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539619#issuecomment-4925997220
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, a quick launch is successful. Running nixpkgs-review on aarch64-linux brings us in trouble, as electron 42 is not built yet in hydra.

@NixOS/nixpkgs-merge-bot merge
