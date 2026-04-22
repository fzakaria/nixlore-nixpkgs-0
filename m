From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Wed, 22 Apr 2026 12:34:49 +0000
Message-ID: <510895.rc3123960510@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3123887412@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3123887412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3123960510
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,143 @@
> [...]
> +  MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
> +  ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
> +  WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
> +  ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
> +  OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
> +
> +  Modifications Copyright (c) 2026 Nixpkgs/NixOS contributors
> +  Licensed under the MIT License, the same license as the rest of Nixpkgs.

We cannot re-license the original code; that is a right reserved for the original author. The MIT and ISC licenses are compatible, so the current approach should be fine.
