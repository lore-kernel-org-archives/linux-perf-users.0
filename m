Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062308;
	b=louRZdcWLMUH7O1ydvhEzTUag9SP1TxGiHWdd+gLxA6RR11CENQ8rUIriyvWYzZXB7wZ
	 +/UBvxGNCp1/lclm7ufv92S+A25HMFvg4nX+MmwKa7fQ3njjfStB/E+wI2+4ZGQGTtzBl
	 DtKqGou46pvHF15uU0JeFxbDoVMgZApj5S9bEExO1mgTa9oNW+eufETiSMExKN/440adZ
	 cZAN60aal9+/chcXgcUcAudsNk2FqQRdbJ2LXGcF0VfnKB7XCtyppgG+LgXdlo5QEUGo3
	 D6mXRSU5inHq/mNSkS4qcjLbNoELmWgbGVAoM4olhvZpvMsKDgu58v4c7MtSrI8AWAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44EzMiiBOmtiv2QZQ5mTYzs0iWauj4jShh13t5dNuz4=;
	b=0aPvkpQsyuFGMw4FaLx5p/CFVrWR6qg8mfZqTdKyrSFbKis0LXkqb8bDRHZEbhD6Tbgi
	 DBkqgd6LHbuTye5tmQsZOGKbQz12wSnly6JfE2xJZggecT0wRtzCxk4l+E6u9jBbC1+1c
	 9bQStZ+W96s2t0E7MFtPzZvA99fun9DCjIXkPJ8+AJ5hHogwTMowyfsi327FOxURUaNvw
	 RNlzg3YSdUGxgs+S1SAKSQjOMD+DiXtjsE6odIGB0hjZmJCRDKsz9OsUmlH+ssuGHQ598
	 aJNKyrB3BTmy9h8O1DLM1+/PslAhuNQmqzrZ/AMkcelzKLaSAiOxh1JV8vsxFQkOPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrGNc+OL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A00D606A31A;
	Wed, 23 Dec 2026 21:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrGNc+OL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1171F000D9;
	Wed, 23 Dec 2026 21:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798062308;
	bh=44EzMiiBOmtiv2QZQ5mTYzs0iWauj4jShh13t5dNuz4=;
	h=From:To:Cc:Subject:Date;
	b=YrGNc+OL6euDfCUgkQpqxlJossOrZjUpHkKJDHHGg7MmGiqBfTXeA1TR3FFKdsjoH
	 kkpTFcHyeqvPOSkHIdvWDoZ4aJ0aFj1qdyIwZ9AcFAtTOkC/3CvLCv7z4XtCJjLU7O
	 NFDbps2vxM0RyAZkij1GEYNNnW5xQ74UZpzf+gzXZOKq5PD+7RcWOyHrwaa21s/m6A
	 drjGqSrsImSEwjEglxCvtG2FXyvutnFpDC1vMzeZSfzgeM+RncyLY/3CKIB6PRrFx8
	 MTALtMhV8WNSaPWK6MhjiGjIIJTqRqzU2osuFCtX9m5XBBwKXMeuU7yo8VGpJ0adDb
	 TRIfIMUT/AFTw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: [PATCH for-v7.5] perf build: Ignore legacy pmu-events JSONs
Date: Wed, 23 Dec 2026 13:45:00 -0800
Message-ID: <20261223214500.2729079-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

A recent commit moved generated JSON files from pmu-events/arch/ to
pmu-events/gen/.  And it removed the .gitignore entries for those files
and dropped the in-tree deletion from 'make clean'.

But developers who previously built perf in-tree on older revisions
still have those stale generated files, so git status reports a large
list of untracked JSON files as Linus reported:

  tools/perf/pmu-events/arch/common/common/legacy-cache.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metrics.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metrics.json
  ...

Restore those three entries in tools/perf/.gitignore with a brief
comment noting they cover leftovers from older in-tree builds.

Also remove them in 'make clean' only when OUTPUT is unset or points
to the source tree.  Handle (originally missed) legacy-cache.json
together.

Fixes: 112d990b7c28 ("perf build: Avoid copying pmu-events JSON files into OUTPUT")
Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
Closes: https://lore.kernel.org/r/CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
Linus, I'm sending this to you as well in case you want to merge it
directly.  Otherwise I can keep it in the perf tools tree and send it
to you later (after the merge window).  Let me know!

 tools/perf/.gitignore    | 4 ++++
 tools/perf/Makefile.perf | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/tools/perf/.gitignore b/tools/perf/.gitignore
index 07391c2748b2b1ee..630b06da3ebb2a75 100644
--- a/tools/perf/.gitignore
+++ b/tools/perf/.gitignore
@@ -38,6 +38,10 @@ util/intel-pt-decoder/inat-tables.c
 arch/*/include/generated/
 trace/beauty/generated/
 pmu-events/gen/
+# Legacy generated JSON files left over from older in-tree builds
+pmu-events/arch/common/common/legacy-cache.json
+pmu-events/arch/**/extra-metrics.json
+pmu-events/arch/**/extra-metricgroups.json
 pmu-events/pmu-events.c
 pmu-events/pmu-events-string.c
 pmu-events/jevents-flags
diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 8e69c35706447ea2..1fc2672002c02324 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1117,6 +1117,10 @@ install-python_ext: $(LANG_BINDINGS)
 		$(OUTPUT)pmu-events/empty-pmu-events.log
 ifneq ($(realpath pmu-events/arch),$(realpath $(OUTPUT)pmu-events/arch))
 	$(Q)$(RM) -r $(OUTPUT)pmu-events/arch
+else
+	$(Q)$(RM) pmu-events/arch/common/common/legacy-cache.json
+	$(Q)find pmu-events/arch -name 'extra-metrics.json' -delete -o \
+		-name 'extra-metricgroups.json' -delete
 endif
 
 clean:: $(LIBAPI)-clean $(LIBBPF)-clean $(LIBSUBCMD)-clean $(LIBSYMBOL)-clean $(LIBPERF)-clean \
-- 
2.98.0.rc2.307.g244b56dba8-goog

