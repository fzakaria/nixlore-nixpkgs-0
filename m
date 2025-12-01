From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: bump to nodejs_22
Date: Mon, 01 Dec 2025 08:47:49 +0000
Message-ID: <466607.c3595318920@nixpkgs.nixlore.dev>
In-Reply-To: <466607@nixpkgs.nixlore.dev>
References: <466607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466607#issuecomment-3595318920
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is testing against node v20, why does it not build for you ?

https://github.com/jellyfin/jellyfin-web/blob/master/.github/workflows/__quality_checks.yml#L53
