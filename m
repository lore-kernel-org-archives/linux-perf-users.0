Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292100;
	b=ROTEdAc8+/S0h0qWd21g+CT8y6fBesxloyih1paIEPl04QCtalAMebtQjf4blKPtu8I2
	 cnl4E0D0/eIzWonNCulkbcWLRhXIlnmXpLxeAV3zQ8RCaRVSO1vDHViepWjERdJCh3irh
	 KNIZ2c1MhqA7nbU1tUrbaeKNhhXRSGh8GJJZdXQ1K5KMrMgd1YpoxVIA6aJKnUY3xGOfc
	 CANMZQ48qK8UZvIow9wHUzwO8Kztwu1q1znjpkA+YOuMAqR/vcr5RsZcqYSjesXPugCkF
	 keLo9Gxp11IzrGkHBuRIVAr8qf3Jey/CW/p3BX8DLo43wpcOxsQhptxRrQwXEhVp/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=n39VoO5wSvpj4xryWsnNRZkHpdjMpLZoHQXUT0wj+yo=;
	b=vWvkz+yxa6UddH29iLCdA6gBIeVdKVHohkvy2FqpoYlsAv28da9lqTPq6dYDjLzQtQVB
	 7zoXKOuvxYd48Jjlf6NTisNKaeQW76jgOVDJDpdZixnPPORi5Ck6ymhG7+5mFCOYWzC3Z
	 WgfoNyPvlK50pkSwam2o5P0XP1xpeVwAse0bdrkPnvsDEsSVAxx9GAxpqda5WvndEDjc9
	 9vSYAvQhNgE5MhfraIBn5B8J/Xx2cM5GnxRfd9SlSg4DGDLOwZcBiiJM49l+d/Te9cwcI
	 QXTV+iZKobpsbS1I38n+3Bq3VD3FbtK/CPs/3mU/KSVf3Ed3HJ7fkspVwjD5I6HHMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnoEQixK;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C873606A324
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C873606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnoEQixK
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-46509ab0149so72461fac.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292098; x=1797896898; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n39VoO5wSvpj4xryWsnNRZkHpdjMpLZoHQXUT0wj+yo=;
        b=BnoEQixKcZJqL2qTF/CoeBK4XbRUkOUViEYw5T9xkSbl5sNG//7VvO+KSNxPWc4Mly
         q8Kwm5qm/2Sy0SoDrB2RWdw2tRIMOMQTw5O/NbON/0nMeHh2Ovu1xYyKhxbz2Nzh4dXt
         /uMNeqEwgtWwmxerQkyPcMNmZHl35BI1iUNdLYC/cM9OqNMJ2bdp81U9bGtlegvOapry
         c+zqhVZQzzG7jSbfZN/OiZVSMxVeMAe3AoFXPmdC4ayM9xIthYil7TGGYJpsW1NEvBDA
         Nu8ym5iHo7cn/V0YL2f385jRy/SEkQk6WzDvejsxxfwSNksfROiXZybDxosU0MtI9I/M
         xNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292098; x=1797896898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n39VoO5wSvpj4xryWsnNRZkHpdjMpLZoHQXUT0wj+yo=;
        b=2XxR5rCHtj8VS+Z1hAI1TwjpSEQtDNAfKEfhokx2H1VWoC88zLV1LvX0oBXPkxo7ei
         xvlCSIay9M/HLZS21SNBqBl0fATU994um5Vbx9Ho/6+GM0Rk5pfTKtASY9KO91ivPTs0
         6NqFIzbqlt5VuGyp5wnsyv1ua7DDVDP2Du1PE2mDFrQIr22n/MENCNggYGuA1HvbeLhb
         REk6oe9qUTcm0kqdIo9+nsTTNMWHlid4d9jb5u2cMATaxhKyGjosgIuC7niMbbpRpKyG
         c9bEMzf47PPnqIv9wN+NjMb7QXR0KGSodm1HUh2b+KmAMbmt030VT67/Oy1xKPEBiZxi
         2o6A==
X-Forwarded-Encrypted: i=1; AL+hErHusvdbXvuzKnFBouRmhZ3ghAwRCQ9qHcoH9tHQyVmfmFRdZxc0oZs7QLJ2baOqhX/Ag5cEGNWSAcv9gH9+ta5i@vger.kernel.org
X-Gm-Message-State: AB4q+uHchWfRadRxvTjcx/xgC/zb7vLM8giztsssDquD5CHEkznJsdxi
	W4C4lCunVboeYH5efaTHenphec/HJsn76OFR4aLnWWjusArKmLknjLcYCZ3swDSuUxWMiJKIGYb
	xt9COFsroow==
X-Received: from oatm11-n2.prod.google.com ([2002:a05:687c:448b:20b0:4af:f41f:f84e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b07:b0:4a7:455a:b186
 with SMTP id 586e51a60fabf-4fef2d75edcmr7106205fac.26.1797292098059; Mon, 14
 Dec 2026 15:48:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:40 -0800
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
Message-ID: <20261214234747.2858617-10-irogers@google.com>
Subject: [PATCH v4 09/16] perf dwarf-regs: Add e_machine__same_arch()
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
an architecture, and e_machine__same_arch() next to EM_HOST (explicitly
including <stdbool.h> and <stdint.h>). EM_ARM and EM_AARCH64 remain
distinct architectures. Also provide fallback definitions of EM_NDS32
and EM_RISCV for older <elf.h> headers, map __nds32__ and 31-bit
__s390__ in EM_HOST (and add "nds32" to prefix_to_e_machine[] in env.c)
so every architecture with pmu-events tables has a consistent non-EM_NONE
mapping. Use e_machine__same_arch() in is_pmu_core_len(), which compares
a perf_env's architecture with the host's.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/env.c                |  1 +
 tools/perf/util/include/dwarf-regs.h | 54 +++++++++++++++++++++++++++-
 tools/perf/util/pmu.c                |  5 ++-
 3 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index a832de70c48e..910282dcb57a 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -837,6 +837,7 @@ static const struct arch_to_e_machine prefix_to_e_machine[] = {
 	{"microblaze", EM_MICROBLAZE},
 	{"mips", EM_MIPS},
 	{"msp430", EM_MSP430},
+	{"nds32", EM_NDS32},
 	{"parisc", EM_PARISC},
 	{"powerpc", EM_PPC}, /* Check also for EM_PPC64. */
 	{"ppc", EM_PPC}, /* Check also for EM_PPC64. */
diff --git a/tools/perf/util/include/dwarf-regs.h b/tools/perf/util/include/dwarf-regs.h
index 1da915c2683a..6a0f171c0945 100644
--- a/tools/perf/util/include/dwarf-regs.h
+++ b/tools/perf/util/include/dwarf-regs.h
@@ -3,6 +3,8 @@
 #define _PERF_DWARF_REGS_H_
 #include "annotate.h"
 #include <elf.h>
+#include <stdbool.h>
+#include <stdint.h>
 
 #ifndef EM_AARCH64
 #define EM_AARCH64	183  /* ARM 64 bit */
@@ -22,6 +24,14 @@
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
@@ -62,13 +72,15 @@
   #define EM_HOST EM_MICROBLAZE
 #elif defined(__MSP430__)
   #define EM_HOST EM_MSP430
+#elif defined(__nds32__)
+  #define EM_HOST EM_NDS32
 #elif defined(__powerpc64__)
   #define EM_HOST EM_PPC64
 #elif defined(__powerpc__)
   #define EM_HOST EM_PPC
 #elif defined(__riscv)
   #define EM_HOST EM_RISCV
-#elif defined(__s390x__)
+#elif defined(__s390x__) || defined(__s390__)
   #define EM_HOST EM_S390
 #elif defined(__sh__)
   #define EM_HOST EM_SH
@@ -85,6 +97,46 @@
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
+ *
+ * Return: True if @a and @b are the same known architecture. EM_NONE does not
+ * match any architecture, including itself.
+ */
+static inline bool e_machine__same_arch(uint16_t a, uint16_t b)
+{
+	return a != EM_NONE && e_machine__64bit(a) == e_machine__64bit(b);
+}
+
 #define DWARF_REG_PC  0xd3af9c /* random number */
 #define DWARF_REG_FB  0xd3affb /* random number */
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index c3ee58871776..76169c7ba327 100644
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
@@ -2109,7 +2111,8 @@ bool is_pmu_core_len(struct perf_env *env, const char *name, size_t len)
 	 * CPU rather than "cpu_core" and "cpu_atom".
 	 */
 	if (env && env != host_env() && pmus == perf_env__pmus(host_env()) &&
-	    strcmp(perf_env__arch(env), perf_env__arch(/*env=*/NULL))) {
+	    !e_machine__same_arch(perf_env__e_machine(env, /*e_flags=*/NULL),
+				  perf_env__e_machine(host_env(), /*e_flags=*/NULL))) {
 		pr_debug("Can't identify core PMUs of a %s perf.data file recorded without hybrid topology\n",
 			 perf_env__arch(env));
 		return false;
-- 
2.56.1.987.g2ec0ab4260-goog

