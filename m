From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Tue, 13 Oct 2026 21:54:33 +0000
Message-ID: <572437.r5510469427@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#pullrequestreview-5510469427
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes I checked, version, Wayland and XWayland do be working for be aswell. I do not need QT_STYLE_OVERRIDE or anything.
Actually, before I had some Rendering artifacts when using Wayland, overriding with QT_QPA_PLATFORM=xcb solved that. I don't have to do that anymore, so improvemnt.
So... lgtm

Reviewed-by: Panakotta00 <Panakotta00@users.noreply.github.com>
