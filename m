From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix PKCS#11 key enumeration and pin entry
Date: Sat, 29 Nov 2025 10:28:56 +0000
Message-ID: <466079.c3591545691@nixpkgs.nixlore.dev>
In-Reply-To: <466079@nixpkgs.nixlore.dev>
References: <466079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466079#issuecomment-3591545691
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built using `nix-review pr 466079 -p openssh`, and can confirm that the issue is fixed, I am now able to enter my PIN code and connect to my server!
