From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_123: init at 12.3.4
Date: Thu, 12 Nov 2026 02:30:47 +0000
Message-ID: <534850.c6812630605@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-6812630605
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thumbs up was basically that I agree and it is a good idea to make `strictDeps` and `__structuredAttrs` enabled conditionally for new version. Based on my tests this is already good to merge but if new version was recently announced we might just as well wait for it and update this to latest patch.
