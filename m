From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/blackbox-exporter: migrate to rfc42
Date: Sat, 11 Oct 2025 15:03:42 +0000
Message-ID: <448852.c3393405747@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852#issuecomment-3393405747
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or utils.genJqSecretsReplacementSnippet or something similar

I'd prefer this if possible, better no secrets in env than secrets in env IMHO.
