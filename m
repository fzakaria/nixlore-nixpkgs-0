From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vaults
Date: Thu, 16 Jul 2026 13:33:33 +0000
Message-ID: <542576.c4992505588@nixpkgs.nixlore.dev>
In-Reply-To: <542576@nixpkgs.nixlore.dev>
References: <542576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542576#issuecomment-4992505588
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vaults was/will be very soon dropped from nixpkgs https://github.com/NixOS/nixpkgs/pull/540864 .
The reason is that it (indirectly) depends on a package marked for removal from nixpkgs, sorry for that!
