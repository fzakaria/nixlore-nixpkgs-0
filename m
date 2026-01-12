From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Make the maximum jitter configurable
Date: Mon, 12 Jan 2026 00:34:49 +0000
Message-ID: <479084.c3736539717@nixpkgs.nixlore.dev>
In-Reply-To: <479084@nixpkgs.nixlore.dev>
References: <479084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479084#issuecomment-3736539717
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we still don’t have reliable ARI support, right?

I think the silent renew call here may be sufficient for ARI. 

a7f00013280416ce889d841e675526b8cb96a0ee
