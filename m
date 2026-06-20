From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl, jpegli: Fix file conflicts when installed together (proper split outputs)
Date: Sat, 20 Jun 2026 17:04:57 +0000
Message-ID: <533572.c4759189628@nixpkgs.nixlore.dev>
In-Reply-To: <533572@nixpkgs.nixlore.dev>
References: <533572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533572#issuecomment-4759189628
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should remove it and bring it back if someone complains? if someone is using jpeg(li) they do so to compress keeping compatibility, because for only compression jxl is just better.

I have no opinion on it, if you'd like to remove it, please push a commit/amend to it, otherwise I think there is also no harm in having it as it's only 2 MB.
