From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.calindori: add missing Qt dep
Date: Tue, 18 Aug 2026 10:21:18 +0000
Message-ID: <553652.c5326838392@nixpkgs.nixlore.dev>
In-Reply-To: <553652@nixpkgs.nixlore.dev>
References: <553652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553652#issuecomment-5326838392
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, it's embedded as qrc, which qmllintHook doesn't find.
