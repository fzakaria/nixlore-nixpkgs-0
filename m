From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sniffnet Bug: libpcap error: Attempt to create packet socket failed - CAP_NET_RAW may be required
Date: Thu, 16 Apr 2026 15:24:59 +0000
Message-ID: <510631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510631
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting `Sniffnet version 1.4.2` causes the following error:

`libpcap error: Attempt to create packet socket failed - CAP_NET_RAW may be required`

https://github.com/user-attachments/assets/d697c347-9942-4020-96e1-b9f9e5546231

I am using the latest `NixOS 25.11`, here is my system:

https://github.com/user-attachments/assets/c179f865-77ff-46de-92d3-c01f5f16a6b8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510631
