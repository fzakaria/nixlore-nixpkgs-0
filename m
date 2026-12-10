From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Thu, 10 Dec 2026 13:56:48 +0000
Message-ID: <584100.c7588351623@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#issuecomment-7588351623
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210135648.bL3YSeByaRNSv7Yjx40y_Z4hLIj7Uqdy8nX_DFE67aQ@z>

@sarahec I don't think a revert would work, though, because the changes depend on one-another. But I can do it anyway, if you think it's cleaner, no problem. I'll also incorporate what srhb changed in #600325 as they asked.
