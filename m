From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 2
Date: Thu, 16 Oct 2025 20:50:06 +0000
Message-ID: <452317.c3412795158@nixpkgs.nixlore.dev>
In-Reply-To: <452317@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317#issuecomment-3412795158
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For networkmanagerapplet should we pull in the [patch](https://gitlab.gnome.org/GNOME/network-manager-applet/-/merge_requests/167/) that got recently made instead of substituteInPlace like we do in https://github.com/NixOS/nixpkgs/pull/449426

I'm the one that made that MR, I say we wait for it to be merged and then we can just remove the patch altogether.
