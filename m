From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] valent: 1.0.0.alpha.46-unstable-2024-10-26 -> 1.0.0.alpha.48
Date: Tue, 21 Oct 2025 16:55:00 +0000
Message-ID: <454263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454263
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Valent to the latest alpha release (v1.0.0.alpha.48).

## Changelog
- Support connecting to devices by IP address
- Support compose mode and grab release for input remote  
- Support mounting specific SFTP volumes
- Async improvements for connections, transfers, and mDNS
- Various bug fixes

## Testing
Tested locally with `nix build .#valent`.

Release notes: https://github.com/andyholmes/valent/releases/tag/v1.0.0.alpha.48

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454263
base-commit: 9ecae119b7821538b050183ad5abee0b97ca4f2a
