From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Tue, 23 Sep 2025 01:44:07 +0000
Message-ID: <443639.r3255774661@nixpkgs.nixlore.dev>
In-Reply-To: <443639@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#pullrequestreview-3255774661
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add a desktop file. If the upstream did not provide one, use `copyDesktopItems`, and remember to enable it for handling EPUB mime type.
