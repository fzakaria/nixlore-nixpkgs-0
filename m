From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Mon, 23 Nov 2026 13:23:48 +0000
Message-ID: <592082.c7102473632@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7102473632
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping cloup on master breaks its dependents because it needs click 8.5, so either this waits for staging-next to land or it gets retargeted to staging.
