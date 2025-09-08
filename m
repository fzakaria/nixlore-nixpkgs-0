From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Mon, 08 Sep 2025 16:21:39 +0000
Message-ID: <432883.c3267049470@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3267049470
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be using the modesetting driver with the VMWare graphics stuff, it works just fine.
