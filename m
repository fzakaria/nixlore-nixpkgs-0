From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 12:24:36 +0000
Message-ID: <449186.c3376655885@nixpkgs.nixlore.dev>
In-Reply-To: <449186@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#issuecomment-3376655885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does fastcgi has functionallity like more_set_headers (https://github.com/openresty/headers-more-nginx-module#more_set_headers) that we can avoid duplicating the header?
