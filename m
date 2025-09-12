From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.14 -> 2.0.15
Date: Fri, 12 Sep 2025 09:33:22 +0000
Message-ID: <441891.c3284524424@nixpkgs.nixlore.dev>
In-Reply-To: <441891@nixpkgs.nixlore.dev>
References: <441891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441891#issuecomment-3284524424
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you guys try updating anything?
I found it has a huge regression, preventing me from updating any firmware: https://github.com/fwupd/fwupd/issues/9231
I tested the fix already and added a patch to nixpkgs: https://github.com/NixOS/nixpkgs/pull/442316
