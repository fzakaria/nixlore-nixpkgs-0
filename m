From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: use su from sudo-rs when enabled
Date: Sun, 01 Mar 2026 15:27:08 +0000
Message-ID: <495216.c3980291535@nixpkgs.nixlore.dev>
In-Reply-To: <495216@nixpkgs.nixlore.dev>
References: <495216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495216#issuecomment-3980291535
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered are you actually able to authenticate with su (which is su-rs) with this PR? Because I can't.
I wonder if there's an issue with the PAM config.
