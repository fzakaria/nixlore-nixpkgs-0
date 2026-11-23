From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5: 1.14.6 -> 2.2.0
Date: Mon, 23 Nov 2026 20:18:17 +0000
Message-ID: <592191.c7112878953@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191#issuecomment-7112878953
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes LGTM. I trust you that the large diff is basically a file replacement.

Yes, I just moved the directories with `git mv hdf5 hdf5_1_14; git mv hdf5_2 hdf5`. Github does not recognize it as a move.
