From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: COSMIC Desktop 1.12.0 has issues after updating from 1.11.0
Date: Thu, 10 Dec 2026 20:59:57 +0000
Message-ID: <600424.c7600278331@nixpkgs.nixlore.dev>
In-Reply-To: <600424@nixpkgs.nixlore.dev>
References: <600424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600424#issuecomment-7600278331
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210205957.BLLmlUvG60F7XqCgvZqws1iO0qi6RCq1BLvaRYWS-W0@z>

Probably the configs in $XDG_CONFIG_HOME are taking precedence, ~~you will need to fix the paths, log out and login again to fix it probably~~
