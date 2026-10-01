From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-ethereum 1.16.3 -> 1.16.4, add passthru.updateScript
Date: Thu, 01 Oct 2026 20:49:47 +0000
Message-ID: <446599.c5940275442@nixpkgs.nixlore.dev>
In-Reply-To: <446599@nixpkgs.nixlore.dev>
References: <446599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446599#issuecomment-5940275442
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I didn't follow up either.

Indeed, it's not needed here. go-ethereum uses github releases which [should be detected without explicit instructions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates).
