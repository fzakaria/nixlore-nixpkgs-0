From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Thu, 02 Apr 2026 20:09:01 +0000
Message-ID: <505505.c4180213123@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4180213123
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your effort! We can draft this PR in the meantime then.

> What I need help most is to map those all-capital environment variable names into good Nix-style configuration names.

In Nix, we usually use camelCase to define mostly everything. So, it should be relatively easy to map all capital env vars to camelCase.
