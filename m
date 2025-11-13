From: "notchtc" <notchtc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-diffutils: create symlink to diff
Date: Thu, 13 Nov 2025 15:01:37 +0000
Message-ID: <460673.c3528216856@nixpkgs.nixlore.dev>
In-Reply-To: <460673@nixpkgs.nixlore.dev>
References: <460673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460673#issuecomment-3528216856
X-GitHub-Login: notchtc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink works just fine. I would wait until the next release just so `cmp` is there (and maybe `sdiff` & `diff3` if they implement them until then), but I don't know when that'll happen.
