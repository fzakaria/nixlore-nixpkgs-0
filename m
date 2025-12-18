From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:46:21 +0000
Message-ID: <471901.rc2632254717@nixpkgs.nixlore.dev>
In-Reply-To: <471901.r3594464583@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.r3594464583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632254717
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/t.nix b/t.nix
> @@ -0,0 +1,24 @@
> +# To run this, nix-build t.nix && rm /tmp/trixie.qcow2 && ./result /tmp/trixie.qcow2

did you mean to commit this?
