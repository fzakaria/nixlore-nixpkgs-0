From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressDrv: add an option to remove compressed sidecars if larger
Date: Wed, 19 Aug 2026 16:33:07 +0000
Message-ID: <553656.c5345082153@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656#issuecomment-5345082153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on how this is used and configured, it could be that the web server like nginx then instead compresses the files on the fly. So I think this should be an option.
