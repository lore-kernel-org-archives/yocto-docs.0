Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37919.1796223386545394741
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Lc4woHg5;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D82D11A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A762F6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B0D0511EA1BEA;
	Wed, 02 Dec 2026 15:56:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nDZzur/ju+oQuhaBvgTXE6EN6zSwNz5G1Jg83iUKX2U=;
	b=Lc4woHg5AFc4KQFnmglUN3awU6o/qRBWaVrR0aCGo+2PFH0eLdkOxnaTYnLWzcHOklLQhU
	sxfThuAL4i2EHo+7by0d0l5BJLSCNHLukstjK5cso0SHCha/8m8+YO96o+GBZtpvBeNQdb
	L+XoNXdaNrv/nfGxBK4cIxnS7cj2U6glpyMmyNUEnUX8ui/MSJ9JCdS62x+qwCBNBL3W3X
	ixXs778sPfD8VMvwm+XYhbxiWqFf2JzDwXyG5jqWnMms6aFxwDdhP8xmM/JYHUxTuBEUns
	vgkQF7U1GjeJrd1kyzPHPfp/xiM3rHnkwpTD+QHN1pCXlCsv+W0o6rdUkU0j4A==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:52 +0100
Subject: [PATCH 17/18] security-manual/vulnerabilities.rst: rename core ->
 oe-core in JSON snippet
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-17-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=819;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=CkKAMis7zFFd3j8nuRK8nj+SXean07YTiP5lbUi7IAQ=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFvaSTQUQzPT5/AxxlIM/N+PuCAAl0o7x0Hi
 VVjOAl6kq2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbwAKCRDRgEFAKaOo
 NiG9EACzXxdFN6cgWMo70t3J6ZEwFvlPaimvdRwWpft2POg5fb+knySp5jCTilDG7mwVYJpia7d
 cgrvQZivIUvcUDQdeAGZldVUn084qwtaMWuFRBXHEur/PVesS+PU8DYwh0PtiV4SWV12W/UE5VL
 DeW8RKJRyvB1G4R3EHbjwViSRoRsPx2ZdLPcz8K/kZRlLXR7tcc1do2AexU252QBvkEAMGc12G1
 OOBzdzT/8+pnCsYrwrcNJFceVB4GN+aixaJQ1GiJ2H4Uy0Mklts/Xve/wDKTbHRjZ2s8wzOkzfC
 SYf1tzHb6r4X967sFmM2UcnqLaMkAsmSqlpvAYogM5vrO2a2sqvD8OLl+dE7X3eEbr1eXpB3j+G
 H1e2Ner+fCwp/2hUZUHaRyZX30ShHvsQuaXe08IYVbOZtsPdZ3ys7jP+xEQoGPXn1DklQE9iR3z
 DHsACEZReaGeAdKK7CnljvOereeyMzN2unMI2awzv9UyRcgZey7flZdPQdzPXErv2ytMUfBRlfO
 AmK6bWOFHCF8q08ikM/f/Z4yuUE6hAoVXmLTec76eEY8uodjMeA3C/IhU1Tqze1ZIZi0DtCgrgn
 9tqfwb5jlIGpSFKn47UYXoChvAcHgqwxRSSkbaPUUjs3hjz6Jo2D9e4x97hIE6pe3bepKusqZSV
 MRQ0CNnCqnm3NYA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10904

The new layer name is "oe-core", update it in the JSON report snippet.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/security-manual/vulnerabilities.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/documentation/security-manual/vulnerabilities.rst b/documentation/security-manual/vulnerabilities.rst
index 04c3fcbcf..e9a14628f 100644
--- a/documentation/security-manual/vulnerabilities.rst
+++ b/documentation/security-manual/vulnerabilities.rst
@@ -92,7 +92,7 @@ For example, the report for the ``glibc`` package looks like this (simplified):
      "package": [
        {
          "name": "glibc",
-         "layer": "core",
+         "layer": "oe-core",
          "version": "2.43+git",
          "products": [
            {

-- 
2.56.0

