Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486444;
	b=enOir8rHdBmhJJhnBB6RfJ26m9F0/d4Fq2fIAmAv5ohGZbUy114ADPCYZwhAgcnJb+BL
	 DAoYd4h6Xl5uqSh8PQbA0DfECzqD3pQvi9Mxb00Hd90fFF+Wi4Vl6O1AQ2lY2mw1ZWiBs
	 rzkyf/kpTfXhmlpYXtPrgkmAYxUYu6G78yLYA726p4xNszEmG8rMS3VdUnFofKHlK8IZY
	 xKe5yduEAdKDKv3NMrcHWATjBHM3EzQ8BZfbJ2AvWIWLfG/RDi9YSyWis+1T92CbRKHV9
	 xvMmGIaNjpMOch/SKeDwiV9fxs4H21hDv3nzEnJwl+nDYQK80EuVrxPAbSgu8Yh7i3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
	b=wcXx6Nibm4mCCIKjy1oQee7IuH8STjzf1GZcUxTuKeMHdEcGVsRbM1rA7rskj/2YaqOk
	 YEKVYWIuHDscwKG7a66L8TwKwDkI/VfAfHTQlmGridygQa3oc3Iuevj0mtbep2gS/CQqx
	 UY7aW+JbPJQSpQi4PP+/HAajDPcsMA3W8OI7UrZ8xuepMDiJZzJaNmCMZwj+RCPcJaflO
	 Y8S+ApgiJOsHEBSxaUgp/rtIKaY1XzHOUS8F+aLyyvYbdo/0NTtZiQodq80rj6/FQgo0w
	 ShSPJytqmYP4Vbt+UTEWdJR2aUAHLAeCSxKz9x08gRoleC3g96uZ2fNA0l9nBudMnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1764A606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1764A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1l6KkpL
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1128964eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486442; x=1798091242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=d1l6KkpLTgBMPd2Z4FU5gaSWc8rV043qcybkohjsgJNtlCxwPmwjPOx8jvpD6xJ7LH
         ebbuRE9fmSoNeAWKh/gUwfy7Klw8bibZmRgp2+32+gvBvX4TOTCz1sdG1reKGG8YKOX5
         4/GZ/CX+OR9OZCMZ5rY7S/UoJldYcfzhUu50C1ApiklEonjYBIGKszVXTht6Cu+y7UCW
         ODB4ty/AYwq3RYYlaORzPMBKw3/h66ucQXbdjIKp2KXyU5uI0Gvkz4/g2I6takbKkERq
         6ZoHJUpU3y6TBglFL7xhrSkaFZbz0CpNfEYuyujOwCULP5ACE1MFeLCxAnyjv83VLic0
         r3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486442; x=1798091242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJkQX2/U21OwQdFsz95g6ePYLQXFL01tfWLK/cW3rX0=;
        b=WCin4cZJvIx9B3T415h+SRZuTl06dRI6D8Wmv3cUCYt3TQs9Xoh1wUjND7ebFy3LDj
         QRKuq8Ru70kelxAfZlzGLClWTxIYrT5o5m3J+ZuV676IwdTGwGXYKeiNbWDHvp+dE/5D
         Hc3DUVIraSXPETJCD6EOnAm97+7r1Z5E7qOABz9KQhGktkSRwcVYWL57fZZZ4ghFz6rf
         rSSjPI1S5pkInNbguGUfpDfDr6iQ/fL4+bxp2xZGIhcOscYaBS/tcdUG0Xy0JJRUo8tG
         2r+4TRPUjRFKyYXE+qEyU+bLTAvY1HcmkcuqPXYiO3XLHTmsueN162YeX7l1gtSvhzm6
         xdcw==
X-Forwarded-Encrypted: i=1; AL+hErHMV2xepFC3P+97y0rVlheikfqQu0aD2H3liFGAgYPzJf/GMko2KcYaOVfiuTBnoEqFbFYRh8vwN0qTgwDZcte7@vger.kernel.org
X-Gm-Message-State: AB4q+uFeq560/AT6kh/Jh9klSxRTnK05VTAl4Iwar0C8woV4MxFDZsgD
	AjR/HKNPx9+qv1536XU9d/whvH3yvP0TFQb5N3U6hgDC5Na6Ldj5qAyS38ForBJMo0uJY2Wuctj
	vphbZMeMecw==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a2c5:b0:38a:45de:f6d6
 with SMTP id 5a478bee46e88-38a725f2b25mr916684eec.19.1797486441743; Wed, 16
 Dec 2026 21:47:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:24 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-10-irogers@google.com>
Subject: [RFC PATCH v6 09/15] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

