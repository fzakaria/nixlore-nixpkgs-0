From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: use su from sudo-rs when enabled
Date: Thu, 05 Mar 2026 03:13:52 +0000
Message-ID: <495216.r3893367293@nixpkgs.nixlore.dev>
In-Reply-To: <495216@nixpkgs.nixlore.dev>
References: <495216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495216#pullrequestreview-3893367293
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@r-vdp Could you provide a reproducer? `su` is already used in sudo-rs test, so theoretically it should not have any problems

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
