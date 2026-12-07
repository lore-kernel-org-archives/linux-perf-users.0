Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618056;
	b=lYY3KBaCm8M16W+oSyGrf8RTAko5egnCg0jqW6sr6OETL0OGYC5/51H/S3EHrhFtd/Oc
	 8Kmf8keErgQglNaaimM85RhbZWkPHGV94F7FM62yA0ViBUQJTMW/Vbg4VCSpenKQBGXdw
	 3x4KjJE+4JXebN8Mr0UA2gpllna5GahsN8s3rB2HcTQ0LtIuvjxkT6hH66n4YY8IhRexU
	 iPs0wcC0uYhiYHChukeC0eowXavippXY8E2Ze2JEYd08sj+wzUZHLtMYxdRAszddQnqrd
	 ZEzEK1tGjKqxwM6Dx8Wp2nGcqAiFvWNgh1ENZQ0WdGE1mK1hEjuPWk9kBChbRtZFLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
	b=V9fmuwOdZCf8GntzB59+AJgBmbzCOmkIqFYC94lx7skQFITFYHpDjBV/f/+gXf2+o1Dd
	 8jB6do5koDnjtVzFkRfuICDqyAGZec3vMVeWCDR+5HUhSpd0Sgs6uRaBfeIoYwkaqkPC2
	 wpc0svP0dBhxsPMkYY6y6MejTU68eljoYRvdHyOUqzSYeTtY0c/GixrcXUAWt4Iwjjk/Z
	 1VVLMq6kobtW5VSnQMk0XXdanHLUvjUS9nLw5qE+NVUNjl91bLT8W6LW15YMbtur8WV/Y
	 9n+TfN9smFm2h9ox7ieShdXHXxj6pwOhjbAEwL+RgpHYNDlarcke8Ap4z7il2XsPOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PLoU4Y1/";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519C5606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PLoU4Y1/
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2848490c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618055; x=1797222855; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
        b=PLoU4Y1/AL//xHOD16wILlq39zluu/0rG0EPKktFEstrjJ118jhy9UIBLYS4DD2tGB
         ggK2AWM3aOp0vMrGV0IYfeus+etp7skmESzd5JpTeUIuM4ygJkVHFDKA/ksfCtQTUfhD
         43CveF1l0woAbV/pvB0r9Ce8nuQTDXLrV8Cl4L7bvQjDZDPga9MHEaPZjzMEBC9s7qU/
         ibO0+7efZeF8gOUa651WbyNSYUmuvv1w+XQ+mTl1ICHPogz0v8KiUHZSgm3c8P+kumCa
         CoohLroTJWWDBejJ1AEWM9HkXr7KeAeXB6uEr/PqaNuvWXn/V6w1O0/BoJZrqd0amNeH
         zHtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618055; x=1797222855;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
        b=dYtveIwMT/vSuaTQ+qyOyh4KpQIoSm5VfGvjmh/xU7n5qk/uDlynzn+n8dWD7W3Kx+
         aHx74iNIhQVwcLf/MhjEIbUzGvlM8u7BpMNZzLvUEgegEs4FSwOiS61OeJGuityJ2hBj
         9kTPRMHbKYaytx1hirwYwY3p3zUY9XK/gPQ7Mu8jR4+BhxJl8gocA8wgfVVrm6WrF/5y
         cJGyO/pe/bTyGHdLQ7LEISlEmuW2oikcvHwOzWVnrzx4ptg74HrNtdWGHw+RbZhGRCCv
         ovMSiE4GDLNHNMwBA27cv6RhMOz11gHqE/sa6Q9t0NXIWKNQDOpBH40t+pDm2R5DIJIt
         Qvzw==
X-Gm-Message-State: APuU4Z/75f1/wy5aqsK8BCOK1O6vIRo8yIlHFDUxD6BeL1Frvi7oWl1h
	YzH+wHIUeYjo7GXSVkHXaDJx6Jgfg9qFY3J3nftOn50CG6UEzrFo99o+0zQS5hwXwAliS/CmOyK
	TgQfKswL9PA==
X-Received: from dlah16.prod.google.com ([2002:a05:701b:2610:b0:19a:484d:c761])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ea55:10b0:192:74cf:1db2
 with SMTP id a92af1059eb24-1b5ed0cb45emr1697027c88.11.1796618055109; Sun, 06
 Dec 2026 20:34:15 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:59 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-17-irogers@google.com>
Subject: [PATCH v4 16/32] perf test: Add CPUID matching tests for other architectures
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Test strcmp_cpuid_str() for the ELF machines other than arm64: exact
matching of the test and common tables, x86 stepping specific and
stepping optional matching, PowerPC PVR matching, conversion of x86
and PowerPC HEADER_CPUID strings, and regular expression matching for
RISC-V and s390 CPUIDs, where RISC-V's hyphens don't imply an x86
stepping.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/cpuid-match.c | 81 ++++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/tools/perf/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
index 83e2ca39a853..7b06dbf65335 100644
--- a/tools/perf/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -37,8 +37,89 @@ static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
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
2.56.1.915.g69d5ec7298-goog

