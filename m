From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/blackbox-exporter: migrate to rfc42
Date: Sun, 02 Nov 2025 18:28:03 +0000
Message-ID: <448852.c3478167577@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852#issuecomment-3478167577
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I've implemented it. It probably won't generate a valid configuration file when `quote` is set to `false` but otherwise it works file.
