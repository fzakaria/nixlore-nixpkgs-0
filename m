From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {sigrok-cli, libsigrok, pulseview, libsigrok-sipeed}: bump version, init libsigrok fork
Date: Sat, 24 Jan 2026 11:45:31 +0000
Message-ID: <483165.c3794519303@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165#issuecomment-3794519303
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes but you need to build everything against it for it to well work, also we could just fetchPatch from their PR to libsigrok adding device support 

https://github.com/sigrokproject/libsigrok/pull/275
