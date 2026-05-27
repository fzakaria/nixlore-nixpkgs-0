From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Wed, 27 May 2026 11:59:44 +0000
Message-ID: <523736.c4554292805@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#issuecomment-4554292805
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the ones where it's unclear ("LGPL", "BSD"), we should either correct them upstream or add a manual override.
I wouldn't map them based on the existing package set.
