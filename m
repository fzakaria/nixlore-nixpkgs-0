From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.mkTclDerivation: enable stubs by default
Date: Sat, 16 May 2026 15:53:23 +0000
Message-ID: <497492.c4467330369@nixpkgs.nixlore.dev>
In-Reply-To: <497492@nixpkgs.nixlore.dev>
References: <497492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497492#issuecomment-4467330369
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks some packages such as `scid` who don't take that argument. Not into tcl but this caught my eye and confused me.
