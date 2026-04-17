From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: 0.2-unstable-2026-04-01 -> 0.2-unstable-2026-04-08
Date: Fri, 17 Apr 2026 17:47:59 +0000
Message-ID: <508842.c4270126460@nixpkgs.nixlore.dev>
In-Reply-To: <508842@nixpkgs.nixlore.dev>
References: <508842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508842#issuecomment-4270126460
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eljamm, the tests are disabled on Owi. One should merge #508817 too otherwise the tool will reply garbage as there was a breaking change in latest smtml (Owi has been updated already).
