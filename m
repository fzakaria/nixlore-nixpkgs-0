From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-maker: fix patchelf order to prevent startup crash
Date: Thu, 29 Oct 2026 18:37:15 +0000
Message-ID: <579438.c6505233062@nixpkgs.nixlore.dev>
In-Reply-To: <579438@nixpkgs.nixlore.dev>
References: <579438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579438#issuecomment-6505233062
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in patchelf: https://github.com/NixOS/patchelf/pull/672
