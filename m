From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge: No module named pkg_resources
Date: Sat, 11 Jul 2026 19:30:30 +0000
Message-ID: <540545.c4948475076@nixpkgs.nixlore.dev>
In-Reply-To: <540545@nixpkgs.nixlore.dev>
References: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545#issuecomment-4948475076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you can use `setuptools_80`, no need to write your own package. But that workaround is not acceptable within Nixpkgs.
