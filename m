From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tcl9Packages: init
Date: Sat, 11 Apr 2026 09:12:34 +0000
Message-ID: <508586.c4229166598@nixpkgs.nixlore.dev>
In-Reply-To: <508586@nixpkgs.nixlore.dev>
References: <508586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508586#issuecomment-4229166598
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks like a good start.

It would be good to have a rough plan layed out in the CL description, e.g. if `isTcl9` is just a temporary artifact that then help identify what to put in the tcl9Packages context later. Probably just a few lines might be enough.
