From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:31:48 +0000
Message-ID: <512100.c4426861641@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#issuecomment-4426861641
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried cross compiling from a Linux host? Out of curiosity, not needed for this PR

Have not tried yet, but can try tomorrow morning. So far everything has been with remote builders from a linux host -- i would think there's still somestuff in the stack that would result in 'exec error' from the mismatched platform, but i'll definitely verify
