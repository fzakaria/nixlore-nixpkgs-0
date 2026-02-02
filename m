From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.xarray: fix disabled tests attribute & comments
Date: Mon, 02 Feb 2026 14:00:28 +0000
Message-ID: <486200.c3835307900@nixpkgs.nixlore.dev>
In-Reply-To: <486200@nixpkgs.nixlore.dev>
References: <486200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486200#issuecomment-3835307900
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would argue that `path/to/file.py::Class::test_foo` is a path, just not one on the filesystem.

Then what do we need `disabledTests` for?
