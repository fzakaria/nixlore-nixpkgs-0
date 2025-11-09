From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord(-vencord): bump electron to v37
Date: Sun, 09 Nov 2025 05:21:04 +0000
Message-ID: <459739.c3507540333@nixpkgs.nixlore.dev>
In-Reply-To: <459739@nixpkgs.nixlore.dev>
References: <459739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459739#issuecomment-3507540333
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's to be expected; the update script will only do something if upstream releases a new version. When that happens, it will update the pinned electron version to whatever upstream sets it to.
