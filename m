From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framework-led-matrix-monitor: init at 1.0.0
Date: Thu, 20 Nov 2025 13:57:01 +0000
Message-ID: <428617.c3558202486@nixpkgs.nixlore.dev>
In-Reply-To: <428617@nixpkgs.nixlore.dev>
References: <428617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428617#issuecomment-3558202486
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to upstream version 1.1.1 (tag v1.1.1 in timoteuszelle/led-matrix), which includes brightness/LED clamping and robustness fixes. Derivation now fetches v1.1.1 and adds the pynput dependency to match upstream’s pyproject.toml.
