From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored Chromium/Electron versions
Date: Fri, 18 Sep 2026 19:49:18 +0000
Message-ID: <559231.c5735366011@nixpkgs.nixlore.dev>
In-Reply-To: <559231@nixpkgs.nixlore.dev>
References: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231#issuecomment-5735366011
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor Please update nordpass. The version in-tree right now is using an EOL Electron version. I'd recommend devendoring Electron so that security patches are kept up-to-date.
