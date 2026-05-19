From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenImageIO: Signed integer overflow in SwapRGBABytes loop index leads to out-of-bounds read/write in DPX ABGR decoder
Date: Tue, 19 May 2026 15:03:52 +0000
Message-ID: <520454.c4489105132@nixpkgs.nixlore.dev>
In-Reply-To: <520454@nixpkgs.nixlore.dev>
References: <520454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520454#issuecomment-4489105132
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openimageio 3.1.13.1 has been backported to stable (https://github.com/NixOS/nixpkgs/pull/521871)
