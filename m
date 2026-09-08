From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Tue, 08 Sep 2026 04:06:42 +0000
Message-ID: <560590.r5137199249@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#pullrequestreview-5137199249
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spot-testing:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560590 --package mongodb --package mir --package lomiri.qtmir --package lomiri.hfd-service --package lomiri-qt6.deviceinfo --package miriway --package calamares --package lomiri.lomiri-session --package qtcreator --package yaml-cpp --package openmw --package lomiri.deviceinfo --package mir_2_15 --package krita --package starship-sf64 --package miracle-wm --package lomiri.lomiri-system-settings --package freecad --package blender --package vtk --package lomiri.lomiri --package lomiri.lomiri-system-settings-unwrapped`
Commit: `fb38a17144532711c700752d3a9cbb8bfe66a979`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- blender
- calamares
- freecad
- krita
- lomiri-qt6.deviceinfo
- lomiri.deviceinfo
- lomiri.hfd-service
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.qtmir
- mir
- mir_2_15
- miracle-wm
- miriway
- mongodb
- openmw
- qtcreator
- starship-sf64
- vtk
- yaml-cpp

Also successfully built all of the above packages' `.passthru.tests`. As far as my storage permits me to test things, this seems functionally fine now.
