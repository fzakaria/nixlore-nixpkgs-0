From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Wed, 11 Feb 2026 10:09:24 +0000
Message-ID: <488750.rc2792419631@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2783658336@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2783658336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2792419631
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix

that's not what i pointed at, i meant calling `autoPatchelf` -- THAT is done by the hook
