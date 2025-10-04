From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [25.05] simplex-chat-desktop: 6.3.3 -> 6.4.5
Date: Sat, 04 Oct 2025 21:34:10 +0000
Message-ID: <448168.r3302083404@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168#pullrequestreview-3302083404
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Just an FYI: you could have avoided the cherry-pick warning by cherry-picking all of the version bumps (i.e. `git cherry-pick -x a11eec51b56c3318abff15ef8d557e8127014b6b (rest of bumps here...) 88c5e8e63d334a703b8867179088c9be8d8baa32`)

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
