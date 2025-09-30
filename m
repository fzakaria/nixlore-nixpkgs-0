From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add esch
Date: Tue, 30 Sep 2025 03:23:18 +0000
Message-ID: <447320.c3349794470@nixpkgs.nixlore.dev>
In-Reply-To: <447320@nixpkgs.nixlore.dev>
References: <447320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447320#issuecomment-3349794470
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! Love to see you wanna contribute.

However, i doubt this PR will be merged, since it is expected to add yourself as a maintainer only when you are gonna be added to the maintainer list of a specific package as well. Specifically with a separate commit like in this PR. So one PR, two commits, one for adding you as a maintainer in the list, and the other with the package update or whatever it is, with you in the maintainers meta section. 

Take a look at this PR as an example of this rule being enforced: #446156

If this is a prerequisite of another PR, please add this commit to the other PR instead.
