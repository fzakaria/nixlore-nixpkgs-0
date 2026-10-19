From: "Atilil" <Atilil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: backport DisplayLink/evdi hotplug fix
Date: Mon, 19 Oct 2026 20:28:27 +0000
Message-ID: <576098.c6276613241@nixpkgs.nixlore.dev>
In-Reply-To: <576098@nixpkgs.nixlore.dev>
References: <576098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576098#issuecomment-6276613241
X-GitHub-Login: Atilil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running aquamarine 0.12.x (which includes this fix) on 26.05 NixOs for something around ~2 months, with a Dell D6000 DisplayLink dock. It solved my issue: monitors now re-attach correctly on hotplug and after resume
