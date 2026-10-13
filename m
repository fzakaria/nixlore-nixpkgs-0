From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: Upgrade to 11, and switch to GCC NG
Date: Tue, 13 Oct 2026 20:12:18 +0000
Message-ID: <573715.c6154262439@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715#issuecomment-6154262439
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I am happy with this now. BTW the patch commits come from https://github.com/Ericson2314/netbsd-src, but NetBSD doesn't do a CVS->Git export with stable hashes, so these git hashes aren't so useful anyways. Further maintainership on this should feel free to ignore my repo and just deal with the patches manually. That is why I don't `fetchpatch` them.
