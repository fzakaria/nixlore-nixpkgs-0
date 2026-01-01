From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rewaita: 1.0.8 ->1.1.0; python3Packages.fortune: init at 1.1.2
Date: Thu, 01 Jan 2026 00:47:05 +0000
Message-ID: <474571.c3703114885@nixpkgs.nixlore.dev>
In-Reply-To: <474571@nixpkgs.nixlore.dev>
References: <474571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474571#issuecomment-3703114885
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It used to work fine in the previous version?
> 
> from my testing it launches on commit `eb10ef6`, but doesn't on commit `d5db78d`. it's possible this is just an upstream issue.

I think so as it works in Gnome and we didn't change anything in pygobject, try the flatpak
