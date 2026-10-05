From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: duckdb, aarch64 on hydra: log limit exceeded
Date: Mon, 05 Oct 2026 23:07:38 +0000
Message-ID: <570642.c6005068293@nixpkgs.nixlore.dev>
In-Reply-To: <570642@nixpkgs.nixlore.dev>
References: <570642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570642#issuecomment-6005068293
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #569926, where i've proposed essentially the same fix of `-Wno-sfinae-incomplete`
