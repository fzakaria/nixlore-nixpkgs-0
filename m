From: "vksarchy" <vksarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] risp: init at 0.1.0
Date: Sat, 25 Jul 2026 11:16:55 +0000
Message-ID: <545571.c5078287021@nixpkgs.nixlore.dev>
In-Reply-To: <545571@nixpkgs.nixlore.dev>
References: <545571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545571#issuecomment-5078287021
X-GitHub-Login: vksarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed CI lint failures:

1. **nixpkgs-vet (NPV-166):** set `__structuredAttrs = true;`
2. **treefmt:** added missing trailing newline in `package.nix`
