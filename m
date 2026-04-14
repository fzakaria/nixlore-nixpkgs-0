From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.neorg: 9.6 -> 9.6
Date: Tue, 14 Apr 2026 17:57:28 +0000
Message-ID: <510031.c4246049175@nixpkgs.nixlore.dev>
In-Reply-To: <510031@nixpkgs.nixlore.dev>
References: <510031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510031#issuecomment-4246049175
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For atomic history, the init of meta needs to be first commit (eval will fail because package doesn't exist)
