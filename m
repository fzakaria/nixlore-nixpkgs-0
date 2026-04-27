From: "MrFaul" <MrFaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 27 Apr 2026 11:14:39 +0000
Message-ID: <502388.c4326498433@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4326498433
X-GitHub-Login: MrFaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inbuild OTBR support is all over the product page,
sry to be blunt but RTFM.

We shouldn't hijack this thread with device specifics, it would have no end.
I managed to get old ConBee II running, I'm sure you'll figure it out too.

Oh but one important side note, be sure you pass BT to your Matter server <- this should be included in the wiki stub.
Commissiong might fail otherwise.
