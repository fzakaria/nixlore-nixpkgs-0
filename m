From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add service dependency based on dbBackend
Date: Sun, 28 Dec 2025 20:16:35 +0000
Message-ID: <457241.r3614821635@nixpkgs.nixlore.dev>
In-Reply-To: <457241@nixpkgs.nixlore.dev>
References: <457241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457241#pullrequestreview-3614821635
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should rebase to current master, especially as there was an option to set after/ requires for postgresql.target.
