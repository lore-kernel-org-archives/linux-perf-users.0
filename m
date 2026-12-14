Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268737;
	b=kKlorHf+Z26SK52jddgCIjjWKPvWmvB8csl+pOHhrRCMu3zXSErb7MDMmtQX4rhBbLnc
	 AsSClSK4fZLYO+HAIgv7WItGh+rYqNn4V0v8rIN3he01ubGuhqw7C61Fj/mdOtQyp/c3H
	 CzcnRqFZP9XQJxi1SUhLHOUka6/8BeYc+ZNMUAOeGiD6L0pJ5Debo3VIYNvnGwnEfK7B1
	 eUgpjd7MZTCyvFSEaoAVJJ8pqalFS165b6UrlUxsbOO6ERuw060kZJvbAOrTll5Z+L+3E
	 thxC9RcflV87fGgOSc79XBrFvDkx0OTtTBXDHPsbBnjf0j6YgMq0bxPF+BGJTPb/5hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
	b=c7AZ62PsEcu/7QyQqrMoRkITwOBc9Ah9WTR0Dal99qOKz4jCuPl2Y8V5ugoMW0Ji1sJT
	 FDXeKiSlXFr9ZMdTjXw7FZ6g/pKkJc5TusYQq81in/yyfnPvvWvxFzKEh864X2NAdObJI
	 safd7D7EHA/jVGZtjd4Qn/4PkIc7chS5q9IjkJwprHM4prmZT0avUGjk1207Qe8di48Ev
	 eWv/vaRCc/JPKQnof2NfyU4mLCoy+QW9qxX08Y8xWlI162xZdxlme1eKzn9oTPIZTzvtS
	 oPfr+2K/sCRr5qtHftuXGIbHncNd+/x2ocZOQpXtyYjzoc0gMaeIROqcWiwaBjwnWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ak1cvTuk;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A027A606A339
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A027A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ak1cvTuk
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643c9b5b74so2775772a34.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268735; x=1797873535; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=ak1cvTukIKLj77KtaAfsTBYzIbcm6hWrOX6N+21pkQJL0+6UA6d/SwtQ33Ia9R3/i0
         8tHTEYZplRHOmkT7cy4nrcoEj9j64IfjaMD6tfsL3JZdkIAozNFL1sD+O1+8TPZJ1WQ+
         q07jcOJj9EctRY8XZYtayf30HUKogvdQkOBRACJv49BxTg5WvOZbRkyhNnbirLpMxp2+
         qXdcvCyWRdHnkQBtxfPhyRoXDya/SDZd25ENqKpIqOMRM3cUTv9BSRpKX1bL24sjhJ2X
         4EiqetHvBUqCzeI242XbQIBLOQHJ+FrlfZtlaGWg8/Z4ouyarx+ISPACXUpWfiDSMlk9
         GGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268735; x=1797873535;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=n3s1p7RF/XRi/j8CLvqEbSlVtKM1HZ6J9xjSk3qUQqz+yB1x6BG0A3AUfJ5fPB8obG
         MW5KoxWmb459pcl7j2332btdLombYhBF3OT0gm3cslloFip3dZqcV7QyWf91Wx32biwQ
         +bGZiVyqwyVXmNtnRqWwUsP2UhzkUmTULkgqbuasjpSCmYJ07yheWBL6cVdZXTsD1l71
         iDnu0zpPxRmC6w8+ZbjfCI/DkjngnB2M2R5rRbqZssccu64KBWhhL2SCzbLcsmj6WAe8
         uD0FIfhidV1MSfz8nTYVdCxHOnx+F8PpEsf2gGP6I2aK3XpHr/3ieerYXdNMUlEGgtv7
         aCnA==
X-Forwarded-Encrypted: i=1; AL+hErFU24v+yYtBPSpvtMkgb3O307ejOeI5t7BbHCAZ1vgDSeyVX42+wBhFzC4Q4GacEFqYBXRIq83J7d6sdiLY88Gg@vger.kernel.org
X-Gm-Message-State: APuU4Z8EexscSHZhul98iREpMHNrUGQpdxTildy1L6pcw9EUObx2GajK
	exm6F68Roy6Ms4BoKcIapp0bl8kGgO8lGz+mJT1etkUopHoOlQ4yVax4b0xasMntErW9SXF4ZhC
	BkmLEbn0m4w==
X-Received: from oobgt6.prod.google.com ([2002:a05:6820:5606:b0:71c:6a0c:944c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f08:b0:70d:9063:1ff3
 with SMTP id 006d021491bc7-71c5f4ef229mr7044646eaf.0.1797268735486; Mon, 14
 Dec 2026 09:18:55 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:30 -0800
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214171845.152676-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214171845.152676-2-irogers@google.com>
Subject: [PATCH v3 01/16] perf pmus: Don't skip core PMUs as duplicates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_pmus__scan_skip_duplicates() skips a PMU whose name, without a
numeric suffix, matches the previous PMU's. This is intended for uncore
PMUs, such as uncore_cha_0 and uncore_cha_1, that have the same events.
The check was also applied to core PMUs, but core PMUs of heterogeneous
systems may differ only by such a suffix while having different events.
For example, ARM ACPI systems with two kinds of core name their PMUs
armv8_pmuv3_0 and armv8_pmuv3_1, and devicetree systems may name them
armv8_cortex_a53 and armv8_cortex_a57 where "a53" and "a57" are hex
suffixes. Only the first core PMU was listed by "perf list" and the
events of the other core PMUs were missing.

Before, on such a system, "perf list" and "perf list --unit=<pmu>" only
showed the events of the first core PMU, the scan having skipped the
others. After, the events of every core PMU are shown, as on Intel
hybrid systems with cpu_core and cpu_atom PMUs. Uncore PMU deduplication
is unchanged and pmu_deduped_name_len() already avoided removing the
suffix of core PMU names when printing events. Similarly avoid removing
the suffix of core PMU names in the raw event encodings that "perf list"
shows for each PMU, so that each core PMU's encoding is shown with its
own name.

Fixes: 3241d46f5f54 ("perf pmus: Sort/merge/aggregate PMUs like mrvl_ddr_pmu")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmus.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 8d3238fd23f1..03d79ec5037f 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -488,15 +488,14 @@ static struct perf_pmu *perf_pmus__scan_skip_duplicates(struct perf_pmu *pmu)
 		last_pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
 
 	if (use_core_pmus) {
-		list_for_each_entry_continue(pmu, &core_pmus, list) {
-			int pmu_name_len = pmu_name_len_no_suffix(pmu->name ?: "");
-
-			if (last_pmu_name_len == pmu_name_len &&
-			    !strncmp(last_pmu_name, pmu->name ?: "", pmu_name_len))
-				continue;
-
+		/*
+		 * Core PMUs, such as armv8_cortex_a53 and armv8_cortex_a57,
+		 * may differ only by a suffix but have different events, so
+		 * they are never duplicates.
+		 */
+		list_for_each_entry_continue(pmu, &core_pmus, list)
 			return pmu;
-		}
+
 		pmu = NULL;
 		pmu = list_prepare_entry(pmu, &other_pmus, list);
 	}
@@ -785,7 +784,9 @@ void perf_pmus__print_raw_pmu_events(const struct print_callbacks *print_cb, voi
 			.long_string = STRBUF_INIT,
 			.num_formats = 0,
 		};
-		int len = pmu_name_len_no_suffix(pmu->name);
+		/* Core PMUs aren't duplicates so keep their suffix. */
+		int len = pmu->is_core ? (int)strlen(pmu->name)
+				       : (int)pmu_name_len_no_suffix(pmu->name);
 		const char *desc = "(see 'man perf-list' or 'man perf-record' on how to encode it)";
 
 		if (!pmu->is_core)
-- 
2.56.1.987.g2ec0ab4260-goog

