Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292073;
	b=SoPcD6sv8cPXZKcNQtto1iHQD56ve0ShUTbchhJ9NyKIXZmuIpfZMmy/G5uE/JgZo3gK
	 PNLbWbVXVQ0jpi1mKShgsUkKhIeIrrdH2zeH5ooSjCgit8uLBdGV+5a3PrVGWBzZJs/2T
	 2JM0qeu8hkkyNdorDbYtuN1OSyd62PgpaCfB3Om2W7nypBaiewr/FLuEi/Fe9w1CfDWyL
	 2vdTf21fPofwJofVJ+uzHlf5btfGkOKDqHH6KeOwNZl9TMFhsjhZCxIWijTJjEmxGh4F9
	 oAKvCN+v0fbWwsqEDYpIcOhlJZ/vs2kmewT5ZS5PH9YLV1UgXT2dUfGbravv2n1mXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
	b=OMOal7cI1Kp2pp3CygNAxyrRSctX++Z4+HHyiD8qtf/9h7iIO9ZFxvjiGYYAnqvmvsCP
	 olWapo7lx7yD88vcGLvtbkxzfPh8HpjIVzBWfrBeiyqg3378mi0F1n212t8a2ERMrxxdI
	 h3zD16C17329ggF36VEuclhllJvu9YHWBnfxSH9ERos8leneXOrIXsfmJ1s9uWKAegZD9
	 T3Eh9hBMg6JvnaqcyAszubHsl+jiECr9S2SEpSrLORyRwNYWEoxEWAZejZFfgyboRPngm
	 8DMJua5Gk28n6ttmxfbrT4NTyhktig41ZYbPt2XoUKxTWVRofbImClro63Bwf+Qli2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PESZ/4j5";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A83D606A338
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A83D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PESZ/4j5
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab8b4887d4so139760b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292072; x=1797896872; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=PESZ/4j5YDD19puYdmmqRm5PJEwcUFb9MNPsxj1AEqUUkiFvRZRfoniknF9cDAerQq
         IZ+symXAd5h6N9FjWTj22yCLuKe8yyaRGYVsPV8M0bTlCaLL7l1ULJSNt1LQqkVww+ja
         KZb94pugvKjugPenrZ+pBCt5WuzRuW3BKnFEnuPoTAZcrEkgkRea9SWjI07d7ytLajuT
         CqlHAjqEIv5FUcq7fGI8bMSrwbrt3l2W6Yagp4hv1VTNc/bTW4lKsKw+gdmGoweaLSCh
         pThR4nDwhsSu3MG2VbtQVhmHPpMYmoQhz2Ju2T7sKlPso45i1HqCecrNLz3ISwcAzQOG
         hRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292072; x=1797896872;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5UGVDRdJs4XshgsdZ21Cq7xJcL0DWzwKTa330bpoGk=;
        b=LgcHolztdTysjs5+wDvT8zmYu/NWnKNzu7CpkKnE2ywpP25Bu4mHmwm/Pm6ttcatH8
         /pZDYgkF4uW/ZfvPxNxHdOwtmLhDQMZY5WzvQX6f2xSWBfLwmBG6pG0h/HV0DXE3gGoH
         72AHn9LnpDf1xStc66rDX3xX11FEsXMKFXhnSt7N6owck4O8vDruZT8khopTiyHZKHgH
         qm4zFTN/20xTzfFtMsyh34K3vBIO3iiKykaEaOvDdWwEh8l2AkTECFVt6JOKe3WAySof
         gnwfkiobvI8RQP47EhPuKVMNzuwMnr3ZltelzJnH7wwEtQjHiIPqUpPwcjVMX2P6Ho86
         KXJA==
X-Forwarded-Encrypted: i=1; AL+hErFxeY79j07nMJQKPObIqZG6XK8OcI5mJhIwHXsAUP8LWDynGSqimvGCLEfkp0/o+A7w/CyBcSZbmWay6/WrDB/n@vger.kernel.org
X-Gm-Message-State: APuU4Z+6yvqtdFd6M2Om7hzYTgIPWYQe7hphVF216WLxC0UfefWxtsqK
	ZUIAcNRA4mpMTvPUcZ8yGXqmu+ph0y9ardWdHF5eDkxRrTlW3aKVihULuA0j4aRWFHzstetPwQ5
	7t/czalsJzA==
X-Received: from oijn3.prod.google.com ([2002:a05:6808:a03:b0:56e:1052:7268])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6712:b0:567:cbf5:bb96
 with SMTP id 5614622812f47-57fedc79041mr7793864b6e.44.1797292071882; Mon, 14
 Dec 2026 15:47:51 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:32 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-2-irogers@google.com>
Subject: [PATCH v4 01/16] perf pmus: Don't skip core PMUs as duplicates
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

