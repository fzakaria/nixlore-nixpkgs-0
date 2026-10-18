From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 06:26:15 +0000
Message-ID: <575303.r5561739240@nixpkgs.nixlore.dev>
In-Reply-To: <575303@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#pullrequestreview-5561739240
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is there a reason why we shouldnt simply go with `-DOKULAR_UI="both"`?

https://invent.kde.org/graphics/okular/-/blob/master/CMakeLists.txt?ref_type=heads#L75-85
