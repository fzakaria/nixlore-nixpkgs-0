From: "mattfield" <mattfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd-operator: 0.40.0 -> 0.48.0
Date: Wed, 29 Apr 2026 11:02:56 +0000
Message-ID: <514703.c4343093595@nixpkgs.nixlore.dev>
In-Reply-To: <514703@nixpkgs.nixlore.dev>
References: <514703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514703#issuecomment-4343093595
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stealthybox I'm not 100% sure here but I think there needs to be either two PRs or two commits here: one adding yourself as a maintainer, and the other bumping the package. Otherwise, both changes are lumped together and aren't easily auditable or revertable. 

One of the nixpkgs core maintainers might have to weigh in here otherwise.
