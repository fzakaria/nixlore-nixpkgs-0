From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: Files called `manifest.json` other than the Home Assistant component manifest are attempted to be checked
Date: Sat, 09 Aug 2025 23:28:35 +0000
Message-ID: <429790.c3172232624@nixpkgs.nixlore.dev>
In-Reply-To: <429790@nixpkgs.nixlore.dev>
References: <429790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429790#issuecomment-3172232624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you intend to submit the hacs component, make sure to use `fetchFromGitHub` instead.
