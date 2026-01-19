From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: drop `FamilyDisplayName`
Date: Mon, 19 Jan 2026 06:35:38 +0000
Message-ID: <465669.c3766658189@nixpkgs.nixlore.dev>
In-Reply-To: <465669@nixpkgs.nixlore.dev>
References: <465669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465669#issuecomment-3766658189
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do install git from nixpkgs but macOS really forces its own /usr/bin/git in front of the PATH and I have not found a good way to override that behavior. How do others force nixpkgs to be preferred over /usr/bin on macOS?
