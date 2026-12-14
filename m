Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268753;
	b=TNIqObaEVwumji8qNCeZ+8+KdrEnNTTZ6VExWASMGDip+JHs2JV5KdeUnS4rFP8ty/6c
	 YEPQ1IDLIuzL355qXv9N7zIY82WEeno4eI4SICshMm0IqpQmcuQAomBOFbpanSrj9FYcy
	 oJG1gFp2P6myPrlDstG3Mm4ZUmHx8YUCeAz0EuBpT88eQFtDjnMhttoYhiCxMGv2x04K/
	 7bwK6N8Z0QH4F+Fltndgwrb5bFCom5G6YagQtqT5uemaUO+N+/XQXkRmW0qOF8xMF3pwN
	 0GE/i1icNAEz+muarOWIJf8uDfrMi5ef4qsNjxnesSsOrlKtbsd+gWYb2yaalcp1qDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
	b=yvrapv39SE0tEp0Zux6ZI85Ef/clDgfU4W437itafu47g7RgjehrbfPfjTh5nKYZ4B5F
	 fa9n/sxGw7h0PjD2MuRdjBcQEUykMj3D1q+0gHSB44xXHC4XF3Yx4q1AfumgsC8lM5JcH
	 rdCi5bTlBaNP5QIyExWx5mPYcY/hV5+FbeHk97PY1bzTNuGiHW0y+qA1CWF2F/ifnclxD
	 sMIwmTnXt4XILqMKPX3TvtcqKhVDHGJEeFBL8aZ6+1hfjvooH/DOl+uVKsG+vwiD+ReKc
	 ihslbOM/4wZZqSneCn/1LQaHAliyA2BNTfkBiupNElCferbPWMLKfPeVDaR8H9zi7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c14pw6Wj;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1249760A261A
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1249760A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c14pw6Wj
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f57so2658530c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268752; x=1797873552; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=c14pw6WjJoLa4RkLj9bw61ZQe01nTx4efd2YeAAf3vSsa1Iz7ifyT8oF/RiMKnToXo
         ZlvGJhJ0UguTWhZ6rV8JURPgcGjikDcykbNi6byjYJ4gRlKP0hnPLgFdvgtb2VPaSvIX
         MbQdxTs6oM75/j+5NoKXtybKBClqmm1J0WdYWm5Jge5ZAwRf04M0QAAAWyvlqyWFJBZK
         U/Xgmd+FA+5lWDH7E5mdhVGrJaenrF7BI/DzrxJUewxf3TwRnMvLrjbl0QP3TvbSY2aE
         q2ni8NgAFYZZkOxNDznKrS7KVRkIJ9jfVFuUuD8aVWEeTcimgQf9oGahJ9nlH/UeZ7XF
         ndeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268752; x=1797873552;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=QpdLErjZ3HmMfW7k5UokGqZnTbXTqkad9B0H1mAeiblHAukovUITlqgqFYx915/znI
         aVQfP+U5dLSvvGcDuM5vk48qTObWGFfShaNvj6jLRss1kSfKHUIy44gRBQcKItCpOC7S
         0J/jAJiZWmnomOEvpE8x+X/h+nf/ZqTe07ZMFmkvDI1Va35YFoiaaBRQh6HKw5JQe912
         8Z+O+yHPI2TfRBxjjd7U4arc76XiCRLNmhhwczgFon1V7y0wbrKD7tcoEVZ7kG8IUvZx
         73RFTam/SegsJi6vYoGr8NB6P27V+Kwg/5h3AfbIqpSz1U8ANtS+7sWOsHClGxeUkE/C
         PTDg==
X-Forwarded-Encrypted: i=1; AL+hErEF63DDsIUpDrWC6Jd9uTwxnbFPchHxlJsdeJcqeFeeByyXnV2ifhBz96qCDD8SbR48A3C6qcsOlBdul7pDJdcf@vger.kernel.org
X-Gm-Message-State: APuU4Z8fCjgCCzgSHeOiU6svgZCPFQDTeASeVSGoJzD7bVYMLgN5CTu7
	yIu5Y48smlH7c9wSNwBskKUG9rhj2foWK3vy8QGPdVf6WyTkYTj/quZnnJLH9IbvY1oDmKJP60a
	BjynEahaChw==
X-Received: from dlbtx1.prod.google.com ([2002:a05:7022:fc01:b0:1b7:7d72:9188])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4184:10b0:1b2:366a:e7d1
 with SMTP id a92af1059eb24-1b62536db64mr5467879c88.32.1797268751939; Mon, 14
 Dec 2026 09:19:11 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:38 -0800
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214171845.152676-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214171845.152676-10-irogers@google.com>
Subject: [PATCH v3 09/16] perf dwarf-regs: Add e_machine__same_arch()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The 32-bit and 64-bit variants of some architectures have different ELF
machines, such as EM_386 and EM_X86_64, while others, such as RISC-V,
MIPS and PA-RISC, use one ELF machine for both. Code wanting to know if
two ELF machines are the same architecture either normalized the ELF
machine itself or compared the strings from perf_env__arch().
perf_env__arch() maps EM_386 and EM_X86_64 to "x86", but distinguishes
"riscv" and "riscv64", "mips" and "mips64", and "parisc" and "parisc64"
by whether the kernel is 64-bit, and computing it requires string lookups.

Add e_machine__64bit(), giving the ELF machine of the 64-bit variant of
an architecture, and e_machine__same_arch() next to EM_HOST. EM_ARM and
EM_AARCH64 remain distinct architectures. Also provide fallback
definitions of EM_NDS32 and EM_RISCV for older <elf.h> headers. Use
e_machine__same_arch() in is_pmu_core_len(), which compares a perf_env's
architecture with the host's.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/include/dwarf-regs.h | 45 ++++++++++++++++++++++++++++
 tools/perf/util/pmu.c                |  5 +++-
 2 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/include/dwarf-regs.h b/tools/perf/util/include/dwarf-regs.h
index 1da915c2683a..40f9d3f16b0e 100644
--- a/tools/perf/util/include/dwarf-regs.h
+++ b/tools/perf/util/include/dwarf-regs.h
@@ -22,6 +22,14 @@
 #define EM_LOONGARCH	258 /* LoongArch */
 #endif
 
+#ifndef EM_NDS32
+#define EM_NDS32	167 /* Andes Technology compact code size embedded RISC */
+#endif
+
+#ifndef EM_RISCV
+#define EM_RISCV	243 /* RISC-V */
+#endif
+
 /* EM_HOST gives the ELF machine for host, EF_HOST gives additional flags. */
 #if defined(__x86_64__)
   #define EM_HOST EM_X86_64
@@ -85,6 +93,43 @@
   #define EF_HOST 0
 #endif
 
+/**
+ * e_machine__64bit() - The ELF machine of the 64-bit variant of an architecture.
+ * @e_machine: An ELF machine, such as EM_386.
+ *
+ * The 32-bit and 64-bit variants of some architectures have different ELF
+ * machines, for example EM_386 and EM_X86_64, whereas others, like RISC-V,
+ * MIPS and PA-RISC, use the same ELF machine for both. EM_ARM and EM_AARCH64
+ * are considered distinct architectures.
+ *
+ * Return: The 64-bit ELF machine, or @e_machine if there isn't one.
+ */
+static inline uint16_t e_machine__64bit(uint16_t e_machine)
+{
+	switch (e_machine) {
+	case EM_386:
+		return EM_X86_64;
+	case EM_PPC:
+		return EM_PPC64;
+	case EM_SPARC:
+	case EM_SPARC32PLUS:
+		return EM_SPARCV9;
+	default:
+		return e_machine;
+	}
+}
+
+/**
+ * e_machine__same_arch() - Are two ELF machines the same architecture,
+ *                          ignoring differences in word size?
+ * @a: An ELF machine.
+ * @b: Another ELF machine.
+ */
+static inline bool e_machine__same_arch(uint16_t a, uint16_t b)
+{
+	return e_machine__64bit(a) == e_machine__64bit(b);
+}
+
 #define DWARF_REG_PC  0xd3af9c /* random number */
 #define DWARF_REG_FB  0xd3affb /* random number */
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 6d7f4b011f1b..52b0f500c651 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -34,6 +34,8 @@
 #include "print-events.h"
 #include "hashmap.h"
 #include "header.h"
+#include "dwarf-regs.h"
+#include "env.h"
 #include "string2.h"
 #include "strbuf.h"
 #include "fncache.h"
@@ -2104,7 +2106,8 @@ bool is_pmu_core_len(struct perf_env *env, const char *name, size_t len)
 	 * isn't portable, for example, big.LITTLE ARM and Apple core PMUs are
 	 * named after their CPU rather than "cpu_core" and "cpu_atom".
 	 */
-	if (env && strcmp(perf_env__arch(env), perf_env__arch(/*env=*/NULL))) {
+	if (env && !e_machine__same_arch(perf_env__e_machine(env, /*e_flags=*/NULL),
+					 perf_env__e_machine(host_env(), /*e_flags=*/NULL))) {
 		pr_debug("Can't identify core PMUs of a %s perf.data file recorded without hybrid topology\n",
 			 perf_env__arch(env));
 		return false;
-- 
2.56.1.987.g2ec0ab4260-goog

