From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.42.2 -> 2.42.3
Date: Fri, 04 Sep 2026 20:51:40 +0000
Message-ID: <559888.c5546309953@nixpkgs.nixlore.dev>
In-Reply-To: <559888@nixpkgs.nixlore.dev>
References: <559888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559888#issuecomment-5546309953
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the other patch for CVE-2026-78408. There is another build fix in the stable branch for ancient kernel headers, which doesn't seem relevant to us, so I ignored it.

Looks good from my end now.
