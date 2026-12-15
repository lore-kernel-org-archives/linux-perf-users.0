Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378567;
	b=jLPd4mB3IPt24PIUFvRdfqLz9sgGnvNpn/Jcs+iwiMLG6jogmHUF69YYVNnxgu1bfRRm
	 /FITHfTfEaTGSEudlPRG/8uNHIAlTUXukeaODfI9vP+5HXaj3HrGjXehHWiRoXi2c3rbN
	 YqBVpKcmcYoU/J1bEMoN3+Bjb7TKoC5gW5C8WyavmIaPjNR2sutdM+QW02yUlCgyD2xBK
	 vYbWwVLfYfgws6EAMjgUkXLmjLwNbkDtA+VGQSVHR2y5yOIp7YDn+FkGlGmCym3kEcEgX
	 byovBBgBpI26OCj0I5zRxcJGGpM8GE4TOysjSgxz4Q4GroOQgGiXH9Vi8alnaFMBCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P/VqmoUMfG0ZoAokqWww7/gjz6TFRpvwNgAOGroZ5aA=;
	b=lJ3wqnQRwlTkVDW+3RwPPqYw2edSToR9vUq6M6MwHswr7FXAdnskFpvuMWa9Uw56jHAo
	 bu8gClvPmUd9jPUz2uM5isNSOWA9IF/VkgDTDgYwv8WmkXaABnC3AgpqnuC6Z5W8uPuKC
	 jogswwruhw40SGECwWZrT7LALlhmiPSW2lkPMHzLYK9IuSwieVtsHCkVUjOcQQ0Q2VeBU
	 HJPh+cdwJIlE5Z8QxQ5GsvPvpNb01oY6Mb1cwdZ1+1Gv5vV5VpjN99IhQjy0gGhleSCcj
	 eepEkLKTlQQtNEIpR20qBqFCUimntc+wv6/gMpAEd60+kADhnRHUbUit7aDVn0HYjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lcuVbGZq;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27423606A331
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27423606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lcuVbGZq
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574f8578e48so1408645b6e.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378566; x=1797983366; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/VqmoUMfG0ZoAokqWww7/gjz6TFRpvwNgAOGroZ5aA=;
        b=lcuVbGZqgSioT39sFSEwQSY26E05Nu0P649Ru2b0igvlf/RseOw96eNQ4isXthSG/G
         UfL40gSxOsfFhLSNi33qeZNhlXoQ+CadFpnSQkNIl8ZAJ9X6t1HK/lXZ5plfm8pzUh3S
         VnW62cpoop4FyUPzL555jr1dU6ZqPXLJAYgUf0sRiwb1T98wIxHEK39deHdMB4T9NgDU
         1+i7sVXDEvxk5jcHVC0sLyAKG1/d47n0sZm7N+7WgptdqRRitHsYd57E7i2WKoSdUatX
         TptTcUWPZeTBUyxbgWD5z0TrYzKzP0xO5DhClFPJnKJQ3JoNqSA4+rYN1kdFMkSm7Xun
         rDeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378566; x=1797983366;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/VqmoUMfG0ZoAokqWww7/gjz6TFRpvwNgAOGroZ5aA=;
        b=HvgJfqK0c+Moi0fu/h8Qt7TyjjaoP8jINt3/8mFWgeA6GvWFsxM+Wno6ShmS2A811/
         uJTNkVphohtEyZx7wsriXoxFXI65eORUfwC4LmwdoZMpfwfac3nCG4wQeXmwhTjWw05g
         dNR9fyB/O3nwEowyOZwZFAzRiz22iDcI2ouWX7f2KrKW0JgFdA0FssCU5jx96pPvXkNc
         q87Vl8BZtTMJpHyKxMBC6suuoHHXRA0M9Q2AIahnFyWHb41DVhQhXQpG/Y78LRNFzw3I
         C4Ow9fZB0zTeoyQfqLPTH04E4N2n0kKVPC+D0T0iqDFGN3ROpj019Idc6/XZOgoTARoa
         a5pg==
X-Forwarded-Encrypted: i=1; AL+hErGdmE3Is8sIQODBQF69C6UKqjnByKq7mYNeHUNd5em3yfaqAyxj+VCA/ryiSipmvBeF9pCZAZHQvsnxfCTkd2BE@vger.kernel.org
X-Gm-Message-State: AB4q+uFInC1rCsB3S3B8yj+0P8CE5wT9QJ/mtKWFHo/YO1mMugK+0Z/d
	k0PzIjmVywhoznHv2Ni6dTZOYdXM4upQ5OAEUafXaWX3ccqUlZpj3Nocg1PlK6uOAWAuMi1yYPL
	bQqnX9irFCA==
X-Received: from oiwq24-n1.prod.google.com ([2002:a05:6808:2018:10b0:56d:b7b4:fabf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a08:b0:56a:608:c445
 with SMTP id 5614622812f47-5824268b5f7mr398724b6e.51.1797378565824; Tue, 15
 Dec 2026 15:49:25 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:32 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-16-irogers@google.com>
Subject: [PATCH v5 15/16] perf test: Add CPUID matching tests for other architectures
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
PowerPC PVR matching (including rejecting negative and >16-bit PVR
fields), conversion of x86 and PowerPC HEADER_CPUID strings, and
regular expression matching for RISC-V and s390 CPUIDs, where RISC-V's
hyphens don't imply an x86 stepping. Also test that arm64 MIDR matching
rejects non-hex and malformed CPUID strings.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/cpuid-match.c | 105 +++++++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/tools/perf/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
index 68c9058e5768..1bedeaa8b23d 100644
--- a/tools/perf/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -33,12 +33,117 @@ static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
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
+	/* Out-of-range or negative PVR fields must not wrap into a valid PVR. */
+	TEST_ASSERT_VAL("header pvr overflow ver",
+			strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "65614,513"));
+	TEST_ASSERT_VAL("header pvr overflow rev",
+			strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "78,65536"));
+	TEST_ASSERT_VAL("header pvr negative ver",
+			strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "-65458,513"));
+	TEST_ASSERT_VAL("header pvr negative rev",
+			strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "78,-1"));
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
2.98.0.rc1.278.g4ba0cf19fe-goog

