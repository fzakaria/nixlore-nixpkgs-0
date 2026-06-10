From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtpms: fix building with `-march=x86-64-v4`
Date: Wed, 10 Jun 2026 16:10:38 +0000
Message-ID: <530222.c4672092357@nixpkgs.nixlore.dev>
In-Reply-To: <530222@nixpkgs.nixlore.dev>
References: <530222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530222#issuecomment-4672092357
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should go to staging because of rebuilds, we're using a snapshot of main there, you can use fetchurl.
