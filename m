From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Thu, 02 Apr 2026 22:55:58 +0000
Message-ID: <502690.c4180901483@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4180901483
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the issue with using Android libldac (which that seems to be a downstream of) is the lack of non-Android build system.
