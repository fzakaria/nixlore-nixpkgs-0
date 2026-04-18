From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.22.0 -> 1.22.1
Date: Sat, 18 Apr 2026 07:39:44 +0000
Message-ID: <510597.c4273150655@nixpkgs.nixlore.dev>
In-Reply-To: <510597@nixpkgs.nixlore.dev>
References: <510597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510597#issuecomment-4273150655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not delay:
- those failures are unrelated to this tiny update; I'm quite certain
- a CVE gets fixed here &ndash; even though it probably only affects a very small fraction out of all people using QUIC with ngtcp2-gnutls
