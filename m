Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919959;
	b=vXSt39QrzkL08egaXH66qt3zSD4Zn5fC9zCK3rXR4m0WGN4hd5mkQGHrUs6/8bcIc7Si
	 JKLtZnctH6fNtuj1gdEQM9kIQHVb75hYICuxuY8J7+Mt3LYNrp+LQ+P+cTZ/dUBnfxxP0
	 obLhLmy8O7SIE/KALWve8tEoO3VAQXF+v9HRrsIZwSSqPLyuEa73e9jRf+P99dejsPrhZ
	 xwgpet/CE/HVAGwZ9HtB1lv8N7l+mnTtjxgAeWJVuQSYnySe/683x90pQ9ZqDQHSHAz8k
	 jR2YWx+icNLSlQFNjhD2iEJCE+0m092ok6Znncopqvn0i22GC46R9JIbEyAXyINz1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNQDu45hRxK42vQ4yOX5cPIZBkSnKSKiQldYYSn1aqI=;
	b=JPCNK2amcLR3DySwedkLb6XN5He8HURdnVVsIfdxmIEytFD91zw9uEJE+xs94vPpYNQR
	 UNelWj+qZ4F7f2BCWnZ6afTS1XTA2Yv4cdkbv5ftZZlCm4s7k1ey+hbyuEOQ5PAO5hjK+
	 yA5J1Adz3CdhkHbdFwBbFM1CNqaM7DzFtyLP9RmhfkJUH7iHkC9w92cK0sAQ+4z3VD6R2
	 9zyX6A8R7ILb6Fjs+gUzUru00gBJYmSCXa65xWnVtp3iIt1jy6aL05slmCyDLl+In/glg
	 GBYwgdZ/iMUIWuAsYDcrXcR3XCEZ63qf50PEqLc0EaUmQcQVxOvbIwPh8aDaNwuzw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GpyCxJIo;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98233606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98233606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GpyCxJIo
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso870685f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919957; x=1797524757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNQDu45hRxK42vQ4yOX5cPIZBkSnKSKiQldYYSn1aqI=;
        b=GpyCxJIosaPTvUwMhNmyPvWb1XGZ/vOhKtQTzwbwN0wDbD7SAQBVWbb9x25FnIqh9s
         HNVimTXWRelHtdyr7oF0kDgedBanvgG6M30cpYxg8WiMTzph9DKree7ibpoq9wXHfywb
         RmtlTMWjcFt0smkSVMegfYbFm40jnCC33SOHp/WQ4JrNEJwGOsFPWNNT8DtKtlBMHa/B
         JIw/4um39JsbZOnsc6T4NJ8k3sQAP55X8l3Itwg7lMBe5l62FjlYhLrQQWFuYkyHwRf6
         l2dn3Ri/LdQxyt+iPu+6tgc15lVNjrDoTyVVaAOOPLnF0OatytHpAgXUelnUS5L/6DK/
         9wOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919957; x=1797524757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNQDu45hRxK42vQ4yOX5cPIZBkSnKSKiQldYYSn1aqI=;
        b=bMclyeNhnt+WsswI/S5fzkxT50CHK7U07NYQR3hguQ+Vsaap7ySWVLhVNmYi+Tr2zb
         ln2bRXuCxUotqcgyJjkPdOCy+ve3I4Gevizyvxi0rgE86dQ5X9oyePak9Ou9zbsFe6iK
         DHaH/dMWzFG2/brF7IEcsNzgZK6vPwXV9kA3wKL9i+pySB2iD0WIPH1SyqqeJvurKtcf
         DnYxMMjs1wbHxUNqdUcHAvae58U8NtpLYtAa/SRk6TUGZOHWlD1U9QGi+JlOuXwkioAn
         WxJl06M0HOGo8T4pdtMzvGvrBl6fHfW5SVxu2AfuIthXO2xAi6GsyNPqNCX7V77kDAyN
         HYrQ==
X-Gm-Message-State: AB4q+uHmLYViDj+rJVbGzkQO0+Lng7B0Ry39+3MvP0c4R/WdukpwTsnq
	WMtCy/XrVHvGBJXyaZpsbIbphHapxxS5/tgqG/3o1oaXX/pximeSeb0JKidoPq7KCA8=
X-Gm-Gg: AZFdTZcSDAsyY+o56oet9rP34SpYm/gAgFuNvjJjsO0CFVcykqM1VUuMDl4JdKIx/Ut
	8GEhoabsBb/YJSYBunvR6+2Bd5UplWqgy5tTGx8jO8JBWIzoA1Wl1v1jSpCXhwQWAoC5W1oz2eC
	ddOsJrF0TAYYidWtli66rOxyAToqHYZkeRWg58uLsJF638wVDnWM2cFeWI9/x4rTcMcmw0Q8Cfj
	/qYg2MXB/PPS+BuP4n1d1mzTulsTp1OXOHdl/DKg5ePGaXs0+qI8zwMx/ciqb0dF03P9BPQKQ1U
	WUCODN7C1GBRd1c7K7kLdCH8HGcXu0KEmzEGbVUON5V2pi8imoc2IzRCaeZaW/Gqz5DjU4UKVDj
	zAgEAwF+sUTVJUIKydiXol0PkH2fKg9XQTgkWtoxhgXtKVfGtXItk8UckWTkGio/nY0VZ4GtUYE
	AD15yIJS/BKyiEDpRH7/CrMBaPqWc9eVeiIvNE4cS4m47+KVQC2cNczjy72ikCGvYehf555a1Hb
	J2dZx2q8aHV6Gsmu27znjgoSbsQMcNes8VvzU9lpQg7EsodO3aYQxa1bcl3Xq4U+u9vAoa9zOsp
	zdgaDdzKSCPHKMtwlFRsZSCjHSpQUnYH
X-Received: by 2002:a5d:5f91:0:b0:4e0:806d:6cc4 with SMTP id ffacd0b85a97d-4e0806d6d9fmr11255224f8f.12.1796919957007;
        Thu, 10 Dec 2026 08:25:57 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:21 +0000
Subject: [PATCH v2 01/35] perf jit: Add address ranges to DWARF compilation
 units
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-1-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The JIT ELF writer emits a line table and a compilation unit containing
only DW_AT_stmt_list. LLVM locates the CU by address before looking up a
source line, but the CU address range isn't written into the DWARF.
Therefore it can't resolve these files even though GNU addr2line could
by reading the line table directly. This means that JIT src line lookups
when LLVM is used.

Pass the generated code size to the debug information writer and emit
DW_AT_low_pc and DW_AT_high_pc address ranges. Also mark the compilation
unit as childless to match its contents.

Add a test which writes JIT debug information at a nonzero runtime load
address and resolves an ELF-relative address through LLVM.

Fixes: c3f8644c21df ("perf report: Support LLVM for addr2line()")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/genelf.c      | 70 +++++++++++++++++++++++++++++++++++++++++-
 tools/perf/util/genelf.c       |  2 +-
 tools/perf/util/genelf.h       |  3 +-
 tools/perf/util/genelf_debug.c | 22 +++++++++----
 4 files changed, 88 insertions(+), 9 deletions(-)

diff --git a/tools/perf/tests/genelf.c b/tools/perf/tests/genelf.c
index 95f3be1b683a..4d23778c1979 100644
--- a/tools/perf/tests/genelf.c
+++ b/tools/perf/tests/genelf.c
@@ -5,6 +5,8 @@
 #include <string.h>
 #include <unistd.h>
 #include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <linux/unaligned.h>
 
 #include "debug.h"
 #include "tests.h"
@@ -12,6 +14,8 @@
 #ifdef HAVE_JITDUMP
 #include <libelf.h>
 #include "../util/genelf.h"
+#include "../util/jitdump.h"
+#include "../util/llvm.h"
 #endif
 
 #define TEMPL "/tmp/perf-test-XXXXXX"
@@ -50,4 +54,68 @@ static int test__jit_write_elf(struct test_suite *test __maybe_unused,
 #endif
 }
 
-DEFINE_SUITE("Test jit_write_elf", jit_write_elf);
+static int test__jit_write_elf_dwarf(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+#if defined(HAVE_JITDUMP) && defined(HAVE_LIBDW_SUPPORT) && defined(HAVE_LIBLLVM_SUPPORT)
+	const uint64_t load_addr = 0x12340000;
+	static const char filename[] = "jit.c";
+	unsigned char code[16] = { 0 };
+	unsigned char debug[2 * (sizeof(struct debug_entry) + sizeof(filename))];
+	struct debug_entry *entry = (struct debug_entry *)debug;
+	char path[] = TEMPL;
+	char *file = NULL;
+	unsigned int line = 0;
+	int fd, ret = TEST_FAIL;
+
+	/* The second row terminates the first row's source-line range. */
+	for (int i = 0; i < 2; i++) {
+		put_unaligned(load_addr + i * 8, &entry->addr);
+		put_unaligned(42 + i, &entry->lineno);
+		put_unaligned(0, &entry->discrim);
+		memcpy(entry + 1, filename, sizeof(filename));
+		entry = debug_entry_next(entry);
+	}
+
+	fd = mkstemp(path);
+	if (fd < 0) {
+		perror("mkstemp failed");
+		return TEST_FAIL;
+	}
+
+	if (jit_write_elf(fd, load_addr, "main", code, sizeof(code),
+			  debug, 2, NULL, 0, 0))
+		goto out;
+
+	/* LLVM must find the CU from the ELF address before reading its lines. */
+	if (llvm__addr2line(path, GEN_ELF_TEXT_OFFSET + 4, &file, &line,
+			    NULL, false, NULL, NULL) <= 0) {
+		pr_debug("LLVM could not resolve the JIT source line\n");
+		goto out;
+	}
+	if (!file || strcmp(file, filename) || line != 42) {
+		pr_debug("Unexpected JIT source line: %s:%u\n", file ?: "??", line);
+		goto out;
+	}
+	ret = TEST_OK;
+out:
+	free(file);
+	close(fd);
+	unlink(path);
+	return ret;
+#else
+	return TEST_SKIP;
+#endif
+}
+
+static struct test_case tests__jit_write_elf[] = {
+	TEST_CASE("Write JIT ELF", jit_write_elf),
+	TEST_CASE_REASON("Resolve JIT ELF source line with LLVM", jit_write_elf_dwarf,
+			 "requires JIT dump, libdw and LLVM support"),
+	{ .name = NULL, }
+};
+
+struct test_suite suite__jit_write_elf = {
+	.desc = "Test jit_write_elf",
+	.test_cases = tests__jit_write_elf,
+};
diff --git a/tools/perf/util/genelf.c b/tools/perf/util/genelf.c
index 14882def9704..fc145f9401d2 100644
--- a/tools/perf/util/genelf.c
+++ b/tools/perf/util/genelf.c
@@ -449,7 +449,7 @@ jit_write_elf(int fd, uint64_t load_addr __maybe_unused, const char *sym,
 
 #ifdef HAVE_LIBDW_SUPPORT
 	if (debug && nr_debug_entries) {
-		retval = jit_add_debug_info(e, load_addr, debug, nr_debug_entries);
+		retval = jit_add_debug_info(e, load_addr, csize, debug, nr_debug_entries);
 		if (retval)
 			goto error;
 	} else
diff --git a/tools/perf/util/genelf.h b/tools/perf/util/genelf.h
index 9f0b875d6548..67309794239a 100644
--- a/tools/perf/util/genelf.h
+++ b/tools/perf/util/genelf.h
@@ -10,7 +10,8 @@ int jit_write_elf(int fd, uint64_t code_addr, const char *sym,
 		  void *unwinding, uint64_t unwinding_header_size, uint64_t unwinding_size);
 #ifdef HAVE_LIBDW_SUPPORT
 /* genelf_debug.c */
-int jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries);
+int jit_add_debug_info(Elf *e, uint64_t code_addr, int code_size,
+		       void *debug, int nr_debug_entries);
 #endif
 
 #if   defined(__arm__)
diff --git a/tools/perf/util/genelf_debug.c b/tools/perf/util/genelf_debug.c
index 7d9ef43aa6ac..a124ab40f36b 100644
--- a/tools/perf/util/genelf_debug.c
+++ b/tools/perf/util/genelf_debug.c
@@ -449,9 +449,13 @@ add_debug_abbrev(struct buffer_ext *be)
 {
         emit_unsigned_LEB128(be, 1);
         emit_unsigned_LEB128(be, DW_TAG_compile_unit);
-        emit_unsigned_LEB128(be, DW_CHILDREN_yes);
+	emit_unsigned_LEB128(be, DW_CHILDREN_no);
         emit_unsigned_LEB128(be, DW_AT_stmt_list);
         emit_unsigned_LEB128(be, DW_FORM_data4);
+	emit_unsigned_LEB128(be, DW_AT_low_pc);
+	emit_unsigned_LEB128(be, DW_FORM_addr);
+	emit_unsigned_LEB128(be, DW_AT_high_pc);
+	emit_unsigned_LEB128(be, DW_FORM_addr);
         emit_unsigned_LEB128(be, 0);
         emit_unsigned_LEB128(be, 0);
         emit_unsigned_LEB128(be, 0);
@@ -459,9 +463,11 @@ add_debug_abbrev(struct buffer_ext *be)
 
 static void
 add_compilation_unit(struct buffer_ext *be,
-		     size_t offset_debug_line)
+		     size_t offset_debug_line, int code_size)
 {
 	struct compilation_unit_header *comp_unit_header;
+	uintptr_t low_pc = GEN_ELF_TEXT_OFFSET;
+	uintptr_t high_pc = low_pc + code_size;
 	size_t old_size = buffer_ext_size(be);
 
 	buffer_ext_add(be, &default_comp_unit_header,
@@ -469,6 +475,9 @@ add_compilation_unit(struct buffer_ext *be,
 
 	emit_unsigned_LEB128(be, 1);
 	emit_uword(be, offset_debug_line);
+	/* DW_FORM_addr uses the address size declared in the CU header. */
+	buffer_ext_add(be, &low_pc, sizeof(low_pc));
+	buffer_ext_add(be, &high_pc, sizeof(high_pc));
 
 	comp_unit_header = buffer_ext_addr(be) + old_size;
 	comp_unit_header->total_length = (buffer_ext_size(be) - old_size) -
@@ -476,7 +485,7 @@ add_compilation_unit(struct buffer_ext *be,
 }
 
 static int
-jit_process_debug_info(uint64_t code_addr,
+jit_process_debug_info(uint64_t code_addr, int code_size,
 		       void *debug, int nr_debug_entries,
 		       struct buffer_ext *dl,
 		       struct buffer_ext *da,
@@ -489,7 +498,7 @@ jit_process_debug_info(uint64_t code_addr,
 		put_unaligned(get_unaligned(&ent->addr) - code_addr, &ent->addr);
 		ent = debug_entry_next(ent);
 	}
-	add_compilation_unit(di, buffer_ext_size(dl));
+	add_compilation_unit(di, buffer_ext_size(dl), code_size);
 	add_debug_line(dl, debug, nr_debug_entries, GEN_ELF_TEXT_OFFSET);
 	add_debug_abbrev(da);
 	if (0) buffer_ext_dump(da, "abbrev");
@@ -498,7 +507,8 @@ jit_process_debug_info(uint64_t code_addr,
 }
 
 int
-jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries)
+jit_add_debug_info(Elf *e, uint64_t code_addr, int code_size,
+		   void *debug, int nr_debug_entries)
 {
 	Elf_Data *d;
 	Elf_Scn *scn;
@@ -510,7 +520,7 @@ jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries
 	buffer_ext_init(&di);
 	buffer_ext_init(&da);
 
-	if (jit_process_debug_info(code_addr, debug, nr_debug_entries, &dl, &da, &di))
+	if (jit_process_debug_info(code_addr, code_size, debug, nr_debug_entries, &dl, &da, &di))
 		goto out;
 
 	/*

-- 
2.43.0

