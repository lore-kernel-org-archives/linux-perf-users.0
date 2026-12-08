Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763106;
	b=alN8Z9CmiWg1FT7lE9nb63n8GVd0YGnX+8p/0/tNXaPt8MuIqxjkRJN2uCmlbi/IYSh9
	 v0xXE5T1djshAryx15aE5yUYB7EnqtMa3yOm5QtgpmKn31j6Mu1zRjq8zhX5U7kEsTV+3
	 F1kHcPbrMQhcUjueeUhG6KexAOOf93lSMzCCYQspDVls2PIkkZufG+p5aO9RZgevZdsQv
	 +6JV3zQG6FGV8q6DLYD5bSatG+4+zamo4CwIFJT2tIhn2WQtZuIYYW/R1x2dTGAJi+nB3
	 9OUf8HSpTyYaOHPPbXoh/gA3rRNB3piyrQdkI9VzwHpC/Pa7BVqMaO5Tqsbs+rgyUTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
	b=gWfIY+wsCSCNHK++X9uGAW23uB/RaUrlQIViQRz8KXNK8WcU2uUZQr2UQ3NeTSCoXNXd
	 64/eGSHWTTnaHHSunJqc6oWrNvbuvDXM30nXP3P66XxIroYBhLBDY0zK1T4qTJVIDPJmD
	 KVT1FjFqGakdRK/pJ0uOdAZ/jOzYfaOY1W3u3xQOZR6hHXkpLyLwMmQDZqjknORtAnwkb
	 crO0pmSZnksl5Yf65r5T5s8IKP+yqSDDtPmmGje0dY8B+tpHniAqMuVtppkLxuUw518KW
	 abhvH9W4dK1ciByWrh7R+1D2OXShD5/edes+BT02euJ5zPhGwdncTleYiXtSOzjby1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLQJxB6U;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B63606A335
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B63606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLQJxB6U
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso333095eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763105; x=1797367905; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
        b=cLQJxB6U/5hzrZfFerzMyCrjprFeyrUlR5xSNCN0y7NkuM4S+T0/Te6fzJHh8LvyFE
         S9HIimHce2kuvwM5f6GsA+kGWxeAocMO31KYx38qrQyzepxLxBln93M4W/Ej0C8WxJ8x
         UyHgQ9D33GaS40xEp0n7VzH/8Mvf0ym+UsJm0Ri+f1e2lvQHguDWjTvCvY+j/b5RgDgU
         X8ynSrvWxms1CI4DfDV2gPR2tuQGva9AR28nZflf1G/MGu+v+Y6fLaM9JD0mQvPi4MqI
         nD1v0CDrhDXdROBtUFQaMQtZMoN2t4wyWUPrqSIXs71TWMGDRxK33FzUA1HbwXANui5k
         cgWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763105; x=1797367905;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lR5SU3hU+zDeo/5J3CB2q2uFXzPWNT3xExD0hMIKoJA=;
        b=AwNgXmQiZZIuIpn+Tf0w/JSiBTEXQx9izzS1fHDjUFuOXO52Tud7vEydJjK8ixd8xV
         tIMSDBOuHGjq8+48NNdqsoCD7C77yDtOP6z4M8oUVfR5r0BH1v9Ex68Edjm7fSLCNJ9i
         m25AFC/ac+JwiSfwylXtJUgQgXHMQLvPjEEmn3qxWz0HHp0SXu7N584vHtnWk96SWlVi
         wJfkoiW4DArMPhu7zDqalBOl7kKOfmw4CZ3Rn5DyXMOSGWtEPU6j7pbO04VllTkb4O7c
         Pq4FGc7BXNA+ObZUYCPPgtu/qaQDKxhUubzVAAdKvWovmqsfCy96mR+EP31h7MB4hTlO
         UKFA==
X-Forwarded-Encrypted: i=1; AL+hErH7/Zidv27KLEsx/WJnbtlyNB0rTbZVQYIXNUVk3qKMiqojEc2mr5Kd1aGgPAIfLFG3lf+8o8RxXROWdjaNxyj8@vger.kernel.org
X-Gm-Message-State: APuU4Z/7QBi8bDq5p4or783AzPSJRlHTAv44syZuzSuGVKt9poLiTAkk
	rNq3dfixZcqpkXl0TwuHF+tj6E51M23uzKWIjdwhvC1hqQUm28GiUixv3x//m5vjRXeymXBVdUT
	HTNqDQz+VuA==
X-Received: from dlbrc10.prod.google.com ([2002:a05:7022:ea8a:b0:1b2:6421:f4fb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4653:b0:143:2719:f800
 with SMTP id a92af1059eb24-1b5fe8d489emr254861c88.40.1796763104797; Tue, 08
 Dec 2026 12:51:44 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:57 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-9-irogers@google.com>
Subject: [PATCH v3 08/11] perf build: Batch metric JSON generation in pmu-events/Build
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

