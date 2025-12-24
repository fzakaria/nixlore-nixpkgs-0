From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: steam fails to launch x86_64-linux
Date: Wed, 24 Dec 2025 07:23:39 +0000
Message-ID: <473691.c3688924965@nixpkgs.nixlore.dev>
In-Reply-To: <473691@nixpkgs.nixlore.dev>
References: <473691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473691#issuecomment-3688924965
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe also try `nix-store --verify --repair --check-contents`.
