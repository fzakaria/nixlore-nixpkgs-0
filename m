From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.solarman: use alternative component
Date: Fri, 19 Dec 2025 11:11:46 +0000
Message-ID: <471998.c3674656360@nixpkgs.nixlore.dev>
In-Reply-To: <471998@nixpkgs.nixlore.dev>
References: <471998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471998#issuecomment-3674656360
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are willing to break existing users (which might not be too many) we could just replace the package here. I personally don't see a reason to use the other component, as this one offers all the same features but with better compatibility.
