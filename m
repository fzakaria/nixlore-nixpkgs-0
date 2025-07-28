From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ssl_ecdh_curve to recommendedTlsSettings, remove ssl_stapling
Date: Mon, 28 Jul 2025 21:11:55 +0000
Message-ID: <428594.c3129903184@nixpkgs.nixlore.dev>
In-Reply-To: <428594@nixpkgs.nixlore.dev>
References: <428594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428594#issuecomment-3129903184
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On adding the `ssl_ecdh_curve` again: I don't know anything about it, but in [4ed98d6](https://github.com/NixOS/nixpkgs/commit/4ed98d69ed434451c597168e77af8a12d69beaae) @emilazy removed it mentioning [mozilla/server-side-tls#189](https://github.com/mozilla/server-side-tls/issues/189)

Linking related upstream commit that added it: https://github.com/mozilla/ssl-config-generator/commit/ffb82fc6408b99bca6307cae0602210d723b279a.
