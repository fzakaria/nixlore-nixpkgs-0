From: "Kropatz" <Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Fri, 17 Jul 2026 11:55:54 +0000
Message-ID: <501336.c5003012860@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5003012860
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the issue only once when updating my nixpkgs version (this was a while ago). After the update I deleted the encryption key to fix the issue. Then it never came up again. So it might be a one time migration issue from one version to another.
