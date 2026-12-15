Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97617.1797331908385926446
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 02:51:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=2ZEFXQeQ;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2D3E41A1AB9
	for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 10:51:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EA22960080
	for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 10:51:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67E35103C1CC5;
	Tue, 15 Dec 2026 11:51:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797331905; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=zIXgPTczP0CVCXlBFLf8pKa7XoLOIVS/iNZITEa5jp0=;
	b=2ZEFXQeQDnmzOTKQVSl+VcW6cOL1tQ8IjnsVH3xFoZQ3zpHEwp5nB6X2y1xhamlF4fnxWM
	9gqoscWkYFVWt2f8DCqTK1Ywdq6bNiuI4dJegMLdgEqJRQKg0D9X0KrFIzk3sA2yuKj5wV
	eLbNgNm869PLY2B0nDSzb1uvFZzcAxjDVjxcnYSGO5OM2VlgJgcaO8gPXVVa25o2up5nnN
	nc47Rky3urdY/SRZpejYe58Sgp+Mdjwn44ilGlk7lzrxDbZDX7m62BE6FXy9tgfUnNXbvx
	pFgD65ennvFTlSGjvWli9YOb0C+xZY/7sGxvxh3tCGEp3TiG1MbvZwSsydq38Q==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 15 Dec 2026 11:51:40 +0100
Subject: [PATCH] test-manual/intro: add a section on providing your own
 selftests
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-selftest-example-v1-1-d138e1726544@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdPEtrFEr0JYFPpXxyCQTiEkh
 Ltbdfkt3jtIkBhC9+qghI2F56lA1xUNTz89oDgUk7kYp42+KsEYMyQr7P69jFAxNDfng7VNcFS
 yJSHy/lu23d+y9i8M+fuh8/wAlFW35XQAAAA=
X-Change-ID: 20261215-selftest-example-fd796ad337d6
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1794;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=zPJnUTtBnBKnE7m+VMZqQFMVm18iN1ItdRFDpec/g1I=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIRu9EFPQDzfLMpCr8DbaDZq3OmOC76lxfdPla
 H5g3uSkjBOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayEbvQAKCRDRgEFAKaOo
 NudvD/4o2dIh0vfHVD2rhjOZknb9ZM+mmKNXM9W+4QmNYsh3vhJgxBcPEtfZA9nUBN9+96YeYh/
 Uu7tvkJE3BLieGKWAqD4i55uxTYouiRB/7s9LidPPBhv0THY+S04BgKjtqEkXya+bv9NTjSoHyH
 UV66cnEA+X/bldRnvQ3ko/p6rnEKHD9CcgTX5FxFTCgy2DgTxCnP+O9m1b/6U521R0yhuiIvKrv
 ggkRAmCjuF830VZbLAzZHyD4XYNt7KRTek6nSSrmC6o1povwhFTLuqGaXa6JVdPP3Q8//Uee7oP
 8TQFNaGvw9IhwANNzn82VqTsK8JVF+TPxRhjnDm8hr/3bvNk2ahKMweKCsJzKfYu9w7hcPN7DYp
 tx8Z+8ra94+pQuM30rmd0MZIAyI6J4ue3wGaMehLajOQZTeXbZOSfzA04zPKhOYhiY2OD1LVj2R
 jg+08R4MIAt8h81zSGrCRMWYFLvgodTIjR4iQeAmr/4ogH/22n3VDBRWHvmZFk0f4DdmbotTW4D
 1t3g4885rV50KZZ3ZQDUMfWu00LU/WXYYmtb46RC8ZAmaJ/bPHEZhOeY9yTicxWXC3RUts75DBw
 SDCcLvEH1v7V99cAby2SqrvOeaKUlForEY297JqqtK6YJ6VibdQSeniiHkRO/4W5g0vV2P/mLpB
 2xESpp3rkmqAE+A==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 10:51:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10963

Add a small section on how a layer can provide its own tests that can be
run with oe-selftest. Link to meta-skeleton which contains one.

[YOCTO #12292]

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Depends on: https://lore.kernel.org/r/20261215-meta-skeleton-tests-v1-1-2=
30ee883474a@bootlin.com
---
 documentation/test-manual/intro.rst | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/documentation/test-manual/intro.rst b/documentation/test-man=
ual/intro.rst
index 14c007b69..2034e8b25 100644
--- a/documentation/test-manual/intro.rst
+++ b/documentation/test-manual/intro.rst
@@ -432,6 +432,28 @@ builds. There is no data store available for these t=
ests since the tests
 launch the ``bitbake`` command and exist outside of its context. As a
 result, common BitBake library functions (``bb.\*``) are also unavailabl=
e.
=20
+Adding your own tests to ``oe-selftest``
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Adding your own tests to the list of tests that ``oe-selftest`` is as ea=
sy as
+creating the following directory layout in your layer:
+
+.. code-block:: text
+
+   lib
+   =E2=94=94=E2=94=80=E2=94=80 oeqa
+       =E2=94=94=E2=94=80=E2=94=80 selftest
+           =E2=94=94=E2=94=80=E2=94=80 cases
+               =E2=94=9C=E2=94=80=E2=94=80 suite1.py
+               =E2=94=9C=E2=94=80=E2=94=80 ...
+               =E2=94=94=E2=94=80=E2=94=80 suiteN.py
+
+Any tests inheriting the :py:class:`OESelftestTestCase` class in these f=
iles
+will make it into the list of tests the ``oe-selftest`` command can exec=
ute.
+This can be verified with the ``oe-selftest --list-tests`` command.
+
+The :oecore_path:`meta-skeleton` layer contains an example of such a tes=
t.
+
 ``testimage``
 -------------
=20

---
base-commit: bc5ab7c73c1735d6d6bd024375a18ccdca12db98
change-id: 20261215-selftest-example-fd796ad337d6

