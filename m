From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 580.142 -> 595.58.03
Date: Fri, 27 Mar 2026 19:05:07 +0000
Message-ID: <503107.c4144660773@nixpkgs.nixlore.dev>
In-Reply-To: <503107@nixpkgs.nixlore.dev>
References: <503107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503107#issuecomment-4144660773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was kind of intentional, since we keep having to add more aliases and it is getting a bit much. But I believe the `linxuPackages.nvidiaPackages.*` attributes don't get indexed on search.nixos.org.....

Maybe we use recurseIntoAttrs on it?
