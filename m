From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ifstate: initrd loads ifstate only after cryptsetup decrypt
Date: Tue, 09 Sep 2025 22:23:07 +0000
Message-ID: <440577.c3272464550@nixpkgs.nixlore.dev>
In-Reply-To: <440577@nixpkgs.nixlore.dev>
References: <440577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440577#issuecomment-3272464550
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by https://github.com/NixOS/nixpkgs/pull/441561
@felixevers could you test this?
