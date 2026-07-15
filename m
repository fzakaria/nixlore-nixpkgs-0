From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.3.0
Date: Wed, 15 Jul 2026 05:42:00 +0000
Message-ID: <542063.c4977254111@nixpkgs.nixlore.dev>
In-Reply-To: <542063@nixpkgs.nixlore.dev>
References: <542063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542063#issuecomment-4977254111
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird, maybe your XDG_DATA_DIRS variable has another value with share/backgrounds that is empty and before /run/current-system/sw/share, really not sure why this is happening
