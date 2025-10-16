From: "jnikula" <jnikula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: fix broken state with llvm 21 by using 20
Date: Thu, 16 Oct 2025 17:51:17 +0000
Message-ID: <452196.c3412093678@nixpkgs.nixlore.dev>
In-Reply-To: <452196@nixpkgs.nixlore.dev>
References: <452196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452196#issuecomment-3412093678
X-GitHub-Login: jnikula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hawkmoth is broken with LLVM 21 release. This is already reported, but there is no stable fix on the Hawkmoth's size, yet. Thus this changes the used LLVM version in Hawkmoth to 20.

FYI, I've just released Hawkmoth 0.22 with the fix.

Thanks for packaging Hawkmoth for NixOS!
