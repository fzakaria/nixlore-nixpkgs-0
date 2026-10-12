From: "womeier" <womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.wasmcert: release 2.2.1
Date: Mon, 12 Oct 2026 20:50:57 +0000
Message-ID: <573363.c6132388740@nixpkgs.nixlore.dev>
In-Reply-To: <573363@nixpkgs.nixlore.dev>
References: <573363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573363#issuecomment-6132388740
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current CertiRocq only builds with WasmCert 2.2.0, so fix the version
(we'll try to better respect semver with WasmCert in the future)
