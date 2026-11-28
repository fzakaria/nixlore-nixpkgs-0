From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] opentelemetry-collector-{builder,releases}: 0.155.0 -> 0.164.0
Date: Sat, 28 Nov 2026 19:16:36 +0000
Message-ID: <594675.c7244422970@nixpkgs.nixlore.dev>
In-Reply-To: <594675@nixpkgs.nixlore.dev>
References: <594675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594675#issuecomment-7244422970
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`otelcol-contrib` is broken on `release-26.11` so i would like to have the update backported in order to fix this... should likely backport https://github.com/NixOS/nixpkgs/pull/593958 as well, after this is merged
