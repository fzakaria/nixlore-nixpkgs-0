From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.lix_2_90: drop
Date: Wed, 03 Sep 2025 22:19:26 +0000
Message-ID: <439941.r3182693892@nixpkgs.nixlore.dev>
In-Reply-To: <439941@nixpkgs.nixlore.dev>
References: <439941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439941#pullrequestreview-3182693892
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

yup. there is likely even more junk that can be removed from the common code that's conditional on version btw.

but i don't think we're gonna fix the build of 2.90 so this change seems reasonable to me.

Reviewed-by: lf- <lf-@users.noreply.github.com>
