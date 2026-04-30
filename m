From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Thu, 30 Apr 2026 21:03:13 +0000
Message-ID: <514113.c4356137545@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4356137545
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening because this is still broken on master (as of 4cae1b7d09491c263445c33fe3b96a8283a90588) as reproduced with `nix-build -A bottles`.
