From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.xarray: fix disabled tests attribute & comments
Date: Mon, 02 Feb 2026 13:58:39 +0000
Message-ID: <486200.c3835294389@nixpkgs.nixlore.dev>
In-Reply-To: <486200@nixpkgs.nixlore.dev>
References: <486200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486200#issuecomment-3835294389
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that `path/to/file.py::Class::test_foo` is a path, just not one on the filesystem.
