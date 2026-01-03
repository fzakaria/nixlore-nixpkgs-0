From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Sat, 03 Jan 2026 17:11:46 +0000
Message-ID: <475479.c3707212349@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3707212349
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warnings get missed, and most packages should just work with minor if any changes. Some of ‌these fixes are things that should have been fixed prior. Opting in for tens of thousands of packages would be a waste of time. This is just how gcc upgrades go.
