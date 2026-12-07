Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12863.1796635451409536232
 for <docs@lists.yoctoproject.org>;
 Mon, 07 Dec 2026 01:24:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=aMeyel/0;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06D8A45052;
	Mon,  7 Dec 2026 09:24:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635449;
	b=nWfpwcFIq6VTdqeg+JNmmAumIdbvzJ0JZOXk3i7m5MZstw7WvJ+HCv/+bF2mBEDPM/OZ
	 /x6leKaef1vtHL087YWhvg6qmyVj5keJQX6hoGCZlwWBnwmJdtIvUMTBhtYMUKICE7ncp
	 1I8MiKg2hmKj0VkHy76t8ZXTSgxuwrhdUTbOVy0oDZ0+zvt6fYh4F3rX8AmwUEuVVdtTy
	 +4RHP7MR/l8nkDLCT2A+0oxRPAwg8sOkty4cSo0hMpO+5wh2GJRSB+rRHWU1ATRHvhBYP
	 VVb0YmE4WufDqEXiJO9MZao9CX2/b79FFqq5imcmYYYJVqHfazicPeA4YPSMDRMk2yA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635449;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KvyY2ujcMnIdVLhb9UA1fklM+0mhzxeaPo7o2eDCu0w=;
	b=PnUJrG5s1I8/fmjDakrf71ZNrADUHmVGHcrTP4aIK76XNI3IzfCAHIPmAOQntqc5qVPc
	 JRYyYr9eJOzTIOm9jJrPoLVVimRs7KpHH0gOZ/yj+bi1w9zigAqMTY7B+89Nkz7l5jyIl
	 lunCTmj0F7ugMh1enO9LQ1Lss7kOJmxSo8w9YKK/29pjIkPdDR9PZCBW2+vP3rNPRGxk1
	 5J1hf2LKWRzDE6Anl66RSuZZlKiC5nIsC7+8ZaDVbWucO7Ml+d1hgJlN5fElFw9ehpGcG
	 nyIX6vgfjJ/MIAjn1sAAy23W/2j4BHmdlzvGtqWJ73CuW1QuUMpigFY8os96iDlromQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C31D1F00936;
	Mon,  7 Dec 2026 09:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635449;
	bh=KvyY2ujcMnIdVLhb9UA1fklM+0mhzxeaPo7o2eDCu0w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aMeyel/0JMzdcr3np2MHhYEz0ShR0QxHErS1uwJA9Qr7OyojufSiMdftD701Ig3UI
	 EWzJADdIjUN8rPyM8eEvzK78j037D70qTmtkZ4mWKeN++LJVoIpTEWvXqOw6gXXHXY
	 JTw4tsWODTgK219OHJAEtRi25b4tJO/Qjt4n1kKMMn0+UHeaUmZkHsAgI++z6iLaD3
	 b008iXPqGXeCvcAJh+1QahTqbc0lmeZoe3va4MS4Rh/zN5mflZ1jA/ld5Bn6EhKDwe
	 8QsOBtnf3Y1ah0fWAadz2iIt24aHgSXyJVEjJmY9nQcmZRoW2MKPWihxIy23VZ8IFm
	 15ZM5AZ30sRUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C243250BDA;
	Mon,  7 Dec 2026 09:24:08 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 07 Dec 2026 10:24:03 +0100
Subject: [PATCH] contributor-guide/submit-changes.rst: document sending
 patches via B4 Relay
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-send-v1-1-4b718c6d2129@ericsson.com>
X-B4-Tracking: v=1; b=H4sIADJ7FmsC/yXMyw5AMBCF4VeRWWsymrrEq4iF1mAsSjqIRLy7Y
 vkl/zkXCAUmgTq5INDBwouPyNIE3NT5kRT30aBRF5nGUlmjhHyvXGE7g2h0XiHEeg008Pk9Ne1
 v2e1MbnvncN8PVZKJbWsAAAA=
X-Change-ID: 20261207-b4-send-c6ba40042580
To: docs@lists.yoctoproject.org
Cc: paul@pbarker.dev, Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635448; l=5638;
 i=daniel.turull@ericsson.com; s=20261207; h=from:subject:message-id;
 bh=c/GDRpaojBFKAibCm129HLLlHgWYaKSGgVHAp0msEY4=;
 b=/LWqMaFlC0DLWKzdgPDds2DK719wR7sj65cKYl4WpoIqNfhLZv+x7UuxbJbd6M1P3/1yQLzEG
 059p+NBr/6WD3yVoKQ++kncePeJzB9HdKdIPcj9MksdBxoPYTO1trKl
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=l8i3k/nkhhRRjA9MQqkvGuAzDX0l+jUmpNHcDq0yc1Q=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261207
 with auth_id=1774
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 07 Dec 2026 09:24:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10922

From: Daniel Turull <daniel.turull@ericsson.com>

Contributors who cannot use git send-email, for example because their
corporate SMTP server is unavailable or alters messages, have no documented
alternative. Add a section on sending patches with b4, using the B4 Relay web
endpoint, based on Paul Barker's Yocto Project Summit presentation. It covers
the main workflow, the web relay setup and the Yocto Project specifics (the
.b4-config files, and --set-presubject for meta-openembedded).

AI-Generated: Uses Kiro CLI
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 documentation/contributor-guide/submit-changes.rst | 116 +++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/documentation/contributor-guide/submit-changes.rst b/documentation/contributor-guide/submit-changes.rst
index 56e425043..0e43a02c3 100644
--- a/documentation/contributor-guide/submit-changes.rst
+++ b/documentation/contributor-guide/submit-changes.rst
@@ -538,6 +538,122 @@ with ``git send-email``, you can use Git configuration settings.
 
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
+See the `b4 documentation about sending patches
+<https://b4.docs.kernel.org/en/latest/contributor/send.html>`__ for details.
+Paul Barker's `Contributing with b4
+<https://pretalx.com/media/yocto-project-summit-2026-12/question_uploads/q8157-ABF_BDRQ83L.pdf>`__
+presentation at the Yocto Project Summit summarizes the workflow below.
+
+Main Workflow
+-------------
+
+#. *Start a Branch:* Create a new ``b4/<name>`` branch from a reference
+   branch::
+
+      $ b4 prep -n <name> -f <ref-branch>
+
+   If you already work on a branch, enroll it instead::
+
+      $ b4 prep -e <ref-branch>
+
+#. *Commit Your Changes:* Make your changes and commit them on this branch as
+   described in
+   ":ref:`contributor-guide/submit-changes:preparing changes for submission`".
+   ``b4`` sends every commit between the reference branch and the tip of the
+   branch.
+
+#. *Write the Cover Letter:* ``b4`` stores it in an empty commit at the base
+   of your branch::
+
+      $ b4 prep --edit-cover
+
+   If you have a single patch, give the cover letter a title, which ``b4``
+   ignores when sending.
+
+#. *Preview the Patches:* Write the patches to a directory instead of
+   sending them::
+
+      $ b4 send -o <directory>
+
+   To send them to yourself, ignoring the ``To`` and ``Cc`` addresses, use::
+
+      $ b4 send --reflect
+
+#. *Send the Patches:* When you are happy with them, run::
+
+      $ b4 send
+
+   This also tags the sent series under ``sent/``, records its ``Message-ID``
+   and bumps the series version.
+
+#. *Revise the Patches:* Edit your branch, describe the changes since the
+   previous version in the cover letter with ``b4 prep --edit-cover``, and
+   review them with ``b4 prep --compare-to v1``. Then run ``b4 send`` again:
+   ``b4`` automatically updates the subject to ``[PATCH v2]``,
+   ``[PATCH v3]`` and so on.
+
+#. *Clean Up:* After the maintainers merge the series or you abandon it,
+   delete the branch and
+   its ``sent/`` tags::
+
+      $ b4 prep --cleanup b4/<name>
+
+Setting up the Web Relay
+------------------------
+
+The web relay requires you to address the patches to at least one mailing
+list archived on https://lore.kernel.org. ``b4`` uses the web relay when you
+set ``b4.send-endpoint-web`` and no ``sendemail.*`` Git settings::
+
+   $ git config --global b4.send-endpoint-web https://lkml.kernel.org/_b4_submit
+
+You also need to register a signing key and your email address once:
+
+#. Generate a signing key, and add the configuration fragment it prints to
+   your ``~/.gitconfig`` file::
+
+      $ patatt genkey
+
+#. Request a verification token, which ``b4`` sends to your email address, and
+   then confirm it::
+
+      $ b4 send --web-auth-new
+      $ b4 send --web-auth-verify <token>
+
+If you configured ``sendemail.*`` for ``git send-email``, ``b4 send`` uses it
+by default. Use ``b4 send --use-web-endpoint`` to force the web relay.
+
+Yocto Project Specifics
+-----------------------
+
+Repositories such as ``bitbake``, ``openembedded-core``, ``meta-yocto`` and
+``yocto-docs`` have a ``.b4-config`` file at their top level, which sets the
+mailing list for your patches. You do not need to pass the ``--to`` option for
+these repositories.
+
+For :oe_git:`meta-openembedded </meta-openembedded/>`, set the layer name as
+the subject prefix, to get subjects such as
+``[meta-oe][PATCH]``::
+
+   $ b4 prep --set-presubject "[meta-oe]"
+
+.. note::
+
+   The ``--set-presubject`` option requires ``b4`` 0.15 or later.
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


