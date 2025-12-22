From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Mon, 22 Dec 2025 22:30:12 +0000
Message-ID: <472749.c3684413824@nixpkgs.nixlore.dev>
In-Reply-To: <472749@nixpkgs.nixlore.dev>
References: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749#issuecomment-3684413824
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try this patch (without overriding imagemagick)?
https://github.com/NixOS/nixpkgs/pull/472230
