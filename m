Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37899.1796223350646551977
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:55:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ZdPTx4Jz;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0061B1A18E3
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C49A56075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E9BC11EA1BD0;
	Wed, 02 Dec 2026 15:55:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223348; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=H3OTimbC3EM9qBpNTE72p1+ItNnU9JRPDk7ftggJ1gA=;
	b=ZdPTx4JzOGxJc3uvUGKLNGkpN9Bw+U2AHfcGtIp6kIXfv/svYkCbn1SyMk2t/9Gm7JAAip
	dhPpXUX/ZUanFiI8zUOhxs0FyCbEedmpv75AK/3/w43EgkWEHwlMcYUPvtnx6aL+4fAEZa
	xt1EsjmJ8vedPWqYuxz9tf1o4e56Sp6FllIqW7j9F2/TOWBPM7q+BR93uoJmeAaK/4//eG
	9OAb+RBZ80rg0P+vdn1CTiirdU2zvIB8O6T3/5VftWamWsw1bhqw5YGUxONYbZpGmwkP/z
	RhXo7VaP1RS+aGBeh8xIDIWX6xkjf96zJ3Zm/qBH0Isu3Zx3FbrSawi2Fo3Bmw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:37 +0100
Subject: [PATCH 02/18] ref-manual/variables.rst: BBFILES: refresh the
 definition
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-2-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1277;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=VKvepj7TAngweB8zVWouoZzzvqgBuHKhpXpXf+anj7o=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFscVfmZfr0XP+rA5cq+UGzjJaLRBOi5hL+a
 qhaHOOX5S2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbAAKCRDRgEFAKaOo
 Nq2gEADLRXCNzIdLJ6BkDsw9PFWB+2mMgFTaE2+Q/Gc3u9BtvLSLeJCar+3aA/ieZD8CRqZYsV+
 /pVSySENL6u0giVWL+4OHqjk4zsrRjzrKep5Sr/CfigzvsLHHfdAr+f7IA0ZIy4JdlVT36L1Dzq
 8ywYr1Q8oMM7N572uZfh8oVeFHuO+TM5Lcuu0yG8VH1R9Mv9F8IbrmAw3twtTUUkiHTI7FJnkwm
 7YpZmVOM6tHmbPtpBbj5q1TeyZfgtekIvOOz2K1CwYeVm7124as0LE9y/PgrN8rcRRlLvOZ2vSs
 NA7qmkVy4qZByCurnvbNw0D0cn5sdzUwjb9PwbCmO85icUyysV3tdxfcKDKgFn8GSv60q5jD/mZ
 8GnEFFxUDP8iWzS/zeORjDRfRoU1fhR0JRSGnbAKrdK3rdMfcmFLJuY5HjfO+jxxcq4rLjIQ+eD
 3yLF/TX91NcJhBdOuIc1PZ4bgdRRzDcN668R5jvo730rJQUQM+FEX1Lzv5Gfsy21KwEztFyl11J
 o9YEvS2MlDefWRjIMwGUP46h/8aKBHOFV0d0BTWmqtKa3Vq+po4ia+wW9RIToYnkQKviuQGV3zE
 kOZXMiE1FFjEw1uhtT/cXl8R5wDDIu65YGoproXavnFd3NWPu+7S+aOr7wCu82Iqa+EpSJMoMsY
 aGBlJCTR40M7efg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:55:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10889

This is no longer set by the layer, but automatically computed. BitBake
will find any *.bb or *.bbappend from this list.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/ref-manual/variables.rst | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index 88438fd52..f4444dd87 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -845,13 +845,8 @@ system and gives an overview of their function and contents.
          to list all configured layers along with their priorities.
 
    :term:`BBFILES`
-      A space-separated list of recipe files BitBake uses to build
-      software.
-
-      When specifying recipe files, you can pattern match using Python's
-      `glob <https://docs.python.org/3/library/glob.html>`__ syntax.
-      For details on the syntax, see the documentation by following the
-      previous link.
+      A space-separated list of patterns BitBake uses to locate :term:`recipes
+      <Recipe>` and :term:`append files`.
 
    :term:`BBFILES_DYNAMIC`
       Activates content when identified layers are present. This mechanism

-- 
2.56.0

