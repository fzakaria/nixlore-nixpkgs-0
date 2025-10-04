From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: fix build on x86_64-darwin
Date: Sat, 04 Oct 2025 16:21:03 +0000
Message-ID: <448459.c3368390328@nixpkgs.nixlore.dev>
In-Reply-To: <448459@nixpkgs.nixlore.dev>
References: <448459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448459#issuecomment-3368390328
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `TestHttp_DoWithRedirects` is flucky as well, local build is fine.
