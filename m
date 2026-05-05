From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Tue, 05 May 2026 02:40:24 +0000
Message-ID: <514937.c4376175875@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4376175875
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I am aware I can override the option. :roll_eyes: 

I'm not against extraPackages functionality, I just think it should be empty by default instead of installing packages by default. Adding these defaults now will install these packages for every existing niri user.
