From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.calligra: crashes on launch
Date: Thu, 25 Sep 2025 06:33:15 +0000
Message-ID: <445940.c3332382525@nixpkgs.nixlore.dev>
In-Reply-To: <445940@nixpkgs.nixlore.dev>
References: <445940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445940#issuecomment-3332382525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like kirigami is missing in the wrapper. Can you test if adding that resolves your issue? I cannot test this as it already exists on KDE.
