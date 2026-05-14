From: "flabbet" <flabbet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Thu, 14 May 2026 08:23:37 +0000
Message-ID: <516773.c4448986952@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4448986952
X-GitHub-Login: flabbet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can guys check how how it is done in flathub version. Build requires offline access to sources, so nuget packages needs to be specified upfront https://github.com/flathub/net.pixieditor.PixiEditor

`output-sources.json` contains all dependencies links
