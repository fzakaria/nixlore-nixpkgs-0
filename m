From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: k3s_1_33 -> k3s_1_34
Date: Sat, 18 Oct 2025 13:10:05 +0000
Message-ID: <453222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453222
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: k3s_1_33 -> k3s_1_34

https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.34.md

https://github.com/k3s-io/k3s/releases/tag/v1.34.1%2Bk3s1

Since `k3s_1_34` is now available in nixpkgs, we all can test it in our clusters, whenever you think this version bump is fine, please approve this PR.

I have `v1.34.1+k3s1` running in my RPi4 cluster without issues so far.

CC @NixOS/k3s

---
GitHub: https://github.com/NixOS/nixpkgs/pull/453222
base-commit: 5eebacc0670bea802014acea9775cbd6a58ea84a
