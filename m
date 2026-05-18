From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add uki support
Date: Mon, 18 May 2026 17:24:42 +0000
Message-ID: <471408.c4480147467@nixpkgs.nixlore.dev>
In-Reply-To: <471408@nixpkgs.nixlore.dev>
References: <471408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471408#issuecomment-4480147467
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just remove the bootspec extension from the patch and build all generations as UKIs when the option is set?
Should there be an option to force generation of fallback entries?
Should there be an option to show the fallback entries on UEFI?
