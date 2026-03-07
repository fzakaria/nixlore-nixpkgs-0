From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Sat, 07 Mar 2026 23:32:45 +0000
Message-ID: <497541.c4017653587@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4017653587
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not and it can be whatever, i highly prefer something like "addonLibs". Makes it clear what its for, isnt close to the unrelated other group of things. 

But yes, i agree this is more hack than a clean solution. I would prefer to package addons, but i dont use any of them. So if anyone here does and wants them packaged, let us know, give us a list of addons worth packaging. 

How does the new addon store in EDMC affect this btw? i vaguely read that people can register their plugins to show up in EDMC with easy downloads as well. Not sure if that means they come in a format that requires no further attention or if we still have to package the libraries in the nix package.
