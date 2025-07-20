From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sun, 20 Jul 2025 19:22:17 +0000
Message-ID: <426875.c3094720597@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3094720597
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rharish101 Perhaps off-topic(?), but [systemd credentials](https://dee.underscore.world/blog/systemd-credentials-nixos-containers/) can be used to pass secrets into services.

*(off-topic)* Wow, yet another reason why systemd rocks. Thanks a lot!

With this, my second point about the `~@privileged` syscall filter is now moot.
