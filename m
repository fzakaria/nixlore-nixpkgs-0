From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 14:05:28 +0000
Message-ID: <452799.c3415756304@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3415756304
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://frodux.dev/Frodux/nixos/commit/c17c3c3a58500792c08d76576bec2d9627411ecc
This is the diff you’d want to add to your config (it’s what I removed once the unstable PR was merged.
