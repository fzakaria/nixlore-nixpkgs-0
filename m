From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: add GPU drivers to LD_LIBRARY_PATH
Date: Sun, 21 Sep 2025 17:11:22 +0000
Message-ID: <444559.c3316128216@nixpkgs.nixlore.dev>
In-Reply-To: <444559@nixpkgs.nixlore.dev>
References: <444559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444559#issuecomment-3316128216
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add the `addDriverRunpath` hook directly to frigate instead?
