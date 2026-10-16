From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Fri, 16 Oct 2026 08:43:07 +0000
Message-ID: <571813.c6211637996@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6211637996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression which I do not consider blocking:
- [ ] `handbrake` didn't survive some ffmpeg changes
  https://hydra.nixos.org/build/349266371/step/1/log/tail
  Maintainers: @Anton-Latukha @wmertens
