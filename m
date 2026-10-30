From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.wrapQtAppsHook: preset LANG to avoid bash 5.3 fixup-loop segfault on Darwin
Date: Fri, 30 Oct 2026 03:17:50 +0000
Message-ID: <542479.c6514103092@nixpkgs.nixlore.dev>
In-Reply-To: <542479@nixpkgs.nixlore.dev>
References: <542479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542479#issuecomment-6514103092
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to fix this in the bash side https://github.com/NixOS/nixpkgs/pull/565511
