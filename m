From: "EndCredits" <EndCredits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for blast on darwin
Date: Fri, 15 May 2026 15:56:35 +0000
Message-ID: <520365.c4461283631@nixpkgs.nixlore.dev>
In-Reply-To: <520365@nixpkgs.nixlore.dev>
References: <520365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520365#issuecomment-4461283631
X-GitHub-Login: EndCredits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review. Regarding the first issue, I believe simply removing the fix is ​​sufficient, as it doesn't affect builds or functionality and can be ignored. Regarding the second issue, adding this optional dependency would be better. Therefore, we did so in this new squashed commit. Apologies for the numerous force pushes, and thank you again for your patience.
