From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: add `xdg_portal` output
Date: Wed, 18 Nov 2026 12:36:31 +0000
Message-ID: <589880.c6978746114@nixpkgs.nixlore.dev>
In-Reply-To: <589880@nixpkgs.nixlore.dev>
References: <589880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589880#issuecomment-6978746114
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't this change add the portal even without `xdg.portal`? I think it's better to have this in a new output instead of the main kitty one.
