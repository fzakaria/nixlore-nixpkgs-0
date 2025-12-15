From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: showtime
Date: Mon, 15 Dec 2025 21:21:26 +0000
Message-ID: <469081.c3657658886@nixpkgs.nixlore.dev>
In-Reply-To: <469081@nixpkgs.nixlore.dev>
References: <469081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469081#issuecomment-3657658886
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue opened: https://gitlab.gnome.org/GNOME/showtime/-/issues/256

> I would be OK with 'fixing' this by removing the stray lib/python3.13/site-packages/showtime/__pycache__/__init__.cpython-313.pyc created by pythonImportsCheck, though it does feel like a bit of a hack.

Okay, I'll make a PR.
