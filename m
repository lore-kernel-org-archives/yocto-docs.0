Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13519.1796640007309878597
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 02:40:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=KpvqHSG2;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56B4F61F54;
	Mon,  7 Dec 2026 10:40:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796640006;
	b=EY7Xg0EHTLnUMUfPRyHJzF64csb4R0DuHLrC8BaLmPcCjVCWodEvMtcpTohetL8WJ1Dq
	 DDpjg7cvT8eXnK+UK+oyhJ4y/PNoMEzQAEABiu6jTTmHq9vZmSU+7WTm521vUlZsqxhmz
	 bManiZO/2q6ADSiQf3QTcBKn7aU68XpI97qOvCPlst1gPZPh0O3RGQ8HTkPewOdPdrWSL
	 juhBQhyxI7HEqzpdZtzRvmgqJo71CR/vEtyG6i5/iKpWAchlUig+o9oHlRduxg8jETAM2
	 QPVO/rV26FqThkJbCdOCDJTV9H56T4Y7Oo9PgzZtik8LWem1oGMWs9jQhwYG6xwveoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQP/CJmh/aEb3d+hV0YJBdKk0AyA11zEFXlNnlAg4nE=;
	b=f2Y4v0+wdFAFmJliBubpMDl8jSENaduo9W/SISurEhldlzOp/ZM+a7rtUl0CpFH6bLKP
	 q2gsbP+ushbc17aBUvLkuegYV13DVjHayYyepk5WiKpvdQOmDsfALkpREmcdGy9pcQvdu
	 JK34+rmpw6wWWeuX3oO3H0lBoO34DcJWWL3dzcZu7W3u+KoIL/RZiapoSVHljwACdfNOE
	 XefJLQj0PaLv0l0I060B3Hn1wQd0jskY9go0FQ34wPZ3dytwO1I80y3J/K7mmtvndjdCY
	 ze+G8+Et3aPu2Y4FxOEhmIQAI6lH5B5B87YzrL51+Lv/syTj4JySY/vw75d4TZdc0lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77D561F00A07;
	Mon,  7 Dec 2026 10:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640006;
	bh=WQP/CJmh/aEb3d+hV0YJBdKk0AyA11zEFXlNnlAg4nE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KpvqHSG2q51I+XgVYeogRJZkyxTqVVsqZPNPA09qP8uQDdOGVpvZD/Yqadsg5pnsL
	 cKGUb+zXNHex080xXFGQb5dAoW05ZCFFv9O/qCiXullCwMdmhOy080913g15UoOQNo
	 e9DP9d5XvbGqo+A71T3j51oJ3rYoaw0q4/uR1Ex2x2wPcQp7FmE3o9W3X9R2hU8Z2G
	 Q4sfn+ozd+X6BVM6+KfQyjtkiwr/vm8Engm3sn7FtBCqqDaERL/vfsp/FDUqdbQXVe
	 G8t8y3bvVouHz31noJX7Jn0MCDDvFkQj4tbbfo0wYxY4BwFe6FOMcz9QQ9Jz6BAjxR
	 gGVitu3YYOXZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06B9D50C55;
	Mon,  7 Dec 2026 10:40:05 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 07 Dec 2026 11:39:56 +0100
Subject: [PATCH v2] contributor-guide/submit-changes.rst: document sending
 patches via B4 Relay
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-send-v2-1-07d6324d6616@ericsson.com>
X-B4-Tracking: v=1; b=H4sIAPuMFmsC/2WOTQ7CIBBGr9LMWgxMsK2uvIfposBoMREMU4mm4
 e7SunT5kvf9LMCUPDGcmgUSZc8+hgq4a8BOY7iR8K4yoMRWoeyE0YIpOGFbM2opNR56CdV+Jrr
 699Z0GX7ML3MnO6/x1Zg8zzF9tqmsVu+/NSuhhDad6m3rUOHxXO9Z5hj2Nj5gKKV8AXe3eB2zA
 AAA
X-Change-ID: 20261207-b4-send-c6ba40042580
To: docs@lists.yoctoproject.org
Cc: paul@pbarker.dev, Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796640004; l=4128;
 i=daniel.turull@ericsson.com; s=20261207; h=from:subject:message-id;
 bh=q2bqFhQHlbG72RjmqIayogr5rDhUZ58zRBlwGXWFtwY=;
 b=zVQDKgD+bnUjjBeNV6xcWkJL5UxpFcrk5VARmpZ2Pz2HaP6DXb3rXgrFCrOcBkiAIBkx04Rrk
 VHlUIn6W7f6A9WeScH3BiYrsx85sIUmS/V9NLnig3n/RB0lJGMB1qhE
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=l8i3k/nkhhRRjA9MQqkvGuAzDX0l+jUmpNHcDq0yc1Q=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261207
 with auth_id=1774
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 10:40:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10928

From: Daniel Turull <daniel.turull@ericsson.com>

Contributors who cannot use git send-email, for example because their
corporate SMTP server is unavailable or alters messages, have no documented
alternative. Add a section pointing to the b4 documentation and to Paul
Barker's Yocto Project Summit presentation, and describing the Yocto Project
specifics: the .b4-config files, and --set-presubject (or --set-prefixes for
older b4 versions) for meta-openembedded.

AI-Generated: Uses Kiro CLI
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Changes in v2:
- Link to v1: https://patch.msgid.link/20261207-b4-send-v1-1-4b718c6d2129@ericsson.com
---
Changes in v2:
- Replace the main workflow and the web relay setup with links to the b4
  documentation, as suggested by Antonin.
- Mention that the .b4-config files may already set the subject prefixes.
- Document --set-prefixes as the alternative to --set-presubject for b4
  older than 0.15.
- Note that format.subjectprefix does not work with b4 and link to the b4
  configuration documentation for send-presubject.
---
 documentation/contributor-guide/submit-changes.rst | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/documentation/contributor-guide/submit-changes.rst b/documentation/contributor-guide/submit-changes.rst
index 56e425043..e392dad22 100644
--- a/documentation/contributor-guide/submit-changes.rst
+++ b/documentation/contributor-guide/submit-changes.rst
@@ -538,6 +538,53 @@ with ``git send-email``, you can use Git configuration settings.
 
       $ git config --local format.subjectprefix "meta-something][PATCH"
 
+Sending the Patches via B4 Relay
+================================
+
+If you cannot use ``git send-email`` because no SMTP server is available to
+you, or because your mail server alters outgoing messages (re-wrapping lines
+or adding disclaimer footers), you can use
+`b4 <https://b4.docs.kernel.org/>`__ instead. Besides managing cover letters,
+recipients, subject prefixes and series versions, ``b4`` can send patches over
+HTTPS through the `B4 Relay` web endpoint run by kernel.org.
+
+See the b4 documentation to
+`prepare your patch series
+<https://b4.docs.kernel.org/en/latest/contributor/prep.html>`__ and to
+`authenticate with the web submission endpoint
+<https://b4.docs.kernel.org/en/latest/contributor/send.html#authenticating-with-the-web-submission-endpoint>`__.
+Paul Barker's `Contributing with b4
+<https://pretalx.com/media/yocto-project-summit-2026-12/question_uploads/q8157-ABF_BDRQ83L.pdf>`__
+presentation at the Yocto Project Summit summarizes the workflow.
+
+Yocto Project Specifics
+-----------------------
+
+Repositories such as ``bitbake``, ``openembedded-core``, ``meta-yocto`` and
+``yocto-docs`` have a ``.b4-config`` file at their top level, which sets the
+mailing list for your patches, and possibly the subject prefixes. You do not
+need to pass the ``--to`` option or set the prefixes again for these
+repositories.
+
+For :oe_git:`meta-openembedded </meta-openembedded/>`, set the layer name as
+the subject prefix, to get subjects such as ``[meta-oe][PATCH]``::
+
+   $ b4 prep --set-presubject "[meta-oe]"
+
+The ``format.subjectprefix`` Git option mentioned above does not work with
+``b4``. See the `b4 configuration documentation
+<https://b4.docs.kernel.org/en/latest/config.html#term-b4.send-presubject>`__
+for the ``send-presubject`` setting, which you can add to a ``.b4-config`` file.
+
+.. note::
+
+   The ``--set-presubject`` option requires ``b4`` 0.15 or later. With an
+   older ``b4``, use ``b4 prep --set-prefixes meta-oe`` instead, which gives
+   subjects such as ``[PATCH meta-oe]``.
+
+Before sending to the mailing list for the first time, run ``b4 send --reflect``
+to check the result in your mailbox.
+
 Using Scripts to Push a Change Upstream and Request a Pull
 ==========================================================
 

---
base-commit: 4b719f8868b343ec7e65c6a35c1c3e2e49b6eccd
change-id: 20261207-b4-send-c6ba40042580

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


