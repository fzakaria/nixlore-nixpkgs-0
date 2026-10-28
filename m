From: "ckiyme" <ckiyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 28 Oct 2026 21:30:14 +0000
Message-ID: <575192.c6481152938@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6481152938
X-GitHub-Login: ckiyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#576651 seems to be the fix. It's available on unstable (not yet in stable) and I successfully rebuilt my Framework 13.
