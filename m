From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sun, 09 Nov 2025 13:32:01 +0000
Message-ID: <459254.c3508322909@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3508322909
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onny I need to update the `hmr_enabler`'s `vendorHash` attribute. How to you trigger a build?

you could try building `nextcloud32Packages.apps.hmr_enabler`
