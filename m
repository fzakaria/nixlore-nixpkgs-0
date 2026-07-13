From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: fix tarball hash
Date: Mon, 13 Jul 2026 18:16:06 +0000
Message-ID: <538736.c4961164193@nixpkgs.nixlore.dev>
In-Reply-To: <538736@nixpkgs.nixlore.dev>
References: <538736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538736#issuecomment-4961164193
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

consider migrating to `fetchzip` which is more resistant to tarball recomputation
