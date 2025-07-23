From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] rustfmt: fix on x86_64-darwin
Date: Wed, 23 Jul 2025 12:49:36 +0000
Message-ID: <427702.c3107994217@nixpkgs.nixlore.dev>
In-Reply-To: <427702@nixpkgs.nixlore.dev>
References: <427702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427702#issuecomment-3107994217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with `env.NIX_LDFLAGS = "-headerpad_max_install_names";`?

This works!
