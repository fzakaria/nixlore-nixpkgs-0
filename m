From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Thu, 22 Oct 2026 14:41:06 +0000
Message-ID: <577117.r5616018021@nixpkgs.nixlore.dev>
In-Reply-To: <577117@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#pullrequestreview-5616018021
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64 Linux. The polkit stuff will likely need a NixOS module. Otherwise works fine. Thanks for handling the update.

If Darwin is also broken on `master`, we can go ahead and merge.
