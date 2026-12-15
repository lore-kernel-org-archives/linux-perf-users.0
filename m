Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378551;
	b=EXgDt4WpCP6AReS/WzK0mXHbBtDtSJNpY2kHjQ+B5AHm10p2xYzfOkZVRRgFpsB6l8x6
	 nlJ/iP8ebUTi6HmsuXRx+Qxaczey0EeaZqoRFyTKEu/Sv6mctD4v5jeLBITEYUr0LfX5c
	 dQtOGnjdNGC9L/X8IpmtZha0gjWVdTd1x1LpCCV0L2DwPVhwUpNSkjtqfJlz6KBxSqu7J
	 oYiuiOxckmRMN5k3r28vVxydjb9Tpduy15j2rh5MHBzkD74Q7ECyLexnFenowKr3ySCq8
	 9WnlqctFDHhBG2vlXoXr1ZcWE9MObcCV4i3NHQS0ltpGSom5pw617gZL53O6boaK2oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DyFu25NzIKA/g+zpInYCKoWFjEbKCX7a8Kj5+uN3d04=;
	b=UrK2R9V7BiUcFdpzIlbYzq5r5feMkKd0KtYE8O3ABh7F4QCRSUy29CZf+KE11Gz/nfZo
	 YwQl6mM/FSZjYQwXsYPlEEid4fPWTKsOXtAQn/A8ZwXt0vKsij0jUFzE9y65H6VfiFdf2
	 IPgptPsmZowqOcmpijup09ESuacpO0xhd3r5AnEixpy1I6Qcr7LcITBxosVbOd61aSyPl
	 XGJnWGZszjl55JzBq+hDeRKYa9MXpvqjYAD5HAN/0Fp0BtNxJ2xWwvFtepG9fNfYfZemn
	 sSXjSIRivoyZ7iKT/lCTzCPy2R9JQtm+nkiV5ciTEyH0iYq/EQhvd0OrKUsGJ6n6LMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oy2HWhqI;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6E8606A32E
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6E8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oy2HWhqI
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-466d41a1d9aso1305692fac.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378549; x=1797983349; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DyFu25NzIKA/g+zpInYCKoWFjEbKCX7a8Kj5+uN3d04=;
        b=oy2HWhqI859kKa5vU8mFi/wZ+k5ne+GWiS0d1t4UOwxkG0gMmjLInDeVumgFkNtBfC
         IDmVlm8AAakcINjggC/A1BJJMKjRiKYo91quMZCBr/lfhSOXk2VaNsfMbBW/PYfDs7le
         vhH4eax5HQAoogiupNUqXWr12vGF0fTN+UUieIKJ4rIRBx4Tn4KemJZZvVwLfGjCfA2b
         JNeh3I3g/T/ZOMOw51BZuKL2H4VxPsQV0fEPoMMgyDkLLRymNty76QSj6PjQLHgJRtWw
         WXF/B/iLoBByK3oA/6JUah1BnAeR+YL/YmRCN9rvMGdzjqmW4fZbSHYrItWgx1fcRZqn
         X5JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378549; x=1797983349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DyFu25NzIKA/g+zpInYCKoWFjEbKCX7a8Kj5+uN3d04=;
        b=wTJa25WrXqNZNKfnAQCbkZC7pqfRwNle/QPWt+NeRWUctn1DfDZ0RvlhBnYAN90/Zg
         23sw2EiyNhA1yHUPy1/5kWOyP+H3QbeMmJDkbn6Su5btivtE6bDTfIjq1GAYFWnSMTDB
         sh780ITfQYfwdOboSoQTMNLtHRsjgVhTdgsCDO2SqDGhTcNeRInjioSOaL9VAT53pbbV
         ADXCjqZ9evcn0TfmDDiqtf8HUU11y1nbaPBdH12maTAH9ZdxH9nY+73f2n25ym7HgfOk
         zDWz3e6J61FWFETkrbb9weqgg24/lA3mANJLgGHmedWkybrOpdJVDP3f6indkQeWbtzh
         mXvA==
X-Forwarded-Encrypted: i=1; AL+hErEUep8/4G7MGOKM1w2Y2rTOcxC94dpq7vUE49r8oTe4Gu47RbyhEvwp74ISiNWu7qoDvKG7nEK9hhqpTYGEkAug@vger.kernel.org
X-Gm-Message-State: AB4q+uF/TVuoNOFXLzwga6bIMMB0mukeqHzTOX2RjCqIWrWiyBHtkEXo
	32Jt18sgev80Hxtf+KYUcfWM+kGGyzPifkQ8xyTcwybRT2d8AuU3NK7RUAjkylcTrFKN62Aih8F
	W5ma66QiqeQ==
X-Received: from oadxh5-n2.prod.google.com ([2002:a05:6871:ed05:20b0:494:50e2:71dd])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:d109:b0:4a7:6dc:af65
 with SMTP id 586e51a60fabf-508c217d654mr1405395fac.10.1797378549303; Tue, 15
 Dec 2026 15:49:09 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:26 -0800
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
Message-ID: <20261215234834.2625121-10-irogers@google.com>
Subject: [PATCH v5 09/16] perf dwarf-regs: Add e_machine__same_arch()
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
index 00803cfa371f..80119bfb2dca 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -851,6 +851,7 @@ static const struct arch_to_e_machine prefix_to_e_machine[] = {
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
index 6489771280fa..c59b7ab65329 100644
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
@@ -2107,7 +2109,8 @@ bool is_pmu_core_len(struct perf_env *env, const char *name, size_t len)
 	 * CPU rather than "cpu_core" and "cpu_atom".
 	 */
 	if (env && env != host_env() && pmus == host_pmus() &&
-	    strcmp(perf_env__arch(env), perf_env__arch(/*env=*/NULL))) {
+	    !e_machine__same_arch(perf_env__e_machine(env, /*e_flags=*/NULL),
+				  perf_env__e_machine(host_env(), /*e_flags=*/NULL))) {
 		pr_debug("Can't identify core PMUs of a %s perf.data file recorded without hybrid topology\n",
 			 perf_env__arch(env));
 		return false;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

