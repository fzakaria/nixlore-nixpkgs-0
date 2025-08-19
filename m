From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reproducible builds: build date leaks into compressed manpages
Date: Tue, 19 Aug 2025 07:55:57 +0000
Message-ID: <434930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434930
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a regression we're seeing across a bunch of packages, for instance: 
 
* #434926 
* #434925 
* #434928 
* #434931 
* #434932 
* #434938 
* #434954 
* #434960

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434930
