From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libflux: allow `unused_assignaments`
Date: Tue, 03 Feb 2026 02:10:45 +0000
Message-ID: <486196.c3838475425@nixpkgs.nixlore.dev>
In-Reply-To: <486196@nixpkgs.nixlore.dev>
References: <486196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486196#issuecomment-3838475425
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #485941

tbh. i think there are more people then your would might expect who are still using this package. :D

I would propose going with #485941 as it was earlier and also adjusts the comment and given that this fixes the **`influxdb`** `libflux` version the commit message also seems more accurate.

But if you want to become a maintainer of this package that's of course a good reason to keep this PR open and adjust it accordingly :)
