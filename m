From: "cfinn68916" <cfinn68916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Sat, 05 Dec 2026 08:36:13 +0000
Message-ID: <596297.c7435007078@nixpkgs.nixlore.dev>
In-Reply-To: <596297@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#issuecomment-7435007078
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `update.sh` be kept, even though an update will change the hash of the fixed-output derivation, and thus require a manual rebuild?
