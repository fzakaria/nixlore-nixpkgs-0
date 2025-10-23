From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: musescore
Date: Thu, 23 Oct 2025 16:10:33 +0000
Message-ID: <454746.c3437875742@nixpkgs.nixlore.dev>
In-Reply-To: <454746@nixpkgs.nixlore.dev>
References: <454746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454746#issuecomment-3437875742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this is an issue with Qt6.10 that was merged just a ~day ago. I'm working on a fix with upstream here:

- https://github.com/musescore/MuseScore/pull/30667
