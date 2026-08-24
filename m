From: "markus-mullvad" <markus-mullvad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: Add iproute2 to runtime dependencies
Date: Mon, 24 Aug 2026 08:19:03 +0000
Message-ID: <529475.c5392515130@nixpkgs.nixlore.dev>
In-Reply-To: <529475@nixpkgs.nixlore.dev>
References: <529475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529475#issuecomment-5392515130
X-GitHub-Login: markus-mullvad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone. FYI, `iproute2` is no longer a runtime dependency as of https://github.com/mullvad/mullvadvpn-app/pull/10794. The commit will be part of the future 2026.6 release.
