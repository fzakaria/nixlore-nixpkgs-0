From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: 3.0.0 -> 3.1.0
Date: Sat, 02 May 2026 19:16:59 +0000
Message-ID: <514140.c4364539047@nixpkgs.nixlore.dev>
In-Reply-To: <514140@nixpkgs.nixlore.dev>
References: <514140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514140#issuecomment-4364539047
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this release has breaking changes that need updates to the nixos module
breaks for anyone using `harmonia.daemon.enable = true`
