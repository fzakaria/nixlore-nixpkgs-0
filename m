From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: avoid infinite recursion when overlaying binary packages
Date: Fri, 27 Nov 2026 20:08:43 +0000
Message-ID: <582310.r6092929447@nixpkgs.nixlore.dev>
In-Reply-To: <582310@nixpkgs.nixlore.dev>
References: <582310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582310#pullrequestreview-6092929447
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, sorry, I forgot about this... it's very sensible and it evaluates correctly. I suppose it now needs backporting to 26.11. My bad.

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
