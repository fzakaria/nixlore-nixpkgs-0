From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles-unwrapped: 65.4 -> 67.4
Date: Fri, 14 Aug 2026 11:44:20 +0000
Message-ID: <551930.c5292907746@nixpkgs.nixlore.dev>
In-Reply-To: <551930@nixpkgs.nixlore.dev>
References: <551930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551930#issuecomment-5292907746
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this happens or why it seem to only be a problem with `ProtoSoda`. Downloading `ProtoSoda` with the flatpak works correctly.

This issue aside, `umu` seem to work as expected. I have tested Metal Gear Solid (the GOG release) with `ge-proton9-27`. I had to specifically use an older proton version since the newer ones didn't work in this case, but I had similar issues outside of bottles where older games didn't work too well with recent versions of proton.
