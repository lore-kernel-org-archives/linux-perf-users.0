Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285292;
	b=DOJG9WTCD1WvIvR0CglcWpj5auqDqA0N74l5uV9tPyJEPHY04XOMDhaHxwXL5diLh1J/
	 ZmwG22L/DKZ/i9pIwYVG1R0KQnT5O/Tl2i/ZRaR6kbBdZ0pgVIUy9WmSGXKO9ZVRwuBXM
	 YsbvgWMxE1VCe/Zn5VhNKBJ8INgXGJPG3bmZDeXjV6zanXCneRocloW6P7GhgWgq/gcWa
	 hTE9YhCL5f5UjmJaoFUkPclC2MuOUwCZm6OPeohVq6u5cXvm1QjhZUnKvny1pJ017oNZR
	 wLI9VfudU4+YKydymeyLOT5jAfyE22+1dGQUXs34zemm0Z6CEYFDzHNeyv+/wv9e/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
	b=G5JRiApcbnMDohE3U2/axs91fviwHgIVDs44axF7UkDX/JK+NMxylAlsKX4aV0ph9RV5
	 H1Ig/uQmpxKBY16C5e1mMed8b5RIljfCAL8Rf/xnxpOtCvSj1ZhKSIo6U4vvYguEEmg6W
	 rEQExR3XHNf10aW/S1iXAqsp8nyXS4msH+y/bNW51Kpoqwh+CG9G2jaHS+Ze64j8/WEMB
	 wRhhLQVG72aAns6xJlcynoBoSd0XtxPWVQpB/Urwezn1On9Ayji9p/lrNwOJckh0s5zMH
	 V/OA19nd9VMd5XA1fLfwcz3DyjKnmWZNE/d6IQp9QiB/7lr/11z/4JrmR5YBNCPoWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEiKOtZZ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2BD606A337
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2BD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEiKOtZZ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso29486eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285291; x=1797890091; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=ZEiKOtZZXB/k5G/Yaa5P1IlHQ1ug6TOppsSf/zDK5S26zla08xsDaGDrarrPrLDQiF
         k1sc8Wg3Jk+vMirG5LaqsSACdfZ+ZKZk1z47qQbMm400SG7ezwQ6V4N3YTXDjb1N/4Yo
         lJRlC5sdxtp/38TTHypwuNpumLZs54ty0/JmGcrXs/sXRuqKxsJgOwEwDdgH0lvPNX1P
         g3aDzEJqeyFJjzA2Ylb+QH5R3WOnDJhDEQqteKGCmlDNerbs6Yu70+XxYrg1rts7mqvp
         +y50n73ByCsOVj3l1k0W/KS1qcqE0/Q0mFxp1p/waK3g9q1ViGPxnvNyW29Ro0v/IfLT
         EZhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285292; x=1797890092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=uhKYWuTvW0CIsxfwY08Io6JiAU0FU2hSo3dmwLGNlWOCAwWSIhGHqr322hHpoXap25
         rehAwVjJgPoRc8U59CqdsQPs465WSl+VqgYQ7lhaYvR9QVmJ+pDPrztX80wyZaZZIREU
         48mqUXEcnv93KQ+/y369CueP+E70bSje2mQMsKlaumkfLHJLsNkVI2g07YMJBH9L0CSk
         3KvurShOkRtL1ebVEKN85Dd3gx2D4tzvc7qSEca+CCm8Jm57UgSUR5qE3NxvL/iScXhQ
         dyFh+ZRZyiiKtXddQx4aMd2mv5gf7V7G2sJ2s+K+noTxNWhFhLyf3OM2c5pZPop7MUta
         Y/Lw==
X-Forwarded-Encrypted: i=1; AL+hErEvdgD3tuWMkil95U1f6gMn68/Z8g2iWWtROSjqX3Y6P66cg1xmLgLB3N+lnKnhbeya5A/8Sw7ulPBxSExzeiqG@vger.kernel.org
X-Gm-Message-State: AB4q+uFlSNjuAH2iabOcAnXex9A1kbDYGSwqh0X4oTCg+IOW3NWBGgU1
	opxMX8tZY0j8OGFM/yjRqFm+0WtxUvnmnCeHKWdRRsC8NwiQU8Qqxt1Pzy8XUKd3/4PImjetqSd
	ScDlXRQASFQ==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7304:b0:383:1bfc:f1c0
 with SMTP id 5a478bee46e88-389fc98423fmr8347451eec.32.1797285291257; Mon, 14
 Dec 2026 13:54:51 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:43 -0800
In-Reply-To: <20261214215445.1896086-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214215445.1896086-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214215445.1896086-2-irogers@google.com>
Subject: [PATCH v4 1/3] perf build: Add libnvme feature detection
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Introduce a feature check for libnvme using pkg-config so that the
tool-provided NVMe PMU can be conditionally compiled when libnvme is
available.

Add libnvme to FEATURE_TESTS_BASIC, FEATURE_DISPLAY, FEATURE_PKG_CONFIG,
and test-all.c so fast-path discovery and individual feature checks stay
consistent with the pkg-config flags used during linking.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature       |  5 ++++-
 tools/build/feature/Makefile       |  4 ++++
 tools/build/feature/test-all.c     |  5 +++++
 tools/build/feature/test-libnvme.c | 11 +++++++++++
 tools/perf/Makefile.config         | 12 ++++++++++++
 5 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..3a60cf5c5b08 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -73,6 +73,7 @@ FEATURE_TESTS_BASIC :=                  \
         libbfd                          \
 	libbfd-threadsafe		\
         libelf                          \
+        libnvme                         \
         libelf-getphdrnum               \
         libelf-gelf_getnote             \
         libelf-getshdrstrndx            \
@@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=              \
          libdw                  \
          glibc                  \
          libelf                 \
+         libnvme                \
          libnuma                \
          numa_num_possible_cpus \
          python-module          \
@@ -169,7 +171,8 @@ FEATURE_GROUP_MEMBERS-libbfd = libbfd-liberty libbfd-liberty-z libbfd-liberty-z-
 FEATURE_PKG_CONFIG ?=           \
 	 babeltrace2-ctf-writer \
          libtraceevent          \
-         libtracefs
+         libtracefs             \
+         libnvme
 
 feature_pkg_config = $(eval $(feature_pkg_config_code))
 define feature_pkg_config_code
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..52ae95b6c807 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -25,6 +25,7 @@ FILES=                                          \
          test-cxa-demangle.bin                  \
          test-libcap.bin			\
          test-libelf.bin                        \
+         test-libnvme.bin                       \
          test-libelf-getphdrnum.bin             \
          test-libelf-gelf_getnote.bin           \
          test-libelf-getshdrstrndx.bin          \
@@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
 $(OUTPUT)test-libelf.bin:
 	$(BUILD) -lelf
 
+$(OUTPUT)test-libnvme.bin:
+	$(BUILD) # -lnvme provided by $(FEATURE_CHECK_LDFLAGS-libnvme)
+
 $(OUTPUT)test-eventfd.bin:
 	$(BUILD)
 
diff --git a/tools/build/feature/test-all.c b/tools/build/feature/test-all.c
index 4a6890290f74..155f92efc2c8 100644
--- a/tools/build/feature/test-all.c
+++ b/tools/build/feature/test-all.c
@@ -150,6 +150,10 @@
 # include "test-libopenssl.c"
 #undef main
 
+#define main main_test_libnvme
+# include "test-libnvme.c"
+#undef main
+
 int main(int argc, char *argv[])
 {
 	main_test_python_module();
@@ -183,6 +187,7 @@ int main(int argc, char *argv[])
 	main_test_libzstd();
 	main_test_libtraceevent();
 	main_test_libopenssl();
+	main_test_libnvme();
 
 	return 0;
 }
diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/test-libnvme.c
new file mode 100644
index 000000000000..3fefad70a680
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <libnvme.h>
+
+int main(void)
+{
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r)
+		nvme_free_tree(r);
+	return 0;
+}
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..128bccda466e 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1130,6 +1130,18 @@ ifndef NO_CAPSTONE
   endif
 endif
 
+ifndef NO_LIBNVME
+  ifeq ($(feature-libnvme), 1)
+    CFLAGS += -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) --cflags libnvme)
+    LDFLAGS += $(shell $(PKG_CONFIG) --libs-only-L libnvme)
+    EXTLIBS += $(shell $(PKG_CONFIG) --libs-only-l libnvme)
+    $(call detected,CONFIG_LIBNVME)
+  else
+    $(warning No libnvme found, disables NVMe PMU support, please install libnvme-dev/libnvme-devel)
+    NO_LIBNVME := 1
+  endif
+endif
+
 ifdef EXTRA_TESTS
     $(call detected,CONFIG_EXTRA_TESTS)
     CFLAGS += -DHAVE_EXTRA_TESTS
-- 
2.56.1.987.g2ec0ab4260-goog

