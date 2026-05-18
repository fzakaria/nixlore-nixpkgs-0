From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rawpy: 0.26.1 -> 0.27.0
Date: Mon, 18 May 2026 21:29:10 +0000
Message-ID: <521586.c4482399550@nixpkgs.nixlore.dev>
In-Reply-To: <521586@nixpkgs.nixlore.dev>
References: <521586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521586#issuecomment-4482399550
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on `aarch64-darwin` is caused by `imageio` failing to build.
