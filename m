From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: Add option to use LLD for linking
Date: Sun, 07 Dec 2025 09:45:39 +0000
Message-ID: <467969.c3621866357@nixpkgs.nixlore.dev>
In-Reply-To: <467969@nixpkgs.nixlore.dev>
References: <467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467969#issuecomment-3621866357
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of research, seems this sometimes fails on complex CGO projects with armv7, but not all, so ok to have this as a alloy-specific fix. Thanks!
