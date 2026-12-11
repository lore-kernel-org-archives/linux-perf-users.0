Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966036;
	b=4k3uorv0CEsSYowEq6b3nAzX3PAGA0O7GldkNYY/UCuQEh12xE6zR4xRaZUKBmhM2GVI
	 dMzqz0soaph4rKVYdwzXr4neKSgKfgPTs4p/LGNYGU+qCGJ1iEOAWsKVHjW8ESEMlGFc2
	 DzRVRR0KUOxLHgeK4lmERIFSAfy9vkngaESbKFtOax0ZrYTgQsm5Ri9y6QYIO096buENX
	 Cw6P7q+VRUzrqv+G/hO5psY2zJDD7tq/8wmps/SNksU0l/mtquuLDLNP+hN0wJsK0ljOG
	 Sg0JahiHv0/QgbsFad0VG0MfRIkzkvLtwZQP+3+aIGmvjXliOxt3y09xjWkrK+xKnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966036;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZiScY1v4RcJFerxD72+GypJ26g/G1XGbZI8rdyBWCWY=;
	b=ftdwNCc5NLjNkiy76iqq16Y+9ig8OkLz/5bxjTvHf9Ot1Kdv531WO+iBMgW00fvqWDM2
	 W49aAGFqkuTQpYGq+0Tf2o/2IbpfMCxTI9qBvBG30yczpW/oA5PlJ2l1qSpIgjhOfH1hX
	 F5GTK7OHkzP3YnqxUd/9p1InsnFsNGytlblO9XJH2fcgUKADBC7h7MF2wGW6Zevf0y+SV
	 e2DysJ2tpM5xbiWfPJbDBoxDz5c9kscwMTH40uyWfs+MBG3QjWx/QFvRLuO1Aso9Y3KGI
	 9A8YKEMCT+/FAUAAuQbk1WBueDN/6V3wEuiS+T19u596RfwlE2iNzFh1SpZJxc8nuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeVk+37J;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90329606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 05:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90329606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeVk+37J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796966036; x=1828502036;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZiScY1v4RcJFerxD72+GypJ26g/G1XGbZI8rdyBWCWY=;
  b=XeVk+37JuAtSceLcBOYdBRgNObxjexXBswMoXOdDgW98HbeYzY4mJgdN
   n8QnAMeEXS0HJ5escfK7QSXP87Om/sh22A8fN9tuWlB8bZmIf+PLAzd9a
   teq6S2mQ0pxwhK8ZTcN9IYgri0z+hi9nzkGGK12qlpZml23bjP7CaQWAX
   WLM5hl7vxsfLe8h0TY32SUPOzRR2kQvFABzcm/k33HYsW5+S1tTVNILok
   N5I16HwEtr/D4YE4zJvxPA1gDjDC1tPLyC3fv7YK27bbMnbHpg72Q8lqK
   HzjgHZffUHnaCxcP/w84yG4bBZsbklRHXTOWGzW4nbEDZFKba3w3jnsjw
   w==;
X-CSE-ConnectionGUID: vsuFDgdeRbi6Yn4t0kdY5Q==
X-CSE-MsgGUID: zKrxO/I4QCSPTEttvPCyvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6055636"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6055636"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:13:55 -0800
X-CSE-ConnectionGUID: R3Xx/2lMQx+EwJtB2cv5fw==
X-CSE-MsgGUID: CBaGqiLgSs+VSbMxUV6McA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15655248"
Received: from tassilo.jf.intel.com ([10.54.38.190])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:13:55 -0800
From: Andi Kleen <ak@linux.intel.com>
To: acme@kernel.org
Cc: namhyung@kernel.org,
	linux-perf-users@vger.kernel.org,
	Andi Kleen <ak@kernel.org>
Subject: [PATCH v1 1/2] perf script: Move grab_bb() and perf_insn__fprintf_asm() to util/print_insn.c
Date: Thu, 10 Dec 2026 21:13:49 -0800
Message-ID: <20261211051350.2708575-1-ak@linux.intel.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andi Kleen <ak@kernel.org>

Move MAXBB and grab_bb() out of builtin-script.c into util/print_insn.{h,c},
and extract the common disassembly/dump_insn fallback from any_dump_insn()
into perf_insn__fprintf_asm().

Also guard against end < start in grab_bb() so callers do not wrap the
unsigned length subtraction.

This allows perf diff --stream --asm to share the basic-block fetch and
disassembly code with perf script -F +brstackinsn.

Signed-off-by: Andi Kleen <ak@kernel.org>
---
 tools/perf/builtin-script.c  | 77 +--------------------------------
 tools/perf/util/print_insn.c | 82 ++++++++++++++++++++++++++++++++++++
 tools/perf/util/print_insn.h |  7 +++
 3 files changed, 91 insertions(+), 75 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..4bda08945354 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1175,72 +1175,6 @@ static int perf_sample__fprintf_brstackoff(struct perf_sample *sample,
 
 	return printed;
 }
-#define MAXBB 16384UL
-
-static int grab_bb(u8 *buffer, u64 start, u64 end,
-		    struct machine *machine, struct thread *thread,
-		    bool *is64bit, u8 *cpumode, bool last)
-{
-	long offset, len;
-	struct addr_location al;
-	bool kernel;
-	struct dso *dso;
-	int ret = 0;
-
-	if (!start || !end)
-		return 0;
-
-	kernel = machine__kernel_ip(machine, start);
-	if (kernel)
-		*cpumode = PERF_RECORD_MISC_KERNEL;
-	else
-		*cpumode = PERF_RECORD_MISC_USER;
-
-	/*
-	 * Block overlaps between kernel and user.
-	 * This can happen due to ring filtering
-	 * On Intel CPUs the entry into the kernel is filtered,
-	 * but the exit is not. Let the caller patch it up.
-	 */
-	if (kernel != machine__kernel_ip(machine, end)) {
-		pr_debug("\tblock %" PRIx64 "-%" PRIx64 " transfers between kernel and user\n", start, end);
-		return -ENXIO;
-	}
-
-	if (end - start > MAXBB - MAXINSN) {
-		if (last)
-			pr_debug("\tbrstack does not reach to final jump (%" PRIx64 "-%" PRIx64 ")\n", start, end);
-		else
-			pr_debug("\tblock %" PRIx64 "-%" PRIx64 " (%" PRIu64 ") too long to dump\n", start, end, end - start);
-		return 0;
-	}
-
-	addr_location__init(&al);
-	if (!thread__find_map(thread, *cpumode, start, &al) || (dso = map__dso(al.map)) == NULL) {
-		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
-		goto out;
-	}
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
-		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
-		goto out;
-	}
-
-	/* Load maps to ensure dso->is_64_bit has been updated */
-	map__load(al.map);
-
-	offset = map__map_ip(al.map, start);
-	len = dso__data_read_offset(dso, machine, offset, (u8 *)buffer,
-				    end - start + MAXINSN);
-
-	*is64bit = dso__is_64_bit(dso);
-	if (len <= 0)
-		pr_debug("\tcannot fetch code for block at %" PRIx64 "-%" PRIx64 "\n",
-			start, end);
-	ret = len;
-out:
-	addr_location__exit(&al);
-	return ret;
-}
 
 static int map__fprintf_srccode(struct map *map, u64 addr, FILE *fp, struct srccode_state *state)
 {
@@ -1308,15 +1242,8 @@ static int any_dump_insn(struct evsel *evsel __maybe_unused,
 			 u8 *inbuf, int inlen, int *lenp,
 			 FILE *fp)
 {
-	if (PRINT_FIELD(BRSTACKDISASM)) {
-		int printed = fprintf_insn_asm(x->machine, x->thread, x->cpumode, x->is64bit,
-					       (uint8_t *)inbuf, inlen, ip, lenp,
-					       PRINT_INSN_IMM_HEX, fp);
-
-		if (printed > 0)
-			return printed;
-	}
-	return fprintf(fp, "%s", dump_insn(x, ip, inbuf, inlen, lenp));
+	return perf_insn__fprintf_asm(x, ip, inbuf, inlen, lenp,
+				      PRINT_FIELD(BRSTACKDISASM), fp);
 }
 
 static int add_padding(FILE *fp, int printed, int padding)
diff --git a/tools/perf/util/print_insn.c b/tools/perf/util/print_insn.c
index 4068436f26ea..fd492dcb689f 100644
--- a/tools/perf/util/print_insn.c
+++ b/tools/perf/util/print_insn.c
@@ -6,12 +6,14 @@
  */
 #include "print_insn.h"
 
+#include <errno.h>
 #include <inttypes.h>
 #include <stdbool.h>
 #include <string.h>
 
 #include <dwarf-regs.h>
 
+#include "addr_location.h"
 #include "capstone.h"
 #include "debug.h"
 #include "dso.h"
@@ -70,3 +72,83 @@ size_t sample__fprintf_insn_asm(struct perf_sample *sample, struct thread *threa
 
 	return printed;
 }
+
+int grab_bb(u8 *buffer, u64 start, u64 end,
+	    struct machine *machine, struct thread *thread,
+	    bool *is64bit, u8 *cpumode, bool last)
+{
+	long offset, len;
+	struct addr_location al;
+	bool kernel;
+	struct dso *dso;
+	int ret = 0;
+
+	if (!start || !end)
+		return 0;
+
+	kernel = machine__kernel_ip(machine, start);
+	if (kernel)
+		*cpumode = PERF_RECORD_MISC_KERNEL;
+	else
+		*cpumode = PERF_RECORD_MISC_USER;
+
+	/*
+	 * Block overlaps between kernel and user.
+	 * This can happen due to ring filtering
+	 * On Intel CPUs the entry into the kernel is filtered,
+	 * but the exit is not. Let the caller patch it up.
+	 */
+	if (kernel != machine__kernel_ip(machine, end)) {
+		pr_debug("\tblock %" PRIx64 "-%" PRIx64 " transfers between kernel and user\n", start, end);
+		return -ENXIO;
+	}
+
+	if (end < start || end - start > MAXBB - MAXINSN) {
+		if (last)
+			pr_debug("\tbrstack does not reach to final jump (%" PRIx64 "-%" PRIx64 ")\n", start, end);
+		else
+			pr_debug("\tblock %" PRIx64 "-%" PRIx64 " (%" PRIu64 ") too long to dump\n", start, end, end - start);
+		return 0;
+	}
+
+	addr_location__init(&al);
+	if (!thread__find_map(thread, *cpumode, start, &al) || (dso = map__dso(al.map)) == NULL) {
+		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
+		goto out;
+	}
+	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
+		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
+		goto out;
+	}
+
+	/* Load maps to ensure dso->is_64_bit has been updated */
+	map__load(al.map);
+
+	offset = map__map_ip(al.map, start);
+	len = dso__data_read_offset(dso, machine, offset, (u8 *)buffer,
+				    end - start + MAXINSN);
+
+	*is64bit = dso__is_64_bit(dso);
+	if (len <= 0)
+		pr_debug("\tcannot fetch code for block at %" PRIx64 "-%" PRIx64 "\n",
+			start, end);
+	ret = len;
+out:
+	addr_location__exit(&al);
+	return ret;
+}
+
+int perf_insn__fprintf_asm(struct perf_insn *x, uint64_t ip,
+			   u8 *inbuf, int inlen, int *lenp,
+			   bool disasm, FILE *fp)
+{
+	if (disasm) {
+		int printed = fprintf_insn_asm(x->machine, x->thread, x->cpumode, x->is64bit,
+					       (uint8_t *)inbuf, inlen, ip, lenp,
+					       PRINT_INSN_IMM_HEX, fp);
+
+		if (printed > 0)
+			return printed;
+	}
+	return fprintf(fp, "%s", dump_insn(x, ip, inbuf, inlen, lenp));
+}
diff --git a/tools/perf/util/print_insn.h b/tools/perf/util/print_insn.h
index 3de9438af9cd..cde3ca65456b 100644
--- a/tools/perf/util/print_insn.h
+++ b/tools/perf/util/print_insn.h
@@ -15,6 +15,7 @@ struct perf_sample;
 struct thread;
 
 #define PRINT_INSN_IMM_HEX		(1<<0)
+#define MAXBB				16384UL
 
 size_t sample__fprintf_insn_asm(struct perf_sample *sample, struct thread *thread,
 				struct machine *machine, FILE *fp, struct addr_location *al);
@@ -22,5 +23,11 @@ size_t sample__fprintf_insn_raw(struct perf_sample *sample, FILE *fp);
 ssize_t fprintf_insn_asm(struct machine *machine, struct thread *thread, u8 cpumode,
 			 bool is64bit, const uint8_t *code, size_t code_size,
 			 uint64_t ip, int *lenp, int print_opts, FILE *fp);
+int grab_bb(u8 *buffer, u64 start, u64 end,
+	    struct machine *machine, struct thread *thread,
+	    bool *is64bit, u8 *cpumode, bool last);
+int perf_insn__fprintf_asm(struct perf_insn *x, uint64_t ip,
+			   u8 *inbuf, int inlen, int *lenp,
+			   bool disasm, FILE *fp);
 
 #endif /* PERF_PRINT_INSN_H */
-- 
2.56.0

