From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zluda
Date: Sun, 08 Nov 2026 22:20:51 +0000
Message-ID: <585145.c6727938575@nixpkgs.nixlore.dev>
In-Reply-To: <585145@nixpkgs.nixlore.dev>
References: <585145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585145#issuecomment-6727938575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding pkg-config to nativeBuildInputs and zstd to buildInputs
