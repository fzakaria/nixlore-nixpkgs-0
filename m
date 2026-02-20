From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: handle mount/automount changes more robustly
Date: Fri, 20 Feb 2026 13:22:05 +0000
Message-ID: <490859.r3832003902@nixpkgs.nixlore.dev>
In-Reply-To: <490859@nixpkgs.nixlore.dev>
References: <490859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490859#pullrequestreview-3832003902
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. I Iike the idea to stop parsing `/etc/fstab`  and using the transient units in the future instead

Reviewed-by: arianvp <arianvp@users.noreply.github.com>
