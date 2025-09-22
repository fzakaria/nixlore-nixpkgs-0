From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 13:11:10 +0000
Message-ID: <440681.c3318931709@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3318931709
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC this needs a rebase and a fallback paths update.

Done.

I've retargetted this PR at `staging-next` as the rebuild count is low (except for the NixOS tests) and [staging-next has just started](https://github.com/NixOS/nixpkgs/pull/444862).
