From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: binary missing from PATH
Date: Mon, 13 Oct 2025 22:01:49 +0000
Message-ID: <449638.c3399185846@nixpkgs.nixlore.dev>
In-Reply-To: <449638@nixpkgs.nixlore.dev>
References: <449638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449638#issuecomment-3399185846
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nekowinston! Thanks so much for fixing this :) A bit random but this breakage actually ended up inspiring me to build a tool to help myself bisect Nixpkgs channel history: https://github.com/samestep/npc

I wanted to check with you because I'm currently using a terminal recording of bisecting this Wasmtime breakage as an example at the top of my README. Is that OK?
