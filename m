From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update to wxwidgets_3_3
Date: Mon, 14 Sep 2026 21:23:40 +0000
Message-ID: <560801.c5671003261@nixpkgs.nixlore.dev>
In-Reply-To: <560801@nixpkgs.nixlore.dev>
References: <560801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560801#issuecomment-5671003261
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this, this is sadly insufficient:
> The wxPython library was compiled against wxWidgets 3.2.11 but KiCad is using 3.3.3.  Python plugins will not be available.
