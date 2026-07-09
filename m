From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.torchaudio: relax some platform specific ignored tests
Date: Thu, 09 Jul 2026 10:31:16 +0000
Message-ID: <539642.c4924102499@nixpkgs.nixlore.dev>
In-Reply-To: <539642@nixpkgs.nixlore.dev>
References: <539642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539642#issuecomment-4924102499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures must be pre-existing, as we only ignore new things and depends are not impacted by the change.
