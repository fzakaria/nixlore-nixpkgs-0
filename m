From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.moonraker: 1.13.4 -> 1.13.4-unstable-2026-10-23
Date: Thu, 29 Oct 2026 18:32:18 +0000
Message-ID: <580626.c6505120284@nixpkgs.nixlore.dev>
In-Reply-To: <580626@nixpkgs.nixlore.dev>
References: <580626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580626#issuecomment-6505120284
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the moonraker-api update includes breaking changes, this is effectively a leaf package, so I think this doesn't really matter for the release. Also, the breaking changes are fairly minor: https://github.com/cmroche/moonraker-api/blob/main/CHANGELOG.md
