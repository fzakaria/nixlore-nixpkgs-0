From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {spandsp,spandsp3}: Enable tests, adopt
Date: Mon, 03 Nov 2025 12:50:26 +0000
Message-ID: <451464.c3480369686@nixpkgs.nixlore.dev>
In-Reply-To: <451464@nixpkgs.nixlore.dev>
References: <451464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451464#issuecomment-3480369686
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on musl. Previously the package built successfully. Fix: https://github.com/NixOS/nixpkgs/pull/458091
