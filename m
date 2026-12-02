Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37486.1796223350000982875
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:55:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=JCh6Pcas;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CCFC31A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A1D0B6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3915F11EA1B4A;
	Wed, 02 Dec 2026 15:55:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223347; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=iazlHcMhhiIb+t4Bz8gft0GD0zjVBmiIz1fMdzVJyP0=;
	b=JCh6Pcass41EzscGRX5oqq4ENGh12LS9vxQMyHOC/DGd6Elr1qN2LyhaZaPoepe5RLGkJS
	de8HFkb50XiyCwBXSaYQ6jM6FFlidUBcsfLE8/pNFbzjIrHCunHQUZ3P5rZt/K0Un4BowX
	LmURj1KMn3lewXbS6MuUOoh2sk/XjAkvRU+zOWNUZTddTbLcieV5fJdh4acd9T22EtqX9l
	YV/p/CZXfpR29AITXPTtnN7rxx9mO0w04S5cobPKUHso9Xl5LcC/Djx43MR0HmVRvOsWs3
	wpI2w7tLK3nE/+B3wAmnlPzzJrQWtUdt/vp6Cmz/sAzANY16Ko09zep3O81DbA==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 00/18] docs: refresh after layer configuration format
 changes
Date: Wed, 02 Dec 2026 15:55:35 +0100
Message-Id: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMT3ZzEytQi3eT8vDRdiIJi3URzc1NjC0OzNNNEAyWgxoKi1LTMCrC
 h0bEQfnFpUlZqcgnIJKXaWgCY4dDUdgAAAA==
X-Change-ID: 20261124-layer-conf-changes-a7753816f5a0
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2817;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=tyIMAaFoApzX4ZrPtmE128WxnMbxh7QWCI9GZoQRfrs=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFreVhzRENuGChQ7Lf/8CuWbR+vWQis4uzW2
 CtfZ8Chj6OJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxawAKCRDRgEFAKaOo
 NlNcEADGPyvm9ik/1C52CMGzclzD4EPX6//3eviGtsODDFgvzcvr2DSaifQCjvHiy3Tk5X9f/8K
 Wtr5E9RRTJQ3agWHyWGLgvGDPx+qBIXbxfS6qKiVnaG39qn1DIcDK4Z6bFBrSdXxY5RA5vHNtHC
 xoM1RxygAad1LiZS0osa1LbsSZIuO3dnRRnCqYD2JMcOMRGnbeYdm3AEGgZafzIYKMdhaSdNVXE
 2RSdDlz46WAtGZBqcS4DKlCQjzuDTNswczPTezxwzXJGlLIvqZPNTpaa44c66buEBzVJjZbkDMk
 fXROxIdIekfS2Wh1g+05pDwJJLSud9pWezounAOH5zml+BS8XZt7+augnzQD8XXOFNPPa7sG2Dw
 EY8Yfro5C4mkY6rezLXN2mU/AfeiddwMCSvX1ASKwdWXJp2W/kdgQ6MQ4kuG6T3DfzVcUNpyZsC
 p3qln971aZ9fdCm/qgFIEP5pELS9SswWDWraExOv2lNWyHeDYPVt0FMe6ag6ZHuHlwYB8EWQJqb
 0EtJ+yDfzA4blj+8wLTwvO9UWlK02+3NS959HLvPzrUDbbvzOqA45o6fr9FQqXo667PpJHhaBks
 VqPbU7au5eut3zc41GESDihRp99cIZO1GFIZ1FykFQyNxJ/T+1dHPOpSgnFsgfFsfEjIrHaw7f3
 hlu01d47OgbN3SQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:55:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10887

This series depends on:
https://lore.kernel.org/r/20261202-layer-conf-doc-changes-v1-0-266a5f5d51ad@bootlin.com

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (18):
      ref-manual/layers.rst: add document
      ref-manual/variables.rst: BBFILES: refresh the definition
      ref-manual/variables.rst: drop obsolete BBFILE* variables
      ref-manual/variables.rst: drop LAYERDIR_RE
      ref-manual/variables.rst: link bitbake-specific to the bitbake manual
      ref-manual/variables.rst: document LAYER_FRAGMENTS_OPTED_OUT/LAYER_FRAGMENT_RECOMMENDS_ANY
      migration-guides/migration-6.2.rst: add section on now layer format
      migration-guides/migration-6.2.rst: add a section on the new core layer names
      dev-manual/layers.rst: remove a leftover poky repo reference
      dev-manual/layers.rst: refresh after layer configuration format changes
      bsp-manual/bsp.rst: remove obsolete layer.conf references
      kernel-dev/common.rst: remove obsolete layer.conf references
      docs-wide: rename core/* fragments to oe-core/*
      dev-manual/creating-fragments.rst: remove obsolete BBFILE_COLLECTIONS reference
      dev-manual/licenses.rst: refresh obsolete bblayers.conf.sample example
      dev-manual/new-recipe.rst: remove obsolete BBFILES statement
      security-manual/vulnerabilities.rst: rename core -> oe-core in JSON snippet
      test-manual/runtime-testing.rst: fix wrong BBPATH statements

 documentation/brief-yoctoprojectqs/index.rst      |   4 +-
 documentation/bsp-manual/bsp.rst                  |  88 +-------
 documentation/dev-manual/creating-fragments.rst   |   4 +-
 documentation/dev-manual/layers.rst               | 244 ++++------------------
 documentation/dev-manual/licenses.rst             |   7 -
 documentation/dev-manual/new-recipe.rst           |  17 +-
 documentation/dev-manual/poky-manual-setup.rst    |   2 +-
 documentation/kernel-dev/common.rst               |  42 +---
 documentation/migration-guides/migration-2.7.rst  |   2 +-
 documentation/migration-guides/migration-3.4.rst  |   2 +-
 documentation/migration-guides/migration-6.2.rst  | 150 +++++++++++++
 documentation/ref-manual/classes.rst              |   2 +-
 documentation/ref-manual/fragments.rst            |  60 +++---
 documentation/ref-manual/index.rst                |   1 +
 documentation/ref-manual/layers.rst               | 148 +++++++++++++
 documentation/ref-manual/variables.rst            | 199 ++++--------------
 documentation/security-manual/vulnerabilities.rst |   6 +-
 documentation/test-manual/runtime-testing.rst     |  13 +-
 18 files changed, 442 insertions(+), 549 deletions(-)
---
base-commit: 4e2bc8f6e8f58376258b8149043b94a13368ed1f
change-id: 20261124-layer-conf-changes-a7753816f5a0

