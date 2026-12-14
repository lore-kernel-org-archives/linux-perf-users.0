Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292117;
	b=tiOPnk9Zccq55eQUnYO5DUBpfp+uAXrsu7N1uSsNPkkEvpHqe7bHnKDde5WufjFWERKX
	 GoiM1ldZWxrAIamEFfaLh/qBFbmeJW3XjCLQz9ToCnKShKoGvT2WLCfO0oQufDZ80V5gf
	 gbFHrFhmAeoKLiLTeZjuFddEfQrsK2l8lftgOzQO52TR6ZyUzWxp2C9PqN4hOH1V3eOzR
	 CzvNsm5F6AmqLitO6svo99HWcDu+CyC3oPU9sEJHxU2tkj5HZ1qFHbY928XnbBCknEAvg
	 chhnQY5AilrVUtBbX+Lmgh3OsydcXwBr3HD8Q4MtQaFM9cZoIqzerhuEu3wix1qQO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
	b=I39H5L1qImFyb51is7Ep6mepJQXDgAfbMDO1pPN0APLRThdnKfpkFROf2kIs0TKWsEKG
	 SO3x6F/wUnvNp+awST/A1wtellQmOGChg4epGM2vcY2fmde3vRa93ZO3sOA8Maj+XtZxu
	 3JiL6sWI6+La/+Dewgd6mt/iMukoghAKs0ez0CvDoCcd7lLw3JNF86VRcu/6oE6kjuFVk
	 puWsu+JmAWvEYaHcQQcVQtqbxDy0KIwuV61ddf6BExROAusaIqBmSZqgAKiJHsAVzGvgu
	 p4rVgNgBzSeUSdBa2b9hcUZlRliL7+wOIlZtFaGHip/hkcqQgpeYcyW8YqLuJWemqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mScBbj+i;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B94606A33C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B94606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mScBbj+i
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c433693a0so291843eaf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292116; x=1797896916; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=mScBbj+ikktwbAk8OTuRjHrfo7hO5ZEKgW+/Hu0O5VwkgB5ztlh+8zHDyIHRDTjmiG
         PDPqr2G1kQ0B3XAtCxm3/Pp5mLceawyFS1hadZkkb9WP2+VCs1h67wQ0cMaK1IYh+Toq
         r648V27SKzzQYj8rwmEBF1UQ9lzDQ3wO7dsUEGtuiIjbcwtSiQ13Bm9hmKx/IBuPGsVP
         6KJzGf+413i1K0sGV0REBYeJidpd6p2yJi8cFFFE4mROwXsFwXOHNME3aQ5xBBHKPQlZ
         BGOuiTUMQSEtQmzB3vAUYLP6OtYZTyCByL+w7R2tlCi461DrwF2UZ8b8VdC3CBTUt73U
         6vaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292116; x=1797896916;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=GKlNFDrr2H8kAwA0uDDnhBVxggMS0tviMxAacQOP1v+n0JcMuDc1F8cqUzWd9AuttV
         f1LLVh+BLF4pdcg8hBsXiDbbYvUa0ZUjEK6+E1xyfPIkVJO/WyvqeBQZyILstscPisg5
         1RFHUHnRBJn/Ulxm36Aii+uRq6GCe/M/sPZGdoOsJTb/69eKFkvbURQDWs5aqOWuahkN
         yVr6QVjKzHJnkteT9Dk2bdDB/6wTajSIWDw4+NhBjnYAKq90Kleofmu2slxZbUo7eyjh
         vv+20784hEhPLbvkZea3X7032kT+CwpmOeqwvmpJngpmttljN+Wwq8Ae57v+8r5uNSYj
         y6GQ==
X-Forwarded-Encrypted: i=1; AL+hErE2uCG+5NYie7l79AkKG8l+TUMXidXvXTtVBv4ra8oc5U2cGOqLTsTJf08VNg/kk0hggTRjYkLer1CpLypi1d5O@vger.kernel.org
X-Gm-Message-State: APuU4Z9HWCIb/9pwB+7Vdnk8TE2fS0+xhxhv9fPqQ41ECHZabzS0QatG
	zLOo7G86eR3KCeHP43Vv/zNfPPGisTA7H9TewzStfK/Pmh+oJtjePPf+Tpe9wYMU3cx151shDD4
	qweN2uZZ0uQ==
X-Received: from jasx2.prod.google.com ([2002:a05:6638:1602:b0:624:481d:f967])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:60a:b0:71b:89ce:baea
 with SMTP id 006d021491bc7-71c623c1f33mr7590082eaf.38.1797292115684; Mon, 14
 Dec 2026 15:48:35 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:46 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-16-irogers@google.com>
Subject: [PATCH v4 15/16] perf test: Add CPUID matching tests for other architectures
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

