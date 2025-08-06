From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.0 -> 0.11.3
Date: Wed, 06 Aug 2025 13:25:14 +0000
Message-ID: <431380.c3160171590@nixpkgs.nixlore.dev>
In-Reply-To: <431380@nixpkgs.nixlore.dev>
References: <431380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431380#issuecomment-3160171590
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this was merged, without review and without any testing done.

CC @emilazy please look into the no review with no testing done and one of the requirement is build locally and just building locally on darwin it's broken on checkphase.

This should be followed for package updates https://github.com/NixOS/nixpkgs/blob/2b8e2457ebe576ebf41ddfa8452b5b07a8d493ad/pkgs/README.md?plain=1#L1027-L1055
