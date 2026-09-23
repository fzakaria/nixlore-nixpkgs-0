From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: Fix compilation and module test
Date: Wed, 23 Sep 2026 20:27:25 +0000
Message-ID: <565943.c5802383470@nixpkgs.nixlore.dev>
In-Reply-To: <565943@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943#issuecomment-5802383470
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(and about the error I have... I suspect it’s an issue with encoding auto-detection of CSV. Which is documented. I’ll move everything to json, will be easier to handle. Nothing specific to the new version, it was already an issue before.)
