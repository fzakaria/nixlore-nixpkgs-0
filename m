From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crash on start
Date: Sun, 07 Dec 2025 23:52:49 +0000
Message-ID: <465801.c3623819103@nixpkgs.nixlore.dev>
In-Reply-To: <465801@nixpkgs.nixlore.dev>
References: <465801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465801#issuecomment-3623819103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some app or setting of you must set LD_LIBRARY_PATH. Plasma is not setting that.
