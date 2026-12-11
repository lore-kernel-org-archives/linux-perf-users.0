Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980264;
	b=ls1ER+UUvEciqOMMHr4rDqUiqTyY2ZEsBsK7yNYIh7Of388N0a0kZUwDniRkUWbn+Wu9
	 USpA1GWLmN6oIqPw3UgIzwkKT5Kmhf5X+gLwAN6qUVUKv3zfVDo8gDY8DcSR/wrPvcNvy
	 AtZt2JZh3KQd0iHokHWmTzeyXMbc+KIABVo7ezZvwwpCd9H5qyejDhGEVDWwkn32Uip93
	 GKjkHb3EJ5k1l3zl4ofXw0+3xw/ZlXn0h9+14duCtrZvQQSMaZfJwj+16hpsXpln5wabJ
	 d9MKGCU5R3iSiYsUBuIbOFfZwsQ5ZF1288+/69JAlW2Gga+OGPPJoEw9Uwu2ZC5utjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980264;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TzwGt9NYEwzxWTRBG/uENqQWwoEdBe46jN55WtLFmzc=;
	b=baN2oMMbMWQXpjugzu6/7Q02Jk9dzZ7eAewfY6Rt9yXYoGINss+N7wUBSnm//jmMvwZ4
	 mPSy933Ex5qFb0t9EpZzHrrKSUI5o912PbuA1u/v9yANzisS+GAN0ieWuMqq993rMV1AT
	 brgs3CtFvPadRIkCVT+95CqWpsvu6MlcddJrJgpyBjytB77qwGcWliPC2VBKi+GOs0Gex
	 WGo/b11CjjZtv+bCK3S7fcEy+WogW62+62XbQ+FjWymHlAYjIrOUq9lcJr+y+NpKZgc9U
	 i3WOhCDIc5HwlCNd1QAuq8OYN9GrTWathEpxCsGxjUGCAlUKes2mRpKgUl2mgOtFSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aB71GTrs;
	arc=none smtp.remote-ip=91.218.175.158
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E901606A686
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E901606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aB71GTrs
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CWvUqfwpia1ZiTNt7MkSe7SWhXmjJnMUQdMAq4QWlAI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980261; v=1; x=1797585061;
 b=aB71GTrsXSq/LbgvrILKdiRBbcuzupl1xj0m8luMpRmyZP4IcdyNXnKp+TDaieiFXzPL/RPD
 SOEko/2jU/piXjf0Hr1bsrB3VmUybJdhTZwTCnUIJ6DJ0T9Hx060SHI2NPfjAQbOtsFcy07rVdl
 M7bTN3O05L+/Z9JfZ+vpeWao=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d877b9eb305d00d0;
	Fri, 11 Dec 2026 09:10:59 +0000
X-Mizu-Trace-ID: d877b9eb305d00d0
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Fri, 11 Dec 2026 01:10:29 -0800
Subject: [PATCH v10 09/10] tools/perf: Support event code for arch standard
 events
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
Message-Id: <20261211-counter_delegation-v10-9-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
In-Reply-To: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
To: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Atish Patra <atish.patra@linux.dev>, 
 Anup Patel <anup@brainfault.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Yunhui Cui <cuiyunhui@bytedance.com>
X-Mailer: b4 0.13.0

RISC-V relies on the event encoding from the json file. That includes
arch standard events. If event code is present, event is already updated
with correct encoding. No need to update it again which results in losing
the event encoding.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 tools/perf/pmu-events/arch/riscv/arch-standard.json | 10 ++++++++++
 tools/perf/pmu-events/jevents.py                    |  9 ++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/riscv/arch-standard.json b/tools/perf/pmu-events/arch/riscv/arch-standard.json
new file mode 100644
index 0000000000000..96e21f0885587
--- /dev/null
+++ b/tools/perf/pmu-events/arch/riscv/arch-standard.json
@@ -0,0 +1,10 @@
+[
+  {
+    "EventName": "cycles",
+    "BriefDescription": "cycle executed"
+  },
+  {
+    "EventName": "instructions",
+    "BriefDescription": "instruction retired"
+  }
+]
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index e083f7495e67c..862b24e0a2fba 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -407,7 +407,14 @@ class JsonEvent:
         self.long_desc = None
     if arch_std:
       if arch_std.lower() in _arch_std_events:
-        event = _arch_std_events[arch_std.lower()].event
+        # Inherit the arch-standard encoding only if this event defines no
+        # explicit encoding of its own. Events with explicit EventCode,
+        # ConfigCode, etc. may carry alternate encodings and appended modifiers
+        # that must survive.
+        if ('EventCode' not in jd and 'ExtSel' not in jd and
+            configcode is None and eventidcode is None and
+            legacy_hw_config is None and legacy_cache_config is None):
+          event = _arch_std_events[arch_std.lower()].event
         # Copy from the architecture standard event to self for undefined fields.
         for attr, value in _arch_std_events[arch_std.lower()].__dict__.items():
           if hasattr(self, attr) and not getattr(self, attr):

-- 
2.53.1-Meta

