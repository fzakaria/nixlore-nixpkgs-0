From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot: No GSettings schemas are installed on the system
Date: Tue, 23 Dec 2025 18:28:24 +0000
Message-ID: <471817.c3687564132@nixpkgs.nixlore.dev>
In-Reply-To: <471817@nixpkgs.nixlore.dev>
References: <471817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471817#issuecomment-3687564132
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well I updated, which seemingly fixed FreeCAD, but flameshot still breaks as reported. FWIW I have been seeing this happen for a while, but I never reported it earlier due to priorities elsewhere - this definitely goes back further than a month.

Thank you. I'll add a GApps wrapper and open a PR tomorrow. It's annoying to test when can't replicate the issue myself, but I'll at least check it doesn't break. That should resolve this issue too.
