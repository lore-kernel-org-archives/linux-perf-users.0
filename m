Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523132;
	b=RqSHX1AlT53qZDYYgf4I1mxyIVP4HICoII9dxI8/nVhSijYrwEPJ+ps8dK2FOOgR+RDm
	 dcKgPD0nJOaZOjwlb2hJs7Szp1o7ruC62C6eGLhFY2sVAqZDhCqJah0WRNOuGCHCjCDbs
	 g5R+PWVrAV+G2jE1Gnt77uSgG2vnPkQSMaSx+g/NxMFsjP2moa9w6RskwbFGb7Dt47TuL
	 MgMSw/rCJNI4sLURf/Wn85ICyRvxiX0RdkHQs7touJ5We/o7i8x/V7PKakArDwsY6QXoP
	 2DSCfj6PBv3lTMfs7Q+BGJEq4m5OTKIISemjd1e+jigzHOBjLm4he5wF0kVljgTbgDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y8FiCE+hlR1UWNL5HM0m4z49XRvtF2KXCYvhqNQL0uI=;
	b=28NqdIzBrDAlMgoErOd3UtHLn7dh4Nshvz4RqXoWOqZ+dXfcgr/y2ZcZFm9zOks8swA2
	 5X6lyFfL/5kNvlXIURPxsGNQdxuhwCTZRfX261b2z0MWo9jKJEBuaDt/NkdgXsoqmpZEU
	 2snvvuU1ZtF30nT8kSZ+1d7ke6f8Rf1AlTG0uBXf88e1UvXcWll+oFzdH9cKSPi3Yxchq
	 i3EkhSxsIpHgLULS3ZpSmDd8DMjWdFb97r6Ypeu2bqngo061oO0HPRoZ42B5RH0jHErSN
	 Up8dCBEjbtuhsrVzilyTkY0zwjbcoXlOnqYhWSkEgEVxzNYFRiOoaBSM9Ui8adwSy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="J0Vgx/CB";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C04606A335
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C04606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J0Vgx/CB
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso6818044eec.1
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523131; x=1797127931; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y8FiCE+hlR1UWNL5HM0m4z49XRvtF2KXCYvhqNQL0uI=;
        b=J0Vgx/CBGbgOxd/S6Ay+Sm95pTV9Vb9Tr9+0QGgztLnE9qUvNXj84oDYbBDfOzVBDm
         LZYNyThOsTvUM9VBAXfjVX7IUk2jeIUVo7JucowAVlbtTq24Ol+kxtd9vhfxq8+9xTMH
         Zr2wHpF7uvEOs4ojpTDIztnfWIP6Cj0YVz/tcr7bDSY5VLWJHCnSZl8wBuMSy0dK2F+t
         4Mh+AjPiSGhzWyljjBZXLtgoXMr+eevp+jJLjBd6iPbjP9BuLfOLALlFamDwpt9KBtbP
         wkII/X/ztN2uo3nu7XfXu1VQIN1gAfana6m5gobAydaC6ktvlBk1SsI4qCVNjaHDRRdt
         K64A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523131; x=1797127931;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y8FiCE+hlR1UWNL5HM0m4z49XRvtF2KXCYvhqNQL0uI=;
        b=F+cmtIK1WEopl/bTEtO4g0RKvu2/jczafYoCnX0dKZ+O2M4sl/TiHW09Io4fDvZWLi
         i7Sk107uYcYSuGiFXSdl8vcauNEa8EQvOhPvj7ayH/zB/XwipSnktvRSBtHzW+Wqe4bD
         QXaqqqCZ0NtQY8PqZjatPwafnmYYvoP848+G96TOmyIrWHOeZbT1PVUn1YWVJ/DY41Bf
         a1gyre6Y5UNMkMz3qDIHm46Hcnvb0Fr37/KGWUcoSq6pGeIFI4MznaIym/4MpunHpnpf
         BFdVjDmuguc+CPjH21bgM5RuoJ4tsbjRE0DDslEAH5v6jkazCg1ObTB0s2z2t2O3JQ23
         LJ5g==
X-Forwarded-Encrypted: i=1; AL+hErF8ZEmKjjPQzFCv/SE8UPc8NmB+8UMpVz4ffXQY+hIRAaUH+jj9561X/dyLKqoVjagyWdU694QpsrjSwuT+cqN2@vger.kernel.org
X-Gm-Message-State: AB4q+uEiBn6ZfZH/PL1gWr13B1j63WAjuKZz/Afre6tLVM0o+133cFFh
	5XN5+XQzfVWZ2EE5d9X3LNWpRYbeFKqvxUk5hKF/7k0wWt6tIYZmYX1lPT5IIiZKy70sh7Cq2Yn
	E5GjGT97STw==
X-Received: from dycnh21.prod.google.com ([2002:a05:7300:ce95:b0:387:f63:1a9e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8959:10b0:386:cedf:5e51
 with SMTP id 5a478bee46e88-3875215c528mr6444770eec.26.1796523130647; Sat, 05
 Dec 2026 18:12:10 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:44 -0800
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206021147.3036701-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206021147.3036701-6-irogers@google.com>
Subject: [PATCH 5/8] perf build: Batch metric JSON generation in pmu-events/Build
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

On a local build, all 136 generated JSON files are produced in ~0.5 s
wall time (87 ms AMD, 121 ms ARM64, 503 ms Intel in parallel) with
byte-for-byte identical output.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/Build | 51 +++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 22e4db88272f..c0f6855a17c9 100644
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
@@ -94,59 +98,65 @@ $(LEGACY_CACHE_JSON): $(LEGACY_CACHE_PY)
 	$(call rule_mkdir)
 	$(Q)$(call echo-cmd,gen)$(PYTHON) $(LEGACY_CACHE_PY) > $@
 
-# Python to generate architectural metrics
+# Python to generate architectural metrics (batched per generator so each
+# script parses architecture-wide event JSONs once and writes both
+# extra-metrics.json and extra-metricgroups.json for every model).
 GEN_METRIC_DEPS := pmu-events/metric.py pmu-events/common_metrics.py
-# Functions to extract the model from an extra-metrics.json or extra-metricgroups.json path.
-model_name = $(notdir $(patsubst %/,%,$(dir $(1))))
-vendor_name = $(notdir $(patsubst %/,%,$(dir $(patsubst %/,%,$(dir $(1))))))
 JEVENTS_AWK := $(or $(AWK),awk)
 
 ifeq ($(JEVENTS_ARCH),$(filter $(JEVENTS_ARCH),x86 all))
 X86_MODELS := $(shell $(JEVENTS_AWK) -F, 'NR > 1 && $$0 !~ /^#/ && NF >= 3 { print $$3 }' $(SRC_DIR)/x86/mapfile.csv | sort -u)
+SRC_X86_JSON := $(filter $(SRC_DIR)/x86/%,$(SRC_JSON))
 
 # Generate AMD Json
 ZENS := $(filter amdzen%,$(X86_MODELS))
+SRC_ZEN_JSON := $(foreach x,$(ZENS),$(filter $(SRC_DIR)/x86/$(x)/%,$(SRC_X86_JSON))) $(SRC_DIR)/x86/mapfile.csv
 ZEN_METRICS := $(foreach x,$(ZENS),$(GEN_DIR)/x86/$(x)/extra-metrics.json)
 ZEN_METRICGROUPS := $(foreach x,$(ZENS),$(GEN_DIR)/x86/$(x)/extra-metricgroups.json)
 GEN_JSON += $(ZEN_METRICS) $(ZEN_METRICGROUPS)
+ZEN_METRICS_STAMP := $(GEN_DIR)/x86/amd-metrics.stamp
 
-$(ZEN_METRICS): pmu-events/amd_metrics.py $(GEN_METRIC_DEPS)
+$(ZEN_METRICS_STAMP): pmu-events/amd_metrics.py $(GEN_METRIC_DEPS) $(SRC_ZEN_JSON) $(JEVENTS_SRC_MANIFEST)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)$(PYTHON) $< --output-dir $(GEN_DIR) \
+		$(subst $(space),$(comma),$(strip $(ZENS))) $(SRC_DIR) && touch $@
 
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
 
-$(INTEL_METRICS): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS)
+$(INTEL_METRICS_STAMP): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS) $(SRC_INTEL_JSON) $(JEVENTS_SRC_MANIFEST)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)$(PYTHON) $< --output-dir $(GEN_DIR) \
+		$(subst $(space),$(comma),$(strip $(INTELS))) $(SRC_DIR) && touch $@
 
-$(INTEL_METRICGROUPS): pmu-events/intel_metrics.py $(GEN_METRIC_DEPS)
-	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< -metricgroups $(call model_name,$@) $(SRC_DIR) > $@
+$(INTEL_METRICS) $(INTEL_METRICGROUPS): $(INTEL_METRICS_STAMP)
+	@:
 endif
 
 ifeq ($(JEVENTS_ARCH),$(filter $(JEVENTS_ARCH),arm64 all))
 # Generate ARM Json
 ARMS := $(shell $(JEVENTS_AWK) -F, 'NR > 1 && $$0 !~ /^#/ && NF >= 3 && $$3 ~ /^arm\// { print $$3 }' $(SRC_DIR)/arm64/mapfile.csv | sort -u)
+SRC_ARM_JSON := $(filter $(SRC_DIR)/arm64/arm/%,$(SRC_JSON)) $(SRC_DIR)/arm64/mapfile.csv
 ARM_METRICS := $(foreach x,$(ARMS),$(GEN_DIR)/arm64/$(x)/extra-metrics.json)
 ARM_METRICGROUPS := $(foreach x,$(ARMS),$(GEN_DIR)/arm64/$(x)/extra-metricgroups.json)
 GEN_JSON += $(ARM_METRICS) $(ARM_METRICGROUPS)
+ARM_METRICS_STAMP := $(GEN_DIR)/arm64/arm64-metrics.stamp
 
-$(ARM_METRICS): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS)
+$(ARM_METRICS_STAMP): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS) $(SRC_ARM_JSON) $(JEVENTS_SRC_MANIFEST)
 	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< $(call vendor_name,$@) $(call model_name,$@) $(SRC_DIR) > $@
+	$(Q)$(call echo-cmd,gen)$(PYTHON) $< --output-dir $(GEN_DIR) arm \
+		$(subst $(space),$(comma),$(strip $(notdir $(ARMS)))) $(SRC_DIR) && touch $@
 
-$(ARM_METRICGROUPS): pmu-events/arm64_metrics.py $(GEN_METRIC_DEPS)
-	$(call rule_mkdir)
-	$(Q)$(call echo-cmd,gen)$(PYTHON) $< -metricgroups $(call vendor_name,$@) $(call model_name,$@) $(SRC_DIR) > $@
+$(ARM_METRICS) $(ARM_METRICGROUPS): $(ARM_METRICS_STAMP)
+	@:
 endif
 
 # Track input file lists via write-if-changed manifests using GNU Make's
@@ -164,9 +174,6 @@ $(PMU_EVENTS_OUT_DIR):
 	$(Q)mkdir -p $@
 
 GEN_JSON_REL := $(patsubst $(GEN_DIR)/%,%,$(sort $(GEN_JSON)))
-JEVENTS_GEN_MANIFEST := $(OUTPUT)pmu-events/jevents-gen-files
-JEVENTS_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-src-files
-JEVENTS_EMPTY_SRC_MANIFEST := $(OUTPUT)pmu-events/jevents-empty-src-files
 
 $(JEVENTS_GEN_MANIFEST): FORCE | $(PMU_EVENTS_OUT_DIR)
 	$(if $(findstring n,$(firstword -$(MAKEFLAGS))),,$(file > $@.tmp,$(subst $(space),$(_jevents_nl),$(strip $(GEN_JSON_REL)))))@if cmp -s $@.tmp $@ 2>/dev/null; then \
-- 
2.56.1.915.g69d5ec7298-goog

