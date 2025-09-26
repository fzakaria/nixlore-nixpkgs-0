From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] dprint: 0.50.1 -> 0.50.2
Date: Fri, 26 Sep 2025 09:54:39 +0000
Message-ID: <446272.c3337791430@nixpkgs.nixlore.dev>
In-Reply-To: <446272@nixpkgs.nixlore.dev>
References: <446272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446272#issuecomment-3337791430
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to backport changes from 1e377fedf7c63e229b3c86ea46116123b8048332 without again causing the same issue as above. I think we have to live with such a commit which doesn't fully match with original diff from master.
