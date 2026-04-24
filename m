From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/collabora-online: nixos test for nextcloud integration
Date: Fri, 24 Apr 2026 08:57:36 +0000
Message-ID: <513025.c4311908615@nixpkgs.nixlore.dev>
In-Reply-To: <513025@nixpkgs.nixlore.dev>
References: <513025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513025#issuecomment-4311908615
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test is still using sleep calls, I will make it less flaky and verify the flakiness on makemake.
