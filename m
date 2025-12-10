From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 24.1std.0.1077 -> 25.1std.0.1129
Date: Wed, 10 Dec 2025 22:18:50 +0000
Message-ID: <469684.c3639191723@nixpkgs.nixlore.dev>
In-Reply-To: <469684@nixpkgs.nixlore.dev>
References: <469684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469684#issuecomment-3639191723
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, please separate functional from non-functional changes, e.g.

* quartus-prime-lite: run nixfmt (or clean up/whatever)
* quartus-prime-lite: X -> Y (the version bump, and only what's needed to do the version bump)
