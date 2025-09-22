From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Mon, 22 Sep 2025 21:10:20 +0000
Message-ID: <440224.c3321501001@nixpkgs.nixlore.dev>
In-Reply-To: <440224@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#issuecomment-3321501001
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 pushed the assertion. Good idea for sure.

I assume we might be blocked on merging until #442652 is resolved. This PR's merge base is a little older so it's building fine, but can't test once rebased against `master`. 

@nh2 If you have a chance, any thoughts on https://github.com/NixOS/nixpkgs/pull/440226? This PR came out while working on that idea. Thanks!
