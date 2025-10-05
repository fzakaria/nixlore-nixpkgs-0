From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 10:52:02 +0000
Message-ID: <448752.c3368967261@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3368967261
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would also be relevant to know which Nix version this happens with exactly. We did have some nix related bugs in that area and the postgresql derivation uses "advanced" features in structured output checks - these are not used often, yet.

```
# nix --version
nix (Nix) 2.31.2
```
