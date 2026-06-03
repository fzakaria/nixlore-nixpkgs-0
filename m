From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] usbmuxd: 1.1.1+date=2023-05-05 -> 1.1.1+date=2025-12-06
Date: Wed, 03 Jun 2026 16:25:42 +0000
Message-ID: <468076.c4614549424@nixpkgs.nixlore.dev>
In-Reply-To: <468076@nixpkgs.nixlore.dev>
References: <468076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468076#issuecomment-4614549424
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change solves CVE-2025-66004 for `usbmuxd`

 - https://bugzilla.opensuse.org/show_bug.cgi?id=1254302
 - https://github.com/libimobiledevice/usbmuxd/issues/272
 - https://github.com/libimobiledevice/usbmuxd/commit/3ded00c9985a5108cfc7591a309f9a23d57a8cba
