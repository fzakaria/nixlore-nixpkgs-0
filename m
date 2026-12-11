From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Fri, 11 Dec 2026 09:32:43 +0000
Message-ID: <580470.c7616148571@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-7616148571
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@rub-br](https://github.com/rub-br) have you checked that this works when loaded (I still mostly use strace and forgot parts of what I learned when trying sysdig, so if you are a sysdig user, you might have a usecase handy while I don't)?

Sorry, I totally forgot about this, but I've tested the core functionality and everything seems to work, I've been mostly using `csysdig` for my workflow and as far as I can tell everything works for the.
