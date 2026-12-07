Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618059;
	b=GLOJQn/EOog7DYO6g2XiQazKuQOXbWtTtzMpeee0pp29XkJzpFbJwJGqXixkis1lSzWQ
	 WA6dWN0BwA7h0h30d+H4YvWiSepxWIfwPHgJ6w8akEZEDMbeRtdTDQLPK4SmVIieDiz07
	 7w2tp7N8J9hCLlKtzaDK+jltaCZPNAgzG5of7EzRYCW/L/A9jEk2y2vfoT42JJNgaRT02
	 e8oUW0SIDGJN6Mi618fq2YLyJSW0RrMZKHy57ykNsG1lYaOiT9gaYn/0f3K2RjzfgoAYX
	 EV8kdFCc3hBogO8Ki2NNVgKj4aOV5ioi56UTmr6lyL79AS96RdJYMEwY+gyR/XsFAdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
	b=QC/5YtDSAMaYeMHgnc7Hum2bt+r/HSLL/p/n7HPdV36hVV2WnCJAgNBPMw3DklexY5a6
	 2yedH4sNIWcTv1kiHWAGY6+4Gj5RATf4DCG3wYHwD+Zrws+V6xuZX5LYw/K9xfTwdcrAl
	 PZwxoqDdNK7WXTqa+iRZ6Ztj9Ox1mkvbuFrDac1/LBS7DHsJkojK6p/1sLDISKYJ1mpn6
	 Pki891uduTY+fNeisUdjgEuYtshvZyKssYXEbcewABIMjbaObDQDDi2+Ihpxmg0ThGBYi
	 p7ulIlmqIT5KpYRfLVIkYkb3v1Ggge+dvwBO2hwcGTTOkXEK4lWRU2hMmOrSzZon/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ekVkRRvl;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC451606A322
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC451606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ekVkRRvl
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so8886054c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618058; x=1797222858; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
        b=ekVkRRvlnm7dPa3WPwePyJElDFhVZ39lLarA8S2OTarfTSBxgTCyqPqR4rSvDwUL98
         49kb9f+YvFm7VMKu2yMDkguxXgR7+UvCiUlxtzV6sb9f46r4QuLiFge+LBkBnGenMRMd
         bmFARn+AORPEThgOBQkukjgt51ysAeCXPG2jA3bwOIvrrZNocwR/j1RZ2BcVEIbfGKSp
         ss44pfpPfc78p+E3+6wjZW6RhF2bAJqPO9MhcaW9n4EodITgEzIKSBUMqiPkCoj9M9Tn
         VHQqyL75ucd9A5sw2C+dFN3OeK1U8BM4HAtyZ8a1+OijJ47tmIwB2uQ1bv0m6nAlex4f
         iUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618058; x=1797222858;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
        b=rk9CviHQSAzJejmg9CnUjDXFWNyILE6rflGbUUz3LIGMYJCN811p3XWHiy6ik4Rph2
         7lYItWjVobSZbMdMrB/zFLqi0+8J1RIeLaRnVThZsp+zLBS1eZZ8sGphBMcCNFrMA885
         ChUFlAxPKKh6Ufaf9yR7B8BM7OxGGnEc57VI68xxXSeCfZ6f4Fjr44I66dwdG/H2Kk4C
         1DDGWkvg7c+lp51lzjOcKMLWSsqVtoIhIIzTZI+Rkoj2c2ga1JGf+jG2uBnKYHetWZ1g
         PTaK45pCDToWkqE2hsuGLt6TWWFW/K/MTXwkGK/b/+uSRCYcFmzj8vAG+rCgDLvn7joI
         tVEg==
X-Gm-Message-State: APuU4Z/jZvuG7zmrKW++ItzmoEEAaV0U43i+KvVy7vofda4mbfUe2zAR
	8Ub5EvIYcdtjlOwahLK0AgTnrnacp2KlU1DNDz+JnqZPEP5t4recW+v2pNGYj1OqKe4oIcDgEOd
	vblPjdqGiYQ==
X-Received: from dli25-n1.prod.google.com ([2002:a05:7022:299:10b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8
 with SMTP id a92af1059eb24-1b5d70f8d2cmr9000010c88.27.1796618057430; Sun, 06
 Dec 2026 20:34:17 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:00 -0800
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
Message-ID: <20261207043316.1158103-18-irogers@google.com>
Subject: [PATCH v4 17/32] perf dwarf-regs: Add e_machine__same_arch()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The 32-bit and 64-bit variants of some architectures have different ELF
machines, such as EM_386 and EM_X86_64, while others, such as RISC-V,
MIPS and PA-RISC, use one ELF machine for both. Code wanting to know if
two ELF machines are the same architecture either normalized the ELF
machine itself, as in pmu_events_map__e_machine_matches(), or compared
the strings from perf_env__arch(). perf_env__arch() maps EM_386 and
EM_X86_64 to "x86", but distinguishes "riscv" and "riscv64", "mips" and
"mips64", and "parisc" and "parisc64" by whether the kernel is 64-bit,
and computing it requires string lookups.

Add e_machine__64bit(), giving the ELF machine of the 64-bit variant of
an architecture, and e_machine__same_arch() next to EM_HOST. EM_ARM and
EM_AARCH64 remain distinct architectures. Use them when matching
pmu-events tables and in is_pmu_core_len(), which compares a perf_env's
architecture with the host's.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c |  6 +---
 tools/perf/pmu-events/jevents.py         |  6 +---
 tools/perf/util/include/dwarf-regs.h     | 37 ++++++++++++++++++++++++
 tools/perf/util/pmu.c                    |  5 +++-
 4 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 4ffee7cbb7dc..55c235988f30 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5811,11 +5811,7 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
 					      uint16_t e_machine)
 {
-	if (e_machine == EM_386)
-		e_machine = EM_X86_64;
-	else if (e_machine == EM_PPC)
-		e_machine = EM_PPC64;
-	return map->e_machine == e_machine;
+	return e_machine__same_arch(map->e_machine, e_machine);
 }
 
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 2d8ba19331c3..ae83cdd62372 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -1922,11 +1922,7 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
 \t\t\t\t\t      uint16_t e_machine)
 {
-\tif (e_machine == EM_386)
-\t\te_machine = EM_X86_64;
-\telse if (e_machine == EM_PPC)
-\t\te_machine = EM_PPC64;
-\treturn map->e_machine == e_machine;
+\treturn e_machine__same_arch(map->e_machine, e_machine);
 }
 
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
diff --git a/tools/perf/util/include/dwarf-regs.h b/tools/perf/util/include/dwarf-regs.h
index 1da915c2683a..07f285a94e03 100644
--- a/tools/perf/util/include/dwarf-regs.h
+++ b/tools/perf/util/include/dwarf-regs.h
@@ -85,6 +85,43 @@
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
2.56.1.915.g69d5ec7298-goog

