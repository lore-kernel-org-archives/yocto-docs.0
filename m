Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12339.1796869236037382454
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cT5A7mB6;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921df18a675so15164316d6.1
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869235; x=1797474035; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qX5R4yznYJ0vvQfUk/PfLPDOXHHf1btq4cluNCyG7uM=;
        b=cT5A7mB6o9VMPgNvaZfD9UiPx/2biG8KjhUhrIw1RxV1JEZBltGgVQdoZusKisGQ55
         aPgQzuZ+4sGCfPM3gNpD4ktMRvPr+MaBccVbWt4GNb7xDqz7JnltYg4bNiYR/MZSA6f/
         lP3E46qrnTMv+hoBjddlDccD4XDo7908GqiESuhd5xb9RRNRhOsbpGC+BsXVUo6xxiPo
         EsDGPev+Xbylt4MoJdwwjEOjyCBzExCwxxcwybersmT5dCAD4AYGvNaOQEwlU6hQrx1o
         +HXy68nQ3PJmnZCrT9ELRw8Kcgc9A7+e8CAltM7WBnF7ILmPy4LjOwVY1Z+5WWdLocyH
         miag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869235; x=1797474035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qX5R4yznYJ0vvQfUk/PfLPDOXHHf1btq4cluNCyG7uM=;
        b=kMOGWG1f+jDYhpPLbg9YRLMFupGTBuGt9aYnPK1c1NzWapCizEy4pD+9uD5buwVDRb
         F8gTKec+rUJdd48L18bpu0xVptSKQA78nJorDoygmpe5eyITbajVOygiNbctZadPoUi4
         sS150kZkUlXy76oky6XCuyf2H8LWCRPAjMxS2qOA33PyXP4nOd/1YDslZ4YepyEf/B4f
         cfQh3n5HwBGtSeWzGy3Txt8NFczxMXiGfwDN/kcz7eQlqeoB1iz1N9Y9gFyRjOh4Tfnf
         9fTp3LQDXUz056KKU8YSWSzzbWlDPjZgHeTUlHR9LLuUvyxNcqUheKuO14uaAZhXOMZ4
         Liyg==
X-Gm-Message-State: AB4q+uGRsOIPMl2Tli+WkvTJf4txYzGS6zLUaOGGQXRkssuyWrig64SV
	h3j/DKpSH8HsUaGAQLZ9Mxzin6fjhPve23ef57EujGeZQVNDr3YCb9APqa0ozA==
X-Gm-Gg: AZFdTZfCP5ZAjvB4bqm6CJwkshcwThYWJm/WObbXWVCHtdGyDXzMQZFOijULb8IDARK
	zxEWnpoyHXMxzNCOcY7wkm8PsZ1dAKBI8/RWxdIa4mcOvdy0+whiEfo58Q2+IIyCbOC5HjXsaZA
	RyZuWlsAv35xHM2PZrMnJhucvVLauF4H9HS8VPGY2745Ss3P/8OMH/c8o9XCbUFknpdlQUukG9X
	Hv+PMiPdyOk5UwoccSECrtERGgqBRfs52+cRUHXMmsg9wRHZb9WcH8fwI8O39ZiqemuAkWa0lEa
	NhGPblIBbKTvjjDZ4Kd1Nxsb149EkZRLMtHwVAQ+JhUjq84dunUIsvL2cEY5iFqhgVoX9XVgJFx
	iUryFJgb4oxZN5IFAnkFRSfcZiCnbSmji9l/TtNXjgwvp3m17jAAPGllhd9SCOVXAityyEWJLZd
	l01bHjlxRZKg60tsrV4xevR04KZPdKs7D6xCPMbBxkWsIv0d4OtrCkY9s3xeKiS+0BYScjbt1Fg
	r+rVZ9zhrA26e6xX0I4RcXnB0R18g/a8mPRTtD9P8Usgc/ttddQ4oIX4Jbll/VcYLSqEb0cAvVe
	b/Um+NJ9pPouGNhtDbkGB33FV/30bf+61qu73TSovxB5qMrSZ/L9Pi8RWJjbveI7tGX7KrI2qVU
	SRWcwK+H7KaIUgE5O8mdRgvxzugwnrvg=
X-Received: by 2002:ad4:5f09:0:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-923c36b16b6mr75533796d6.27.1796869234513;
        Wed, 09 Dec 2026 18:20:34 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.29
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:30 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 13/18] test-manual: state the language of the blocks that are not BitBake
Date: Wed,  9 Dec 2026 21:19:49 -0500
Message-ID: <20261210021957.659483-14-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10947
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- json for the config.json excerpts, as suggested in review
---
 documentation/test-manual/intro.rst           | 72 ++++++++++++++-----
 documentation/test-manual/ptest.rst           | 12 +++-
 .../test-manual/reproducible-builds.rst       |  4 +-
 documentation/test-manual/runtime-testing.rst | 36 +++++++---
 .../test-manual/understand-autobuilder.rst    | 20 ++++--
 5 files changed, 108 insertions(+), 36 deletions(-)

diff --git a/documentation/test-manual/intro.rst b/documentation/test-manual/intro.rst
index 2512db79e26e..14c007b6976e 100644
--- a/documentation/test-manual/intro.rst
+++ b/documentation/test-manual/intro.rst
@@ -113,7 +113,9 @@ the following types of tests:
    ensure we have no single point of failure and can ensure the
    different distros work effectively.
 
--  *eSDK Testing:* Image tests initiated through the following command::
+-  *eSDK Testing:* Image tests initiated through the following command:
+
+   .. code-block:: console
 
       $ bitbake image -c testsdkext
 
@@ -124,7 +126,9 @@ the following types of tests:
    :ref:`OpenEmbedded Self test (oe-selftest) <ref-manual/release-process:Testing and Quality Assurance>`. We test oe-selftest on each of the main distributions
    we support.
 
--  *Image Testing:* Image tests initiated through the following command::
+-  *Image Testing:* Image tests initiated through the following command:
+
+   .. code-block:: console
 
       $ bitbake image -c testimage
 
@@ -146,7 +150,9 @@ the following types of tests:
    ":yocto_wiki:`Ptest </Ptest>`" Wiki page for more
    information on Ptest.
 
--  *SDK Testing:* Image tests initiated through the following command::
+-  *SDK Testing:* Image tests initiated through the following command:
+
+   .. code-block:: console
 
       $ bitbake image -c testsdk
 
@@ -175,21 +181,29 @@ Tests map into the codebase as follows:
 
    Some of these tests run the ``bitbake`` command, so ``bitbake/bin``
    must be added to the ``PATH`` before running ``bitbake-selftest``.
-   From within the BitBake repository, run the following::
+   From within the BitBake repository, run the following:
+
+   .. code-block:: console
 
       $ export PATH=$PWD/bin:$PATH
 
-   After that, you can run the selftest script::
+   After that, you can run the selftest script:
+
+   .. code-block:: console
 
       $ bitbake-selftest
 
    The default output is quiet and just prints a summary of what was
-   run. To see more information, there is a verbose option::
+   run. To see more information, there is a verbose option:
+
+   .. code-block:: console
 
       $ bitbake-selftest -v
 
    To skip tests that access the Internet, use the ``BB_SKIP_NETTESTS``
-   variable when running ``bitbake-selftest`` as follows::
+   variable when running ``bitbake-selftest`` as follows:
+
+   .. code-block:: console
 
       $ BB_SKIP_NETTESTS=yes bitbake-selftest
 
@@ -197,12 +211,16 @@ Tests map into the codebase as follows:
    which are mostly necessary to test the fetcher modules. To specify
    individual test modules to run, append the test module name to the
    ``bitbake-selftest`` command. For example, to specify the tests for
-   ``bb.tests.data.DataExpansions``, run::
+   ``bb.tests.data.DataExpansions``, run:
+
+   .. code-block:: console
 
       $ bitbake-selftest bb.tests.data.DataExpansions
 
    You can also specify individual tests by defining the full name and module
-   plus the class path of the test, for example::
+   plus the class path of the test, for example:
+
+   .. code-block:: console
 
       $ bitbake-selftest bb.tests.data.DataExpansions.test_one_var
 
@@ -226,23 +244,31 @@ Tests map into the codebase as follows:
    -  The code for the tests resides in
       ``meta/lib/oeqa/selftest/cases/``.
 
-   -  To run all the tests, enter the following command::
+   -  To run all the tests, enter the following command:
+
+      .. code-block:: console
 
          $ oe-selftest -a
 
    -  To run a specific test, use the following command form where
-      ``testname`` is the name of the specific test::
+      ``testname`` is the name of the specific test:
+
+      .. code-block:: console
 
          $ oe-selftest -r <testname>
 
       For example, the following command would run the ``tinfoil``
-      ``getVar`` API test::
+      ``getVar`` API test:
+
+      .. code-block:: console
 
          $ oe-selftest -r tinfoil.TinfoilTests.test_getvar
 
       It is also possible to run a set
       of tests. For example the following command will run all of the
-      ``tinfoil`` tests::
+      ``tinfoil`` tests:
+
+      .. code-block:: console
 
          $ oe-selftest -r tinfoil
 
@@ -257,7 +283,9 @@ Tests map into the codebase as follows:
 
          IMAGE_CLASSES += "testimage"
 
-   -  Run the tests using the following command form::
+   -  Run the tests using the following command form:
+
+      .. code-block:: console
 
          $ bitbake image -c testimage
 
@@ -268,7 +296,9 @@ Tests map into the codebase as follows:
 
    -  The code for these tests resides in ``meta/lib/oeqa/sdk/cases/``.
 
-   -  Run the test using the following command form::
+   -  Run the test using the following command form:
+
+      .. code-block:: console
 
          $ bitbake image -c testsdk
 
@@ -279,7 +309,9 @@ Tests map into the codebase as follows:
 
    -  The code for these tests resides in ``meta/lib/oeqa/sdkext/cases/``.
 
-   -  To run the tests, use the following command form::
+   -  To run the tests, use the following command form:
+
+      .. code-block:: console
 
          $ bitbake image -c testsdkext
 
@@ -290,7 +322,9 @@ Tests map into the codebase as follows:
 
    -  The code for these tests resides in ``meta/lib/oeqa/buildperf``.
 
-   -  To run the tests, use the following command form::
+   -  To run the tests, use the following command form:
+
+      .. code-block:: console
 
          $ oe-build-perf-test <options>
 
@@ -492,7 +526,9 @@ working correctly. The test would only run if Python3 is installed in the SDK.
 
 The performance tests usually measure how long operations take and the
 resource utilization as that happens. An example from
-``meta/lib/oeqa/buildperf/test_basic.py`` contains the following::
+``meta/lib/oeqa/buildperf/test_basic.py`` contains the following:
+
+.. code-block:: python
 
    class Test3(BuildPerfTestCase):
       def test3(self):
diff --git a/documentation/test-manual/ptest.rst b/documentation/test-manual/ptest.rst
index 2b86722145da..7b097c606a8b 100644
--- a/documentation/test-manual/ptest.rst
+++ b/documentation/test-manual/ptest.rst
@@ -13,7 +13,9 @@ hand, the test can be anything from a simple shell script that runs a
 binary and checks the output to an elaborate system of test binaries and
 data files.
 
-The test generates output in the format used by Automake::
+The test generates output in the format used by Automake:
+
+.. code-block:: text
 
    result: testname
 
@@ -117,7 +119,9 @@ test. Here is what you have to do for each recipe:
    script where you will refer to it using
    :term:`SRC_URI`. Be sure ``run-ptest`` exits with 0 to mark it
    as successfully executed otherwise will be marked as fail.
-   Here is an example that starts a test for ``dbus``::
+   Here is an example that starts a test for ``dbus``:
+
+   .. code-block:: shell
 
       #!/bin/sh
       cd test
@@ -129,7 +133,9 @@ test. Here is what you have to do for each recipe:
 
 -  *Make sure the test prints at least one test result*: The execution of the
    ``run-ptest`` script must result in at least one test result output on the
-   console, with the following format::
+   console, with the following format:
+
+   .. code-block:: text
 
       result: testname
 
diff --git a/documentation/test-manual/reproducible-builds.rst b/documentation/test-manual/reproducible-builds.rst
index 4e39cf3f79d8..f3ea8c3a7666 100644
--- a/documentation/test-manual/reproducible-builds.rst
+++ b/documentation/test-manual/reproducible-builds.rst
@@ -87,7 +87,9 @@ it always depends upon the paths it is built in.
    classes, etc.
 
 To run our automated selftest, as we use in our CI on the Autobuilder, you can
-run::
+run:
+
+.. code-block:: console
 
    $ oe-selftest -r reproducible.ReproducibleTests.test_reproducible_builds
 
diff --git a/documentation/test-manual/runtime-testing.rst b/documentation/test-manual/runtime-testing.rst
index 951017c18c6f..9d84a9e86a72 100644
--- a/documentation/test-manual/runtime-testing.rst
+++ b/documentation/test-manual/runtime-testing.rst
@@ -56,7 +56,9 @@ In order to run tests, you need to do the following:
          -  Ensure that your host has the package ``iptables`` installed.
 
          -  The package recipe ``qemu-helper-native`` is required to run
-            this script. Build the package using the following command::
+            this script. Build the package using the following command:
+
+            .. code-block:: console
 
                $ bitbake qemu-helper-native
 
@@ -230,7 +232,9 @@ The final thing you need to do when setting :term:`TEST_TARGET` to
       TEST_TARGET = "SystemdbootTarget"
       TEST_TARGET_IP = "192.168.2.3"
 
-#. *Build your test image:* Use BitBake to build the image::
+#. *Build your test image:* Use BitBake to build the image:
+
+   .. code-block:: console
 
       $ bitbake core-image-sato
 
@@ -324,7 +328,9 @@ You can start the tests automatically or manually:
       TESTIMAGE_AUTO = "1"
 
    Next, build your image. If the image successfully builds, the
-   tests run::
+   tests run:
+
+   .. code-block:: console
 
       $ bitbake core-image-sato
 
@@ -334,7 +340,9 @@ You can start the tests automatically or manually:
 
       IMAGE_CLASSES += "testimage"
 
-   Next, use BitBake to run the tests::
+   Next, use BitBake to run the tests:
+
+   .. code-block:: console
 
       $ bitbake -c testimage image
 
@@ -408,7 +416,9 @@ If your image is already built, make sure the following are set in your
    TEST_SERVER_IP = "IP-address-for-the-test-server"
 
 You can then export the tests with the
-following BitBake command form::
+following BitBake command form:
+
+.. code-block:: console
 
    $ bitbake image -c testexport
 
@@ -416,7 +426,9 @@ Exporting the tests places them in the :term:`Build Directory` in
 ``tmp/testimage/``\ image, which is controlled by the :term:`TEST_EXPORT_DIR`
 variable.
 
-You can now run the tests outside of the build environment::
+You can now run the tests outside of the build environment:
+
+.. code-block:: console
 
    $ cd tmp/testimage/image
    $ ./oe-test runtime
@@ -433,12 +445,16 @@ Here is a complete example that shows IP addresses and uses the
    TEST_TARGET_IP = "192.168.7.2"
    TEST_SERVER_IP = "192.168.7.1"
 
-Use BitBake to export the tests::
+Use BitBake to export the tests:
+
+.. code-block:: console
 
    $ bitbake core-image-sato -c testexport
 
 Run the tests outside of
-the build environment using the following::
+the build environment using the following:
+
+.. code-block:: console
 
    $ cd tmp/testimage/core-image-sato
    $ ./oe-test runtime
@@ -579,7 +595,9 @@ data:
 
 Here is an example JSON file that handles test "foo" installing
 package "bar" and test "foobar" installing packages "foo" and "bar".
-Once the test is complete, the packages are removed from the DUT::
+Once the test is complete, the packages are removed from the DUT:
+
+.. code-block:: json
 
      {
          "foo": {
diff --git a/documentation/test-manual/understand-autobuilder.rst b/documentation/test-manual/understand-autobuilder.rst
index 8a76072f6550..acb15dabf08f 100644
--- a/documentation/test-manual/understand-autobuilder.rst
+++ b/documentation/test-manual/understand-autobuilder.rst
@@ -20,7 +20,9 @@ each of those targets on a separate buildbot worker. To understand the
 configuration, you need to look at the entry on ``config.json`` file
 within the :yocto_git:`yocto-autobuilder-helper </yocto-autobuilder-helper>`
 repository. The targets are defined in the ``overrides`` section, a quick
-example could be ``qemux86-64`` which looks like::
+example could be ``qemux86-64`` which looks like:
+
+.. code-block:: json
 
    "qemux86-64" : {
          "MACHINE" : "qemux86-64",
@@ -33,7 +35,9 @@ example could be ``qemux86-64`` which looks like::
    }
 
 And to expand that, you need the ``arch-qemu`` entry from
-the ``templates`` section, which looks like::
+the ``templates`` section, which looks like:
+
+.. code-block:: json
 
    "arch-qemu" : {
          "BUILDINFO" : true,
@@ -276,18 +280,24 @@ The standard ``config.json`` minimally attempts to allow substitution of
 the paths. The Helper script repository includes a
 ``local-example.json`` file to show how you could override these from a
 separate configuration file. Pass the following into the environment of
-the Autobuilder::
+the Autobuilder:
+
+.. code-block:: console
 
    $ ABHELPER_JSON="config.json local-example.json"
 
 As another example, you could also pass the following into the
-environment::
+environment:
+
+.. code-block:: console
 
    $ ABHELPER_JSON="config.json /some/location/local.json"
 
 One issue users often run into is validation of the ``config.json`` files. A
 tip for minimizing issues from invalid JSON files is to use a Git
 ``pre-commit-hook.sh`` script to verify the JSON file before committing
-it. Create a symbolic link as follows::
+it. Create a symbolic link as follows:
+
+.. code-block:: console
 
    $ ln -s ../../scripts/pre-commit-hook.sh .git/hooks/pre-commit
-- 
2.50.0.173.g8b6f19ccfc3a

