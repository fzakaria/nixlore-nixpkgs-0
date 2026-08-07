From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.findFirstIndex: reimplement without indexing
Date: Fri, 07 Aug 2026 12:49:46 +0000
Message-ID: <550034.r4882954056@nixpkgs.nixlore.dev>
In-Reply-To: <550034@nixpkgs.nixlore.dev>
References: <550034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550034#pullrequestreview-4882954056
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good to me 👍 
I guess this pays off more on large lists, than on small ones?


I wonder if findFirstIndex could use a similar improvement?

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
