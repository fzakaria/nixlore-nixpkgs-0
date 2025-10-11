From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix cmake 4 failure on arrow-cpp
Date: Sat, 11 Oct 2025 21:08:48 +0000
Message-ID: <451124.c3393660106@nixpkgs.nixlore.dev>
In-Reply-To: <451124@nixpkgs.nixlore.dev>
References: <451124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451124#issuecomment-3393660106
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I targeted staging because ceph already does not build on master because of python-tkinter and the fix for that is in staging.

> See also https://github.com/NixOS/nixpkgs/pull/451118 from a few minutes ago :)

That's unlucky hahaha, I was just waiting for the package to finish building :')
