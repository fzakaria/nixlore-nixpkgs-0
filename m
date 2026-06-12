From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Proxmox-LXC container fails to activate
Date: Fri, 12 Jun 2026 21:11:00 +0000
Message-ID: <529888.c4695494258@nixpkgs.nixlore.dev>
In-Reply-To: <529888@nixpkgs.nixlore.dev>
References: <529888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529888#issuecomment-4695494258
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly do you think is wrong with your `/etc/pam.d`? And `fstab` is *supposed* to be empty in containers.
