From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Mon, 20 Apr 2026 18:33:58 +0000
Message-ID: <433137.c4283351546@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-4283351546
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @rgoldberg 
Thanks for checking in. It looks like latest nixpkgs has `mas` version `6.0.1` now.

I only mention `mas` here because we're unpacking the `.pkg` file with p7zip and as part of this we'll be moving to `_7zz` instead.
