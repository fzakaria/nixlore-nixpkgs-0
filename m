From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangojuice: 0.8.9 -> 1.0.0
Date: Thu, 01 Oct 2026 15:28:28 +0000
Message-ID: <565548.r5381563777@nixpkgs.nixlore.dev>
In-Reply-To: <565548@nixpkgs.nixlore.dev>
References: <565548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565548#pullrequestreview-5381563777
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good!

Just one thing, it appears that the license is now explicitly GPLv3 or-later (see https://github.com/radiolamp/mangojuice/pull/69). So we probably should update the meta.license to `gpl3Plus`.
