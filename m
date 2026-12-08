From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:42:02 +0000
Message-ID: <598551.r6237827498@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#pullrequestreview-6237827498
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208094202.FmV44KZwB93suWxQDOwMPq9en7sxUTuf_jC4mIVsk4o@z>

nvibrant looks good, but i agree with adam's comments on the other modules
