From: "cfgrw" <cfgrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenetwork-filesharing: fix recognizing smbd service
Date: Thu, 18 Jun 2026 08:24:43 +0000
Message-ID: <532772.c4739648035@nixpkgs.nixlore.dev>
In-Reply-To: <532772@nixpkgs.nixlore.dev>
References: <532772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532772#issuecomment-4739648035
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, has the service name changed upstream? I distinctly remember fixing this before and it working.

Status checks for the smbd service were recently added upstream:
https://invent.kde.org/network/kdenetwork-filesharing/-/commit/7a5f26b9b4528f25d4ccd62867cc12a7d77ae170
