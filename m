From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] emacs: 30.1 -> 30.2
Date: Fri, 15 Aug 2025 06:38:09 +0000
Message-ID: <433863.c3190769685@nixpkgs.nixlore.dev>
In-Reply-To: <433863@nixpkgs.nixlore.dev>
References: <433863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433863#issuecomment-3190769685
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wonder if we should forward-port the remaining patch to `nixos-unstable` 🤔.
> 
> Which patch do you mean? And what do you mean by forward-port?

Sorry, my mistake. I thought that `inhibit-lexical-cookie-warning-67916.patch` was only present in `stable`, but I can see now that (unsurprisingly) is also present in `nixos-unstable`.
