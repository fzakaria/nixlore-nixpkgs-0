From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: revert default PIE changes
Date: Fri, 14 Nov 2025 16:07:03 +0000
Message-ID: <461615.c3533473560@nixpkgs.nixlore.dev>
In-Reply-To: <461615@nixpkgs.nixlore.dev>
References: <461615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461615#issuecomment-3533473560
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you merge it within the next few hours, it can go directly to `staging-next` and doesn't need backports. Otherwise (as we are time-constrained) please merge to `staging` and backport to `staging-25.11`, but then it won't be in the initial release
