From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: bloodhound-ce
Date: Thu, 24 Jul 2025 02:01:29 +0000
Message-ID: <427939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427939
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

The current bloodhound package in nixpkgs refers to version 4.3.1, which is the legacy GUI version of BloodHound, which is deprecated since 2023. It may be useful to keep this package anyway, because some ingestors produce files which are only working with this version of bloodhound.

However, the BloodHound project has moved to a new web-based architecture. It's being shipped as bloodhound-ce and it would be great to have this in nixpkgs too.

### Upstream homepage
https://specterops.io/bloodhound-community-edition/

### Source URL
https://github.com/SpecterOps/BloodHound

### License
Apache-2.0

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an open pull request or in Nixpkgs Unstable.
- [x] I assert that this is not a duplicate of any known issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---

mention #81418

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427939
