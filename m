From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] etcd: refactor, update script, version bump, pkgs-by-name migration
Date: Sun, 26 Oct 2025 09:26:10 +0000
Message-ID: <455578.c3448258792@nixpkgs.nixlore.dev>
In-Reply-To: <455578@nixpkgs.nixlore.dev>
References: <455578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455578#issuecomment-3448258792
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick note: I was unsure whether Hydra would be able to discover the tests under the nested structure. But it seems it can (I looked at 'custom-ca' tests which are structured the same way and are discovered by Hydra).
