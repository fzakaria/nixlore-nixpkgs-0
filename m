From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: 1.7.2 -> 1.7.6, remove deprecated `daemonize` setting
Date: Sat, 24 Jan 2026 14:27:03 +0000
Message-ID: <480155.r3701746171@nixpkgs.nixlore.dev>
In-Reply-To: <480155@nixpkgs.nixlore.dev>
References: <480155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480155#pullrequestreview-3701746171
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.7.6 is out. Could you also please add `buildGoModule (finalAttrs: ...` instead of `rec`.
