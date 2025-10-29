From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeimage: drop
Date: Wed, 29 Oct 2025 06:03:51 +0000
Message-ID: <454867.c3459982937@nixpkgs.nixlore.dev>
In-Reply-To: <454867@nixpkgs.nixlore.dev>
References: <454867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454867#issuecomment-3459982937
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse looked at the available forks and IIRC concluded that not even the most maintained of them had actually fixed even the known CVEs. Image processing libraries are vulnerability magnets, it’s very unlikely we’d want to re‐add this one.
