From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 3.3.0 -> 4.0.4, switch to qt6
Date: Thu, 05 Feb 2026 19:26:53 +0000
Message-ID: <487224.c3855763699@nixpkgs.nixlore.dev>
In-Reply-To: <487224@nixpkgs.nixlore.dev>
References: <487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487224#issuecomment-3855763699
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could default it false and override on use in frescobaldi/package.nix, iirc that's allowed with frescobaldi not being in the python-packages set but not very confident on that.

Doesn't feel necessary to me though, could see if anyone else has input there.
