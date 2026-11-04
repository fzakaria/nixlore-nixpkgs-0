From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Wed, 04 Nov 2026 08:47:42 +0000
Message-ID: <458071.c6626628449@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6626628449
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sounds reasonable to me, we can reopen when we see it again.

if we do we should perhaps just add a `wait`

adding the `wait` nixpkgs-wide still seems somewhat appealing but might be too disruptive, not sure.
