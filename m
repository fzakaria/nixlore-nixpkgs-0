From: "lynatic1337" <lynatic1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.{tsme-test,acer-wmi-battery,msi-ec,mbp2018-bridge-drv}: restrict to x86
Date: Tue, 22 Sep 2026 14:30:37 +0000
Message-ID: <565822.r5279504330@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822#pullrequestreview-5279504330
X-GitHub-Login: lynatic1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm!

btw just for the record, mem-encryption-tests upstream was broken for newer kernels last time I checked, so until I find time to build a patch tsme-test might not build at all.

Reviewed-by: lynatic1337 <lynatic1337@users.noreply.github.com>
