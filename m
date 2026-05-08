From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Fri, 08 May 2026 05:54:08 +0000
Message-ID: <515614.c4403779254@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4403779254
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: [`?full_index=1` is only needed with `fetchpatch2`](https://github.com/NixOS/nixpkgs/commit/7c7fa82b6c27c8d9562f7e9d099845b47e91b7ee) so it's not needed here. I'm not sure why you needed to change the hash.
