From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: remove dns hack
Date: Wed, 20 Aug 2025 02:03:38 +0000
Message-ID: <434893.c3203894051@nixpkgs.nixlore.dev>
In-Reply-To: <434893@nixpkgs.nixlore.dev>
References: <434893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434893#issuecomment-3203894051
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qemu_full` etal. are broken because `ceph` is broken in `master` (already fixed in `staging`).
