From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot: No GSettings schemas are installed on the system
Date: Wed, 24 Dec 2025 05:50:57 +0000
Message-ID: <471817.c3688760815@nixpkgs.nixlore.dev>
In-Reply-To: <471817@nixpkgs.nixlore.dev>
References: <471817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471817#issuecomment-3688760815
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well I updated, which seemingly fixed FreeCAD...

I take it back, this did not help. It seems that FreeCAD opens, but attempting to import something into a project fails as reported. I wonder if that also needs a GApps wrapper. Is this related to #467263?
