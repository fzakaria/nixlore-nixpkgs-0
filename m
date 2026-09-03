From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/open-interpreter: reinit at 0.0.40
Date: Thu, 03 Sep 2026 13:27:57 +0000
Message-ID: <558470.c5526538706@nixpkgs.nixlore.dev>
In-Reply-To: <558470@nixpkgs.nixlore.dev>
References: <558470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558470#issuecomment-5526538706
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried packaging the rust version in #559493 this is more for discussion, happy to let you do it in this pr, or happy to add you as a maintainer there. happy to discuss anything basically.

holy moly happysalada thats a lot of work you put in, I appreciate the effort and I'll be happy to help you out as a maintainer in that package but I have to say that's too much work and management for us and only makes things complex. It's why I picked appimage over native building, with appimage we only manage the hash, icons, program binary and runtime deps all within a single package file and more easily than the rust hell you're going to put us in TwT. I'll be happy to have you here with me in this appimage version, I have a feeling we'll be more happy here :))))))
