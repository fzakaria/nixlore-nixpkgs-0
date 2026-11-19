From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] libreoffice-still: mark as vulnerable, libreoffice-fresh: 26.2.1.2 -> 26.2.7.3
Date: Thu, 19 Nov 2026 12:45:36 +0000
Message-ID: <589828.c7009507779@nixpkgs.nixlore.dev>
In-Reply-To: <589828@nixpkgs.nixlore.dev>
References: <589828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589828#issuecomment-7009507779
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `libreoffice-collabora` 25.04 also EOL? It seems to still have updates: https://www.collaboraonline.com/collabora-online-25-04-release-notes/
Nonetheless, it should be updated to 26.04 at some point: https://github.com/NixOS/nixpkgs/issues/557042

Perhaps the version check needs to be changed to exclude it?
