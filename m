Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8842.1796984362217946978
 for <docs@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 02:19:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=MsWuB5eQ;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6871040BE0;
	Fri, 11 Dec 2026 10:19:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796984361;
	b=Pfk6SKsdSisAmsTBlYEK/0QzD/PuHptT2QQYxAaEjuKRW01zqhTJD3MF6pqYJUT3LDMS
	 Tho11hUufKwDmK4RQThVeH6ITrll5zII0Z/9pS71cwwoPIVr2f0368Um0jqVcD9pJaQGl
	 DaFVnJwa0eDke9/JQPBkA/HqtapeVXWpXdAVxcvoE3zA8t9LVI6Yv+X9UaabNYbrKQLY5
	 cMiIJxHT6pyvMa+OztJdk6+NAjzYAwHxI0zrgObfijW6sPt2QFpjruRMCYMctoFInsZ0o
	 kjzD5LMb5nrjRb3rJiEowZuWBRA9rHHJ81OYSfVlmG+ATGMKAOxMfwfFVzgULsNv8sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796984361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tqeh4hC7/7ckJVyCHd/lNn/5l5cokbSoyWqPoNSXUoo=;
	b=gIXKolB4gCoB1YzBamTqPzJJbZ0osPvMx1dJjQ/TScwszplO63ur4CymboLsopx+oJRf
	 cLQK0L6Ibd6kAy0+6wobfqaQlRwh52awrYp1Av2HBRAXUV090lrJMRX1C2/L7cLqqOzSV
	 bkZRUyntoXU9J1d6R1LccH5+RgvR2XnV/mvklQAI26ScAQLe0T5DFcAmLLPPVNt0MzjAK
	 +MyXRT0XKcvN5qyUXBLzrHUEkkcTpxDKRoPlNKhjKLQKNtJKA8esJxcFHfoe/qxoP6diq
	 +mFWdw4R/NLkVZ/G1HgSeO5gNjXOU3aBay/LTgPKuiOH/eFvApjcAl7K1iLnlZXKbAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B326B1F0092B;
	Fri, 11 Dec 2026 10:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984361;
	bh=Tqeh4hC7/7ckJVyCHd/lNn/5l5cokbSoyWqPoNSXUoo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MsWuB5eQeJuktA2ld2edT47XPhgZqLh39DZtBiklrQzCdOzDu1RLS8lDbEKeNWlqT
	 KqrfQNiqVpbEW3QlBtyxCSsy74LWEDvRvbk2IOujeclWS1H1Z3eS6fJgJEXG//TMRM
	 /B5a0pZ42jziqIg2d4T8wBW6knWmLCH5JvdirxgHwF6NEQNmgWY8npGEisYDYu4wT9
	 69sp9lkkBLDhQ0gLb1HwBlXV2KoaTYnHhfZOs/WpLdTkLw9a+EMlooQY8HtRzutX6V
	 a3EaTbUyfiGvp0I2i6+QM90+hiC1rmWl988kS5IKcDq6AEj0sRG/nCcXZONLPklriV
	 gLdUV5+DWrQuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 136FA52785;
	Fri, 11 Dec 2026 10:19:20 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Fri, 11 Dec 2026 11:19:17 +0100
Subject: [PATCH v3] contributor-guide/submit-changes.rst: document sending
 patches via B4 Relay
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-send-v3-1-324103733d2a@ericsson.com>
X-B4-Tracking: v=1; b=H4sIACXOG2sC/3WOzQ7CIBAGX8VwFgNb3FZPvofxUH60mAiGrUTT9
 N2FetN4/JKZ2Z0YueQdsf1qYsllTz6GMpr1ipmhDxfHvS2bgQCUIFquFScXLDeoeyWEgm0nWKH
 vyZ39cykdT59ND311Zqx6JQZPY0yv5VSWlfutZsklV7qVnUELEnaH8p4himFj4o3VcIY/KhRVt
 BYbUBZR4pc6z/MbbRiYfu4AAAA=
X-Change-ID: 20261207-b4-send-c6ba40042580
To: docs@lists.yoctoproject.org
Cc: paul@pbarker.dev, Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984359; l=6583;
 i=daniel.turull@ericsson.com; s=20261207; h=from:subject:message-id;
 bh=k9kdwRjcb5lnLwFsVu3WzEMcuZktXGyPZMm0pNhzwX8=;
 b=RUgzC+VaylGMN9nfDMAi57b7z2/2MaoAs/eI8/uS2uynBersiwFPRw93lE4KXVI0msLqTN7nj
 a8R+C6zgiSsAE0U8f3wRXb0yLpDiaYXI34gzqzQ5m0VP7tr/kILtp+W
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=l8i3k/nkhhRRjA9MQqkvGuAzDX0l+jUmpNHcDq0yc1Q=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261207
 with auth_id=1774
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 11 Dec 2026 10:19:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10955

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
Changes in v3:
- Make clear that the subject prefix is the name of the layer the patch is                                                                                                                                                                            
    for, not always meta-oe: use layer-name as the general form, with                                                                                                                                                                                   
    meta-python and meta-networking as examples, as suggested by Antonin.                                                                                                                                                                               
- Link to v2: https://patch.msgid.link/20261207-b4-send-v2-1-07d6324d6616@ericsson.com

Changes in v2:
- Link to v1: https://patch.msgid.link/20261207-b4-send-v1-1-4b718c6d2129@ericsson.com
- Replace the main workflow and the web relay setup with links to the b4                                                                                                                                                                              
  documentation, as suggested by Antonin.                                                                                                                                                                                                             
- Mention that the .b4-config files may already set the subject prefixes.                                                                                                                                                                             
- Document --set-prefixes as the alternative to --set-presubject for b4                                                                                                                                                                               
  older than 0.15.                                                                                                                                                                                                                                    
- Note that format.subjectprefix does not work with b4 and link to the b4                                                                                                                                                                             
  configuration documentation for send-presubject. put the changes in the correct place, so b4 sends it correctly.
---
 documentation/contributor-guide/submit-changes.rst | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/documentation/contributor-guide/submit-changes.rst b/documentation/contributor-guide/submit-changes.rst
index 56e425043..4326317b6 100644
--- a/documentation/contributor-guide/submit-changes.rst
+++ b/documentation/contributor-guide/submit-changes.rst
@@ -538,6 +538,62 @@ with ``git send-email``, you can use Git configuration settings.
 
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
+For other layers, such as the ones in
+:oe_git:`meta-openembedded </meta-openembedded/>`, set the name of the layer
+you are patching as the subject prefix, and follow the contribution guidelines
+of that layer. The general form is::
+
+   $ b4 prep --set-presubject "[layer-name]"
+
+This gives subjects such as ``[layer-name][PATCH]``. For example, use
+``[meta-python]`` for a patch to ``meta-openembedded/meta-python``, or
+``[meta-networking]`` for a patch to ``meta-openembedded/meta-networking``::
+
+   $ b4 prep --set-presubject "[meta-python]"
+   $ b4 prep --set-presubject "[meta-networking]"
+
+The ``format.subjectprefix`` Git option mentioned above does not work with
+``b4``. See the `b4 configuration documentation
+<https://b4.docs.kernel.org/en/latest/config.html#term-b4.send-presubject>`__
+for the ``send-presubject`` setting, which you can add to a ``.b4-config`` file.
+
+.. note::
+
+   The ``--set-presubject`` option requires ``b4`` 0.15 or later. With an
+   older ``b4``, use ``b4 prep --set-prefixes layer-name`` instead, which gives
+   subjects such as ``[PATCH layer-name]``.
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


