From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 10:16:22 +0000
Message-ID: <443059.c3291432842@nixpkgs.nixlore.dev>
In-Reply-To: <443059@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#issuecomment-3291432842
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the opposite order (otherwise the init commit alone won't function, because `lib.maintainers.EntranceJew` isn't defined in it yet)
