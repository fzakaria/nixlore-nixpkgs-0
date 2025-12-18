From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.urllib3 & awscli2: CVE-2025-66418 + CVE-2025-66471
Date: Thu, 18 Dec 2025 13:59:23 +0000
Message-ID: <470151.c3670418696@nixpkgs.nixlore.dev>
In-Reply-To: <470151@nixpkgs.nixlore.dev>
References: <470151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470151#issuecomment-3670418696
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed for unstable #469041 and for nixos-25.11 in #472026, both need to transition staging. Was not in a hurry, because we just missed staging-25.11.

Won't fix for nixos-25.05.
