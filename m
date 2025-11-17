From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 20:51:16 +0000
Message-ID: <459790.c3543779435@nixpkgs.nixlore.dev>
In-Reply-To: <459790@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#issuecomment-3543779435
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you just add `maliit-framework` and `maliit-keyboard` to the environment and then select it in `system settings -> keyboard -> virtual keyboard`? I did this, but still don't have the keyboard neither in sddm, nor in kde lock screen nor when invoke `maliit-keyboard` manually.
