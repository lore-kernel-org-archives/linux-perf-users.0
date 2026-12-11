Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956204;
	b=EsKWcuCmZ6NdSsu7xdFTyYrA4u+v985i6arhoSs5WY3Bq60vYC6tVg20tSCa4bEry+ej
	 FA23PwNylc0d6wOeknpcKxeGQCJneeNshQPVGoJ1sELBCWhiNqrFecCNeGyEKdbCqXYEW
	 I133rdGcknFY9lkHPpxJLl9q5sXiadFudSiPMlrl2SxkBedAw4Mf+4lykRau7XfUjiBek
	 7tFY8NMOGFVO4q8hTXcX8Z1hmCGKMNyuuf1I5EKGbTUjPHFkvqGPSilPSavPBQjgsEM3V
	 BS3CduOO0mOeygeUWJ3+JIffrFXsmCV6GziznwpZuxhrXQ66I3Czi5gDuDgwxG3jhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
	b=NyJO1JWSe166zeRXuB9CwsPjJahHc6N6MoW6rMWP8TZn8G+3rL5ntoAME912JpVJaWef
	 fHzEUZsXGgSHRwjojsnj4g1PQcKv03kTXQ5w3/qVo1YX11jXKp8s/ljRfM1J1PZ6K6LKZ
	 I+1IsYg23VhpPoqjTgMzLoj6r1mPjhNQLT5Hg2HaWaX7ty2ZWSDO6YI5do6P86Q9S6NTj
	 3oHx6m1UryKKgtlf/vYvPToBCeQsXW+LvBSF0cUqtIyaCcBncVRAUitaFPV63NgQ1772m
	 cPluY7NqSF0NEgVnMPW5LD0EtBefnrIhnjcNECYq9r1c5duBJx61h+pOXs1S04x2qWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7mD602E;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3600606A329
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3600606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7mD602E
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-863a494dddaso281970a34.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956203; x=1797561003; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
        b=C7mD602EDF9I630zdnBGQ4IycnV33SG+ubOgQoKmRsbla2yoUHH7kioSujpLeSXjdr
         Glr6Vc8hO9zlD5g/+aoW/d4KfCh0goZXk68YyBzC7w0pHv25Bz0OPSO6swm0LG/9yvJg
         He38F6ZPzSiKfBe+ymRgQS59n0QK/37QCY4t4Gq9azZPp9PtfLpGIVALuL6Kdi/BP6XV
         pVXkJKjb12ibVzy4SOZIdOIiNLPAUUDcFApQ9YoJdN3TsWKngOJl5cU+Wh66eK13yawK
         SiNh7+N5ifwiS9eI+4ae1Npo84cMoXY45aq2bY3bZxdmR2kV1BQfGe8NHjEgphxHZqdc
         qSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956203; x=1797561003;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
        b=YHYDbPvSaY5R/QGaaz1BMfBVIJBh1ecQQ6QSGi7als5pNJZR7vmZvmAYeyKny8DyGg
         CCr6HmK56rZDyV2dsH3jz707wqGv/Q9KVUEwyZTetUlVwXwesZ+10mRBBp2MWVVGWDme
         L76+GjL65rf1be3aTmkSpXeH0pJRMuXXe/+jK5Z8zDSwj6O9lWVfXjdVZ0ZsqTvYGMcl
         rTt4kJBCZ0wYSVZGS4uIfAmaJZ3jx174fbpwRpXhgD74M9LZMHLn9BulPY8SjKALXQj9
         TSuxLdx2tJrjONTTCOoKK+pCnQoMJCBadvWlFwitDh5GSob/NYzZqD/BodFORwOa1pIf
         qEyQ==
X-Forwarded-Encrypted: i=1; AL+hErG4d0JrkpBF8n61Dw8ZmEziNr0hkku2R+Xx6oiQmTS2tWJovH72e2nJBdVAIk2F38D8pfxozcXieZOxPwIOtOlD@vger.kernel.org
X-Gm-Message-State: APuU4Z/O+HwzHGvJzpUf+rauDg1x5GNQh6jCFWFPHUDGXzimyDx0m0CX
	WZj05/5kI1YHKCysFglemcDraTdIYrSHaRDZTl/t65LdYJ0lObxa6P3a1+FYIq938GtFT4Qwfzy
	W1hlQ+5sNQA==
X-Received: from oapj25-n2.prod.google.com ([2002:a05:6871:8719:20b0:4ad:9384:2faa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:162c:b0:71a:dbb7:ce44
 with SMTP id 006d021491bc7-71c513523c5mr52159eaf.21.1796956202771; Thu, 10
 Dec 2026 18:30:02 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:40 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-9-irogers@google.com>
Subject: [PATCH v4 08/11] perf build: Batch metric JSON generation in pmu-events/Build
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Replace the 136 per-model, per-output rules for amd_metrics.py,
intel_metrics.py, and arm64_metrics.py in tools/perf/pmu-events/Build
with three stamp-gated batch invocations using --output-dir:
- $(GEN_DIR)/x86/amd-metrics.stamp (6 AMD models, 12 JSON files)
- $(GEN_DIR)/x86/intel-metrics.stamp (42 Intel models, 84 JSON files)
- $(GEN_DIR)/arm64/arm64-metrics.stamp (20 ARM models, 40 JSON files)

Scope each stamp rule's source JSON prerequisites to its own vendor
model directories plus mapfile.csv (alongside $(JEVENTS_SRC_MANIFEST) so
file additions/deletions still retrigger generation), and move the
JEVENTS_*_MANIFEST variable definitions above the stamp rules so Make
expands them on the prerequisite lines.

To keep incremental builds accurate and crash-safe:
- Remove any pre-existing stamp and touch $@.tmp before running
  $(PYTHON), then rename $@.tmp to $@ on success (and remove $@.tmp on
  failure) so the stamp's mtime is never newer than the generated JSON
  outputs and interrupted runs never leave a stale stamp behind.
- Force stamp regeneration via $(wildcard ...)/$(filter-out ...) if any
  expected generated JSON file is missing.

On a local build, all 136 generated JSON files are produced in ~0.5 s
wall time (87 ms AMD, 121 ms ARM64, 503 ms Intel in parallel) with
byte-for-byte identical output.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/Build | 60 +++++++++++++++++++++++--------------
 1 file changed, 38 insertions(+), 22 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 9b47a826ca0f..227b02ff0bb4 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -85,6 +85,10 @@ else
 SRC_JSON	:= $(SRC_COMMON_TEST) $(shell find $(SRC_DIR)/$(JEVENTS_ARCH) $(FIND_SRC_EXPR))
 endif
 
+JEVENTS_GEN_MANIFEST := $(OUTPUT)pmu-events/jevents-gen-files
+JEVENTS_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-src-files
+JEVENTS_EMPTY_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-empty-src-files
+
 # Python to build the generic legacy cache events
 LEGACY_CACHE_PY	=  pmu-events/make_legacy_cache.py
 LEGACY_CACHE_JSON = $(GEN_DIR)/common/common/legacy-cache.json
@@ -94,59 +98,74 @@ $(LEGACY_CACHE_JSON): $(LEGACY_CACHE_PY)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,gen)$(PYTHON) $(LEGACY_CACHE_PY) > $@
 
-# Python to generate architectural metrics
+# Python to generate architectural metrics (batched per generator so each
+# script parses vendor-scoped event JSONs once and writes both
+# extra-metrics.json and extra-metricgroups.json for every model).
 GEN_METRIC_DEPS := pmu-events/metric.py pmu-events/common_metrics.py
-# Functions to extract the model from an extra-metrics.json or extra-metricgroups.json path.
-model_name = $(notdir $(patsubst %/,%,$(dir $(1))))
-vendor_name = $(notdir $(patsubst %/,%,$(dir $(patsubst %/,%,$(dir $(1))))))
 JEVENTS_AWK := $(or $(AWK),awk)
 
 ifeq ($(JEVENTS_ARCH),$(filter $(JEVENTS_ARCH),x86 all))
 X86_MODELS := $(shell $(JEVENTS_AWK) -F, 'NR > 1 && $$0 !~ /^$(pound)/ && NF >= 3 { print $$3 }' $(SRC_DIR)/x86/mapfile.csv | sort -u)
+SRC_X86_JSON := $(filter $(SRC_DIR)/x86/%,$(SRC_JSON))
 
 # Generate AMD Json
 ZENS := $(filter amdzen%,$(X86_MODELS))
+SRC_ZEN_JSON := $(foreach x,$(ZENS),$(filter $(SRC_DIR)/x86/$(x)/%,$(SRC_X86_JSON))) $(SRC_DIR)/x86/mapfile.csv
 ZEN_METRICS := $(foreach x,$(ZENS),$(GEN_DIR)/x86/$(x)/extra-metrics.json)
 ZEN_METRICGROUPS := $(foreach x,$(ZENS),$(GEN_DIR)/x86/$(x)/extra-metricgroups.json)
 GEN_JSON += $(ZEN_METRICS) $(ZEN_METRICGROUPS)
+ZEN_METRICS_STAMP := $(GEN_DIR)/x86/amd-metrics.stamp
+ZEN_METRICS_MISSING := $(if $(filter-out $(wildcard $(ZEN_METRICS) $(ZEN_METRICGROUPS)),$(ZEN_METRICS) $(ZEN_METRICGROUPS)),FORCE)
 
-$(ZEN_METRICS): pmu-events/amd_metrics.py $(GEN_METRIC_DEPS)
+$(ZEN_METRICS_STAMP): pmu-events/amd_metrics.py $(GEN_METRIC_DEPS) $(SRC_ZEN_JSON) $(JEVENTS_SRC_MANIFEST) $(ZEN_METRICS_MISSING)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)rm -f $@ && touch $@.tmp && \
+		($(PYTHON) $< --output-dir $(GEN_DIR) \
+		$(subst $(space),$(comma),$(strip $(ZENS))) $(SRC_DIR) && \
+		mv -f $@.tmp $@ || { rm -f $@.tmp; false; })
 
-$(ZEN_METRICGROUPS): pmu-events/amd_metrics.py $(GEN_METRIC_DEPS)
-	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< -metricgroups $(call model_name,$@) $(SRC_DIR) > $@
+$(ZEN_METRICS) $(ZEN_METRICGROUPS): $(ZEN_METRICS_STAMP)
+	@:
 
 # Generate Intel Json
 INTELS := $(filter-out amdzen%,$(X86_MODELS))
+SRC_INTEL_JSON := $(foreach x,$(INTELS),$(filter $(SRC_DIR)/x86/$(x)/%,$(SRC_X86_JSON))) $(SRC_DIR)/x86/mapfile.csv
 INTEL_METRICS := $(foreach x,$(INTELS),$(GEN_DIR)/x86/$(x)/extra-metrics.json)
 INTEL_METRICGROUPS := $(foreach x,$(INTELS),$(GEN_DIR)/x86/$(x)/extra-metricgroups.json)
 GEN_JSON += $(INTEL_METRICS) $(INTEL_METRICGROUPS)
+INTEL_METRICS_STAMP := $(GEN_DIR)/x86/intel-metrics.stamp
+INTEL_METRICS_MISSING := $(if $(filter-out $(wildcard $(INTEL_METRICS) $(INTEL_METRICGROUPS)),$(INTEL_METRICS) $(INTEL_METRICGROUPS)),FORCE)
 
-$(INTEL_METRICS): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS)
+$(INTEL_METRICS_STAMP): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS) $(SRC_INTEL_JSON) $(JEVENTS_SRC_MANIFEST) $(INTEL_METRICS_MISSING)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)rm -f $@ && touch $@.tmp && \
+		($(PYTHON) $< --output-dir $(GEN_DIR) \
+		$(subst $(space),$(comma),$(strip $(INTELS))) $(SRC_DIR) && \
+		mv -f $@.tmp $@ || { rm -f $@.tmp; false; })
 
-$(INTEL_METRICGROUPS): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS)
-	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< -metricgroups $(call model_name,$@) $(SRC_DIR) > $@
+$(INTEL_METRICS) $(INTEL_METRICGROUPS): $(INTEL_METRICS_STAMP)
+	@:
 endif
 
 ifeq ($(JEVENTS_ARCH),$(filter $(JEVENTS_ARCH),arm64 all))
 # Generate ARM Json
 ARMS := $(shell $(JEVENTS_AWK) -F, 'NR > 1 && $$0 !~ /^$(pound)/ && NF >= 3 && $$3 ~ /^arm\// { print $$3 }' $(SRC_DIR)/arm64/mapfile.csv | sort -u)
+SRC_ARM_JSON := $(filter $(SRC_DIR)/arm64/arm/%,$(SRC_JSON)) $(SRC_DIR)/arm64/mapfile.csv
 ARM_METRICS := $(foreach x,$(ARMS),$(GEN_DIR)/arm64/$(x)/extra-metrics.json)
 ARM_METRICGROUPS := $(foreach x,$(ARMS),$(GEN_DIR)/arm64/$(x)/extra-metricgroups.json)
 GEN_JSON += $(ARM_METRICS) $(ARM_METRICGROUPS)
+ARM_METRICS_STAMP := $(GEN_DIR)/arm64/arm64-metrics.stamp
+ARM_METRICS_MISSING := $(if $(filter-out $(wildcard $(ARM_METRICS) $(ARM_METRICGROUPS)),$(ARM_METRICS) $(ARM_METRICGROUPS)),FORCE)
 
-$(ARM_METRICS): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS)
+$(ARM_METRICS_STAMP): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS) $(SRC_ARM_JSON) $(JEVENTS_SRC_MANIFEST) $(ARM_METRICS_MISSING)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call vendor_name,$@) $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)rm -f $@ && touch $@.tmp && \
+		($(PYTHON) $< --output-dir $(GEN_DIR) arm \
+		$(subst $(space),$(comma),$(strip $(notdir $(ARMS)))) $(SRC_DIR) && \
+		mv -f $@.tmp $@ || { rm -f $@.tmp; false; })
 
-$(ARM_METRICGROUPS): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS)
-	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< -metricgroups $(call vendor_name,$@) $(call model_name,$@) $(SRC_DIR) > $@
+$(ARM_METRICS) $(ARM_METRICGROUPS): $(ARM_METRICS_STAMP)
+	@:
 endif
 
 # Track input file lists via write-if-changed manifests using GNU Make's
@@ -164,9 +183,6 @@ $(PMU_EVENTS_OUT_DIR):
 	$(Q)mkdir -p $@
 
 GEN_JSON_REL := $(patsubst $(GEN_DIR)/%,%,$(sort $(GEN_JSON)))
-JEVENTS_GEN_MANIFEST := $(OUTPUT)pmu-events/jevents-gen-files
-JEVENTS_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-src-files
-JEVENTS_EMPTY_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-empty-src-files
 
 _jevents_dry_run = $(or $(findstring n,$(firstword -$(MAKEFLAGS))),\
 			$(findstring q,$(firstword -$(MAKEFLAGS))),\
-- 
2.56.1.987.g2ec0ab4260-goog

