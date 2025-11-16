From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice: incompatible with updated rabbitmq
Date: Sun, 16 Nov 2025 11:23:38 +0000
Message-ID: <462198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462198
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current onlyoffice and rabbitmq on nixos-unstable are incompatible.
Cause: https://github.com/amqp-node/amqplib/issues/791
The nodejs ampq lib is being updated with this onlyoffice release.

_Originally posted by @MarcelCoding in https://github.com/NixOS/nixpkgs/issues/418459#issuecomment-3537359464_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462198
