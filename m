From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.full: No .desktop files generated
Date: Mon, 08 Sep 2025 07:43:00 +0000
Message-ID: <441135.c3265011792@nixpkgs.nixlore.dev>
In-Reply-To: <441135@nixpkgs.nixlore.dev>
References: <441135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441135#issuecomment-3265011792
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the Arch-Linux package `qt6-tools` does provide the desktop files for `assistant`, `designer`, `linguist`, and `qdbusviewer`

There does exist a `kdePackages.qttools` but that one **also** doesn't generate the desktop files. But that is for a separate bug report I guess? Or is that more of a feature request?
