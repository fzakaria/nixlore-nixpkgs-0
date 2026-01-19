From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libxml2: libxml2: denial of service via crafted xml catalogs
Date: Mon, 19 Jan 2026 09:36:17 +0000
Message-ID: <480808.c3767351620@nixpkgs.nixlore.dev>
In-Reply-To: <480808@nixpkgs.nixlore.dev>
References: <480808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480808#issuecomment-3767351620
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything we need to do for this beyond just waiting for the patch to libxml to hist master and hydra to recompile everything?

I don't think there's much to do, if you want to help you can review the PR with the fixes, perhaps test a few applications that depend on them.
