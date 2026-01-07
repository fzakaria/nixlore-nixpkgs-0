From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: Create a minimal variant
Date: Wed, 07 Jan 2026 04:06:10 +0000
Message-ID: <477623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477623
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be useful to make a minimal variant (obs-studio-minimal?) without browser support, since that feature pulls in a modified `cef-binary` that's 2gb. Disabling scripting support might also make sense as well

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477623
