From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2,grub2_{efi,ieee1275,light,pvgrub_image,xen,xen_pvh}: migrate to by-name
Date: Wed, 25 Mar 2026 06:50:20 +0000
Message-ID: <502332.c4124209052@nixpkgs.nixlore.dev>
In-Reply-To: <502332@nixpkgs.nixlore.dev>
References: <502332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502332#issuecomment-4124209052
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval of NixOS installer tests, reverting.
