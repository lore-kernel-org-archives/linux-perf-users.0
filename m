Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766718;
	b=H+SeMxlu8VQOCgqNrBZI+/BOL49DIE1zag/MWhE3UJXsySVZ63+fhuCNNSWs6aPM9tA7
	 ADCHmOLF7j8WcE3cjGR4qKnGLgv2p2cXMPZs3CcoJkWffvdz/p+a7syg0Q2Bw/hXIRIkq
	 DIuK97L4kTcJFVmt/stO0S4Toiuf2ZouRjKOhYG0MWcYKaBINe91vw/+53zr3HFVFqcqj
	 CpKy+4noJd4izX4SABFrXrF7WKuxYfTmr58cxcKyx0e8QzqUD9tl9XrBwaD7k4lfDZIaz
	 QOzAkyoIURn88smnunSrgjlZahI3kAggzloIpyxzQtwjp85sKOtLDu4PbRl//HwoYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
	b=t26saHzbKSVixZb+IqVXU1SJ5zmzl6j5OOL4BTGn87c9Ji62dERKZT9vUFpFsnJlgewZ
	 UMSrbTgXMaqb2TZ/f8E17dbfqB45wL1h2eI7MjgERSfnrD6ZKxR3KU8Mz340ykueeKEAx
	 xoeovYEgA/Gz46vwr9ZECcz2aoI4IIPSx8OR17Gn34taE1TFbmAUk+s396M74kjvxEYVH
	 FosGBtOcnYAGKSNySJEUbtKQ0UL+JqGxc/i8Ci+vfQZ6hKr8/JaIGMfZJt2U+FymQSCet
	 i5LcQ5DDSKVoaIf6kBRe0U5OUkU+ksjnhGI3zKy7WbEzvKVd4Y6kKkpHRbeEVPI690A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwxo2kB8;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0413606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0413606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwxo2kB8
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so416394eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766717; x=1797371517; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=kwxo2kB8x85X3gMdOWsQ1daCogqo+D2p7zLB3cL7CGIiD4hjDWXiRV1y5irRfwao8D
         lMuDw/NaPE/ecBA92D1xLPvnGNak1NXzQNfroGFutITWjxK4RBO4AMeZsqmr3LEsCR93
         XqtyCuJkresuL6sgQ1LHtnlZCBEI5JJl4k15T5EC371+1N0aI46hGITJWXbtS8UYCjF4
         hl0YLoQ92tQTPX7Lv2dShtIu4vmF4Xw8J4r5m1pZGkp46FssStIYlKA0It+xY4NJXADq
         NtHqLICZ0IRw7l0eUOs01Mch6DCn1YBFvxa3uKwlBbt6VZMF+jcz1lPOSWhmZom/nVAO
         RE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766717; x=1797371517;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=WAhWkAnk4TrmDG2Iy1PGhWjkwwyIHzsgt8SxIFZL2/R1Wzdt1/7sWQpcGfNZ19T7GL
         dueniyohEQqk7sjwJQYC0thlLBdBngS35VF8/Gj5LAvzyfm7UHRScu8X8xRism2nhsUd
         PxZnwDN+s6Ox+ao2IcwNqQnZw4nOr1xQIUUAKWiZe9FenlJkaysn6JMJy/RoObrJRFD+
         In1SlFiztNvqaBWY5ak7nxBppgaXGAisxwVB2fngTjrY0WxXulN6OGQSo4X40zvUB7zB
         1RmmIVzCDIcVy9GSI1F77scdhht4yEtfZGbJRtk7/Ulto3ATsCLiBdrKqF+8J1auPVUK
         2nfA==
X-Forwarded-Encrypted: i=1; AL+hErG4Ghk0pkVFBzC+nt9PxwOXg0RMHmt/udq9MEM4uqFxCiKV+9EUwSU5Hnzy3MZNXDL9F/MzG9Ne95d/YV2nLhdq@vger.kernel.org
X-Gm-Message-State: AB4q+uENPD4O6XIe601Xt3LTYgZAZTXPxF4j6q/1mPVHOsUPQgmn4YPv
	G8ygNtqp61MdpzMnzrhFqnJOhbNG42kG/Pe9cAixvPn80q77W8rN8C3GSWlP6zHrPZuZcLwsz4O
	p2HNNoNGO2A==
X-Received: from dybgr27.prod.google.com ([2002:a05:7301:201b:b0:383:15bf:9a20])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:40da:b0:381:761b:f335
 with SMTP id 5a478bee46e88-389bc35a914mr715961eec.6.1796766716512; Tue, 08
 Dec 2026 13:51:56 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:46 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-16-irogers@google.com>
Subject: [PATCH v1 15/16] perf test: Add CPUID matching tests for other architectures
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Test strcmp_cpuid_str() for the ELF machines other than arm64: exact
matching of the test and common tables, x86 stepping specific and
stepping optional matching (including incomplete and non-x86 CPUIDs),
PowerPC PVR matching, conversion of x86 and PowerPC HEADER_CPUID
strings, and regular expression matching for RISC-V and s390 CPUIDs,
where RISC-V's hyphens don't imply an x86 stepping. Also test that
arm64 MIDR matching rejects non-hex and malformed CPUID strings.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/cpuid-match.c | 96 ++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/tools/perf/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
index 68c9058e5768..00a9c2bdd0a9 100644
--- a/tools/perf/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -33,12 +33,108 @@ static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
 	/* Different CPU doesn't match */
 	if (!strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd4c0", "0x00000000430f0af0"))
 		return -1;
+	/* Non-hex and malformed CPUIDs don't match */
+	TEST_ASSERT_VAL("non-hex testcpu",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "testcpu"));
+	TEST_ASSERT_VAL("non-hex x86",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "GenuineIntel-6-55-4"));
+	TEST_ASSERT_VAL("trailing garbage",
+			strcmp_cpuid_str(EM_AARCH64, "0x410fd0c0", "0x410fd0c0xyz"));
+	TEST_ASSERT_VAL("empty hex prefix",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "0x"));
 
 	return 0;
 }
 
+static int test__cpuid_match_exact(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	/* The test and common tables are compared exactly. */
+	TEST_ASSERT_VAL("same", !strcmp_cpuid_str(EM_NONE, "testcpu", "testcpu"));
+	TEST_ASSERT_VAL("different", strcmp_cpuid_str(EM_NONE, "common", "testcpu"));
+	TEST_ASSERT_VAL("no regex", strcmp_cpuid_str(EM_NONE, "test.*", "testcpu"));
+	return 0;
+}
+
+static int test__cpuid_match_x86(struct test_suite *test __maybe_unused,
+				 int subtest __maybe_unused)
+{
+	const char *zen3 = "AuthenticAMD-25-([245][[:xdigit:]]|[[:xdigit:]])";
+
+	/* Stepping specific entries. */
+	TEST_ASSERT_VAL("stepping match",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					  "GenuineIntel-6-55-4"));
+	TEST_ASSERT_VAL("stepping mismatch",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[56789ABCDEF]",
+					 "GenuineIntel-6-55-4"));
+	/* The stepping is ignored when the entry isn't stepping specific. */
+	TEST_ASSERT_VAL("ignore stepping",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-(97|9A|B7|BA|BF)",
+					  "GenuineIntel-6-B7-1"));
+	TEST_ASSERT_VAL("model mismatch",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-(97|9A|B7|BA|BF)",
+					 "GenuineIntel-6-55-4"));
+	/* HEADER_CPUID is "vendor,family,model,step" in decimal, model 85 is 0x55. */
+	TEST_ASSERT_VAL("header stepping match",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					  "GenuineIntel,6,85,4"));
+	TEST_ASSERT_VAL("header ignore stepping",
+			!strcmp_cpuid_str(EM_X86_64, zen3, "AuthenticAMD,25,33,2"));
+	/* 32-bit x86 uses the same comparison. */
+	TEST_ASSERT_VAL("i386", !strcmp_cpuid_str(EM_386, "GenuineIntel-6-55-[01234]",
+						  "GenuineIntel-6-55-4"));
+	/* Incomplete or non-x86 CPUIDs don't match stepping-specific entries. */
+	TEST_ASSERT_VAL("incomplete x86",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					 "GenuineIntel-6-55"));
+	TEST_ASSERT_VAL("non-x86",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]", "testcpu"));
+	return 0;
+}
+
+static int test__cpuid_match_powerpc(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+	TEST_ASSERT_VAL("pvr match",
+			!strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "0x004e0200"));
+	TEST_ASSERT_VAL("pvr mismatch",
+			strcmp_cpuid_str(EM_PPC64, "0x0080[[:xdigit:]]{4}", "0x004e0200"));
+	/* HEADER_CPUID is "pvr_ver,pvr_rev" in decimal. */
+	TEST_ASSERT_VAL("header pvr match",
+			!strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "78,512"));
+	TEST_ASSERT_VAL("header pvr mismatch",
+			strcmp_cpuid_str(EM_PPC64, "0x0080[[:xdigit:]]{4}", "78,512"));
+	return 0;
+}
+
+static int test__cpuid_match_regex(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	/* Three hyphens in a RISC-V CPUID regex don't imply an x86 stepping. */
+	TEST_ASSERT_VAL("riscv match",
+			!strcmp_cpuid_str(EM_RISCV,
+					  "0x489-0x8000000000000[1-6]08-0x[9b][[:xdigit:]]+",
+					  "0x489-0x8000000000000108-0x91"));
+	TEST_ASSERT_VAL("riscv mismatch",
+			strcmp_cpuid_str(EM_RISCV,
+					 "0x489-0x8000000000000[1-6]08-0x[9b][[:xdigit:]]+",
+					 "0x489-0x8000000000000708-0x91"));
+	TEST_ASSERT_VAL("s390 match",
+			!strcmp_cpuid_str(EM_S390, "^IBM.209[78].*[13]\\.[1-5].[[:xdigit:]]+$",
+					  "IBM,2097,705,T01,1.3,002f"));
+	/* The whole CPUID must match. */
+	TEST_ASSERT_VAL("partial match",
+			strcmp_cpuid_str(EM_S390, "IBM,2097", "IBM,2097,705,T01,1.3,002f"));
+	return 0;
+}
+
 static struct test_case tests__cpuid_match[] = {
 	TEST_CASE("arm64 MIDR", cpuid_match_arm64),
+	TEST_CASE("Exact test and common tables", cpuid_match_exact),
+	TEST_CASE("x86", cpuid_match_x86),
+	TEST_CASE("PowerPC", cpuid_match_powerpc),
+	TEST_CASE("Regular expression", cpuid_match_regex),
 	{ .name = NULL, }
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

