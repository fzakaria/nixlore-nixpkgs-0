From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: fix build
Date: Wed, 27 Aug 2025 05:32:07 +0000
Message-ID: <437041.c3226790865@nixpkgs.nixlore.dev>
In-Reply-To: <437041@nixpkgs.nixlore.dev>
References: <437041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437041#issuecomment-3226790865
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing the issue and fixing the build @wrvsrx, appreciated!

I'm okay merging this first if we think #425219 will take much longer to merge (though we could cherry-pick the patch file from #425219 to reduce the chance of merge-conflict).

If #425219 is able to land soon, I think it's fine to wait on that and avoid one merge conflict.
