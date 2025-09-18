From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: koboldcpp: fail to run since tkinter is built separatly
Date: Thu, 18 Sep 2025 16:48:38 +0000
Message-ID: <444062.c3308521397@nixpkgs.nixlore.dev>
In-Reply-To: <444062@nixpkgs.nixlore.dev>
References: <444062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444062#issuecomment-3308521397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a permission error in your system at first glance. Can you make sure these paths are readable/accessible?
