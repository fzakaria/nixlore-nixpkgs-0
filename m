From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove patch in favor of meson flag
Date: Wed, 23 Jul 2025 08:47:03 +0000
Message-ID: <427593.c3106570538@nixpkgs.nixlore.dev>
In-Reply-To: <427593@nixpkgs.nixlore.dev>
References: <427593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427593#issuecomment-3106570538
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice. @jmbaur Did the meson configs upstream learn this behavior in some patch release? Or did we just miss it the first time around?j

It appears we just missed it! https://github.com/systemd/systemd/commit/0abd510f7f628d0369f0814b671302e93c62b161
