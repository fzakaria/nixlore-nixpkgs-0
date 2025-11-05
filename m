From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Wed, 05 Nov 2025 13:07:30 +0000
Message-ID: <451068.c3491112705@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3491112705
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great! After this is merged, we could optionnaly make a `programs.winboat.enable` NixOS option that enables docker and adds winboat to `environment.systemPackages`. Do you see something else that the module should do?

Wouldnt `virtualisation.winbaot.enable` make more sense since it is well virtualisation?
