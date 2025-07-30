From: "joakimlemb" <joakimlemb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: libpam-pwdfile-rs (or libpam-pwdfile)
Date: Wed, 30 Jul 2025 15:33:56 +0000
Message-ID: <429632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429632
X-GitHub-Login: joakimlemb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package
This is a rust port of https://github.com/tiwe-de/libpam-pwdfile. 
It is a PAM module that allows you to authenticate against a password file. 
Passwords should be hashed with sha512sum

An example use case of this package is to use it with KDE to provide a PIN to unlock a lock screen: https://blog.fancypi.cn/blog/pin_login_in_kde.html

### Source URL
https://github.com/Supernovatux/libpam-pwdfile-rs

### License
MIT

### I assert that this issue is relevant for Nixpkgs
* [x]  I assert that this package does not yet exist in an open pull request or in Nixpkgs Unstable.
* [x]  I assert that this is not a duplicate of any known issue.
* [x]  I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429632
