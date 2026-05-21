From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:40:32 +0000
Message-ID: <522724.c4510936524@nixpkgs.nixlore.dev>
In-Reply-To: <522724@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#issuecomment-4510936524
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth, thanks for quick review! By the way, is it worth switching to make**Binary**Wrapper here?

UPD: did it, but feel free to suggest switching back to `makeWrapper`
