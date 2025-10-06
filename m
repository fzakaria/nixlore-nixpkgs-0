From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: rust modules support
Date: Mon, 06 Oct 2025 04:52:40 +0000
Message-ID: <448031.c3369920626@nixpkgs.nixlore.dev>
In-Reply-To: <448031@nixpkgs.nixlore.dev>
References: <448031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448031#issuecomment-3369920626
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did not come up when I looked up, thanks for pointing it out. I guess that will be good enough.
I'm fairly confused with ngx-rust build, and I'm not sure I understand how this PR made it work, but that looks sweet!

https://github.com/baloo/ngx-biscuit/blob/a84cc10e149546d7b71488faa73a8513bcf10622/nix/overlay.nix#L2
This is what I came up with,  Not exactly as clean.
