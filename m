From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove admin user creation during installation
Date: Wed, 21 Oct 2026 14:45:17 +0000
Message-ID: <571775.c6318867169@nixpkgs.nixlore.dev>
In-Reply-To: <571775@nixpkgs.nixlore.dev>
References: <571775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571775#issuecomment-6318867169
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not rename the option and make it clear that it's an initial / one-time only thing? One thing I like about NixOS is the declarative deployment, and this feels like a step in the wrong direction.
