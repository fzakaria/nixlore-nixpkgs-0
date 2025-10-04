From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: 0.4.62 -> 0.4.64
Date: Sat, 04 Oct 2025 13:30:29 +0000
Message-ID: <448535.r3301861862@nixpkgs.nixlore.dev>
In-Reply-To: <448535@nixpkgs.nixlore.dev>
References: <448535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448535#pullrequestreview-3301861862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Skimmed [upstream diff](https://gitlab.gnome.org/GNOME/gegl/-/compare/GEGL_0_4_62...GEGL_0_4_64) of build system, looks okay. libjpeg and libpng no longer optional but we provide them unconditionally.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
