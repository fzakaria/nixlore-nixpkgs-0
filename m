From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: fix build with wasm-pack 0.15.1
Date: Tue, 03 Nov 2026 23:04:33 +0000
Message-ID: <581089.c6617732811@nixpkgs.nixlore.dev>
In-Reply-To: <581089@nixpkgs.nixlore.dev>
References: <581089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581089#issuecomment-6617732811
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia I have put up the PR here https://github.com/NixOS/nixpkgs/pull/582872. Because release-26.05 has a much older version of yaak, we couldn't just cherrypick the commit and apply it against the yaak derivation.
