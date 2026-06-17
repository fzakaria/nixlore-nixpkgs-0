From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-workhorse: remove erroned attribute
Date: Wed, 17 Jun 2026 19:59:35 +0000
Message-ID: <532418.c4734687645@nixpkgs.nixlore.dev>
In-Reply-To: <532418@nixpkgs.nixlore.dev>
References: <532418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532418#issuecomment-4734687645
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When `proxdyVendor` is correted to `proxyVendor`, build fails.

the vendorHash should also be updated in that case.
