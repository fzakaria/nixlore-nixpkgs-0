From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intune-portal: Unable to initialize GTK+
Date: Wed, 08 Oct 2025 11:18:35 +0000
Message-ID: <447473.c3381049190@nixpkgs.nixlore.dev>
In-Reply-To: <447473@nixpkgs.nixlore.dev>
References: <447473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447473#issuecomment-3381049190
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same error with Jan https://github.com/menloresearch/jan ( I bumped the package from  0.6.10, to 0.7.1 to no avail). I run wayland exclusively (no xwayland) and I wonder if some environment variables dont make it to the `appimageTools.wrapType2` thing as I am not familiar with appimage packaging
