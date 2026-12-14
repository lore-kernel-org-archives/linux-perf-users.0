Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260544;
	b=kJYiFhYpOsdHyeM4U7xAVTe4DPjPJsU8+d97lFTyLEVZyQFcNsC3biM7AAis5MtJLAYy
	 k9H0I3qXG7Ig1Je5IJ+5AfYoZyYN5dr5HfuvMYSfkS2OMr0zVEtQNqdF13x6bbsbsdOF4
	 kf2GyV26dCZt+ykMDRUHWzCTiwpHljXJLtkkqzkV8rQQzKiZtdT5iQHS3QBN8ERjpSymj
	 rgWKEIPUJK/j9JA9dvpNYAcMXdyrkaVDpevkXiwNBpmLSULmzQP+hx7ws0EqkjSv1ETpD
	 mCHydEax87S6aas13l1CLLTKX38A040H9t3moL9mcHVlAPUAzGc2P+Wsqhwa74leD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Rcc35Kb8ppuCtjXhGLCiOXhPxYRERmVFzQ6bfNIFP2o=;
	b=LoS+QNpH+QjIMhq+icBAk4r6UEZcFV24kkSE3KzUXxOspAFc2KlSv526UNy2X1VQJBKC
	 oHK7pVufSDgS9e9KUoEhKq+sxEV8LiWP3mhtX8W8mkcmB0VTYUWstJNRDaBcGPdgp7He2
	 lJ/7kS1QwqTZVaKsEhRwNcXyi46OSJ8BoqoXd0lPd+yvyrBgPQz2di/+JNlMHlDFXZUIM
	 Soe17d9PCJEUveyIb4ubNw4FRAndN1dGsM9NLue6308IOAc9wFNkSTEj/KWxJ9AhRSxNx
	 O3FJLis5XMvBiEMHKyonhACFmTuZ5f0v1C4u3T1pEEtEtSYX3cLiB+TMRyN+jd3y/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vVKvlG8s;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E06660A6F57
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E06660A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vVKvlG8s
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so21059635e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260542; x=1797865342; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rcc35Kb8ppuCtjXhGLCiOXhPxYRERmVFzQ6bfNIFP2o=;
        b=vVKvlG8sKTPhGW0yV6L2bvjL6pO9HsNd+qxi9xkrePRpJ6zrFHe1scf65HkUyZ8z2H
         /fAqYYsrrj8NOUJuCnfagRO6CyOwXC4XGQjGtEBq/3hzPPxckMO7plygj9SL89JmCUUT
         fvXVKmjJ5440NVnNCHXjfTee4vA1nO/AjN71S1gXCENZaJ0igt7PbuFg4h9iiSbbjL09
         kkijIEo0vYocpXUu7Az08cYZI8BATahjgIkFby918RvtD+/LGawPyonatQJVE5NvudBE
         fzjgrrPmGY5x6V6PD0Sy6GE6Z2shCXlKqLdbVvSwrmGGdLMApByHZ4eVhIkJRihLUIiY
         86Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260542; x=1797865342;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rcc35Kb8ppuCtjXhGLCiOXhPxYRERmVFzQ6bfNIFP2o=;
        b=gBEuD8nOFBsIDN5cD7OatoRJ2cww0YfpBsO/tfVNAOur/MTShxfVdG04ZoLBVWXPkF
         ji4dCqT9c28Hvkyw+d5XpxrT+w13NCNXEB6/aMqtyN9uvI44st7OsOOEoP+9H6wNeF0j
         RvDtHvXH1bqmW/eUCKM38XWI7i8jftnVeU61a3ufa+Zpo+IYNhiRpA+/rJcGAmWqGWYn
         WEdImFp4VWujFuJxh60Bx0GHtkjSLfR9Cp1Zc2FbrjbDqkzlAd/bOsap/yxJSQ50FF/a
         1zVCPhPUG1bbAtKuk+Hp9Yw34F9z3yvGWXIOKXLW9iZ73CLkHhNgMjrNtAiibjq7E3qL
         pmRA==
X-Gm-Message-State: APuU4Z/NPDqQ2WbadRyvyYfUg+ViLUewQOTdAhhTIP5rvciax9T2n5yn
	8mV81JiKQCbcij+V0m1zXIGZ5QDdlxpNmGH9tNNt3adUEsnoc4vOuDu30rwASP7vqZ68JYA9ibE
	d+1ST
X-Gm-Gg: AZFdTZcYuLs8EK6xrnOLcutl7+jPJ/poDW4Y4BckdZC3Z15YYLEQqK0FTku8DLhfg2Z
	mYMpe93T+F+ow66yYL261d2YyK1QkTovtrrvjYjMkACuOhoxeOwPMlvuXfEeh7XxNg1nQMyCIAe
	Ck0WyELlvxxYHbL3WSKmwre2S2tUyzX3a4vQxPGSrneWZ1SY5gdJu9lrR5gc1wBXsLsuej3nwey
	UlCAOHW/H+kyMWtYmcZJmMSNdLXmACIAXgg+bmtrwCk4m8omu2Q2YPUgayBBRy4h9BAe4P0xH7B
	tMSSTbzNxbgkU4KDf7FLbYcf53bqLoBCYGE+gWFL1N5IFLgD0+tiWr23zeSikTIXiVX5y8Gb7C2
	20SNko2mY7c5ZYDz5uxnVhichcsFV3gQmbdKMFX+BVwzloa+AkT1ZG5NatftqfTzWP2UDShjI7b
	TahO7obKFC2PP3zXt7w1zc8clDlI3bereUg6i5y9cwEl0hS98/VE5UGSYqEVx4+I0VQX8d46f7U
	4qawT66Nt5x3BriMLnyl0Xj93XSftBOF7i6zXK3WPSWoXMLPgDEradQnuYenKmJnaqrfenvpa7H
	hj4IIdfgg6s0ZD7iBjP46IscMEQrBh/s
X-Received: by 2002:a05:600c:4e13:b0:4bc:2633:65a7 with SMTP id 5b1f17b1804b1-4bc34d1bb3amr112382845e9.7.1797260541595;
        Mon, 14 Dec 2026 07:02:21 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:21 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:22 +0000
Subject: [PATCH v3 17/36] perf cs-etm: Use time from Perf samples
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
Message-Id: <20261214-james-coresight-jit-v3-17-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

The time from the AUX record that's associated with a chunk of data can
be used as a time for the generated samples when there is no virtual
trace timestamp. This replaces 'latest_kernel_timestamp'.

Invert 'timeless_decoding' to 'has_timestamps' so that it's easier to
use and initialize it and 'has_virtual_ts' taking --itrace=Z into
account. That way the same codepaths can treat the trace as if it didn't
have timestamps, even if they exist in the trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  15 +--
 tools/perf/util/cs-etm.c                        | 163 +++++++++++++-----------
 tools/perf/util/cs-etm.h                        |   2 +-
 3 files changed, 97 insertions(+), 83 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index f133e11ccc7b..d260d89453ef 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -292,6 +292,10 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 	u64 converted_timestamp;
 	u64 estimated_first_ts;
 
+	/* Ignore trace timestamps when unavailable or disabled by --itrace=Z. */
+	if (!cs_etm__has_timestamps(etmq))
+		return OCSD_RESP_CONT;
+
 	/* First get the packet queue for this traceID */
 	packet_queue = cs_etm__etmq_get_packet_queue(etmq, trace_chan_id);
 	if (!packet_queue)
@@ -326,10 +330,9 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 		 * underflow.
 		 */
 		packet_queue->cs_timestamp = 0;
-		if (!cs_etm__etmq_is_timeless(etmq))
-			pr_warning_once("Zero Coresight timestamp found at Idx:%" OCSD_TRC_IDX_STR
-					". Decoding may be improved by prepending 'Z' to your current --itrace arguments.\n",
-					indx);
+		pr_warning_once("Bad Coresight timestamp found at Idx:%" OCSD_TRC_IDX_STR
+				". Decode in order of trace collection by prepending 'Z' to your current --itrace arguments.\n",
+				indx);
 
 	} else if (packet_queue->instr_count / INSTR_PER_NS > converted_timestamp) {
 		/*
@@ -472,10 +475,6 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 	packet->last_instr_size = elem->last_instr_sz;
 
-	/* per-thread scenario, no need to generate a timestamp */
-	if (cs_etm__etmq_is_timeless(etmq))
-		goto out;
-
 	/*
 	 * The packet queue is full and we haven't seen a timestamp (had we
 	 * seen one the packet queue wouldn't be full).  Let the front end
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 374375b7c55a..80fcdda324a5 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -49,14 +49,8 @@ struct cs_etm_auxtrace {
 	struct perf_session *session;
 	struct perf_tsc_conversion tc;
 
-	/*
-	 * Timeless has no timestamps in the trace so overlapping mmap lookups
-	 * are less accurate but produces smaller trace data. We use context IDs
-	 * in the trace instead of matching timestamps with fork records so
-	 * they're not really needed in the general case. Overlapping mmaps
-	 * happen in cases like between a fork and an exec.
-	 */
-	bool timeless_decoding;
+	/* Trace timestamps are available and not disabled by --itrace=Z. */
+	bool has_timestamps;
 
 	/*
 	 * Per-thread ignores the trace channel ID and instead assumes that
@@ -66,12 +60,11 @@ struct cs_etm_auxtrace {
 	 */
 	bool per_thread_decoding;
 	bool snapshot_mode;
-	bool has_virtual_ts; /* Virtual/Kernel timestamps in the trace. */
+	bool has_virtual_ts; /* Trace timestamps can be used as kernel time. */
 	bool use_thread_stack;
 	bool use_callchain;
 
 	int num_cpu;
-	u64 latest_kernel_timestamp;
 	u32 auxtrace_type;
 	u32 branches_filter;
 	u64 branches_sample_type;
@@ -588,7 +581,19 @@ void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
 	etmq->pending_timestamp_chan_id = trace_chan_id;
 }
 
-static u64 cs_etm__etmq_get_timestamp(struct cs_etm_queue *etmq,
+/*
+ * Timestamp used to order sample generation between queues.
+ *
+ * This can either be a virtual or non-virtual CoreSight timestamp value, or the
+ * kernel time from the AUX record if there are no timestamps. The only
+ * requirement is that it's the same timebase between queues so comparisons
+ * work, the absolute value isn't important.
+ *
+ * This is not the same as the timestamp assigned to synthesized samples
+ * (cs_etm__resolve_sample_time()) and may be zero before a timestamp is
+ * received, at which point sample generation is still un-ordered.
+ */
+static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 				      u8 *trace_chan_id)
 {
 	struct cs_etm_packet_queue *packet_queue;
@@ -607,6 +612,13 @@ static u64 cs_etm__etmq_get_timestamp(struct cs_etm_queue *etmq,
 	/* Acknowledge pending status */
 	etmq->pending_timestamp_chan_id = 0;
 
+	/*
+	 * If there are no timestamps, use the TS from the AUX records to sort
+	 * in order of trace collection.
+	 */
+	if (!etmq->etm->has_timestamps)
+		return etmq->buffer->time;
+
 	/* See function cs_etm_decoder__do_{hard|soft}_timestamp() */
 	return packet_queue->cs_timestamp;
 }
@@ -961,7 +973,7 @@ static int cs_etm__flush_events(struct perf_session *session,
 	if (!tool->ordered_events)
 		return -EINVAL;
 
-	if (etm->timeless_decoding) {
+	if (!etm->has_timestamps) {
 		/*
 		 * Pass tid = -1 to process all queues. But likely they will have
 		 * already been processed on PERF_RECORD_EXIT anyway.
@@ -1358,7 +1370,7 @@ static int cs_etm__queue_first_cs_timestamp(struct cs_etm_auxtrace *etm,
 		 * Function cs_etm_decoder__do_{hard|soft}_timestamp() does all
 		 * the timestamp calculation for us.
 		 */
-		cs_timestamp = cs_etm__etmq_get_timestamp(etmq, &trace_chan_id);
+		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
 
 		/* We found a timestamp, no need to continue. */
 		if (cs_timestamp)
@@ -1582,9 +1594,9 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 	return 0;
 }
 
-bool cs_etm__etmq_is_timeless(struct cs_etm_queue *etmq)
+bool cs_etm__has_timestamps(struct cs_etm_queue *etmq)
 {
-	return !!etmq->etm->timeless_decoding;
+	return etmq->etm->has_timestamps;
 }
 
 static void cs_etm__copy_insn(struct cs_etm_queue *etmq,
@@ -1635,10 +1647,18 @@ static inline u64 cs_etm__resolve_sample_time(struct cs_etm_queue *etmq,
 	struct cs_etm_auxtrace *etm = etmq->etm;
 	struct cs_etm_packet_queue *packet_queue = &tidq->packet_queue;
 
-	if (!etm->timeless_decoding && etm->has_virtual_ts)
+	if (etm->has_virtual_ts)
 		return packet_queue->cs_timestamp;
-	else
-		return etm->latest_kernel_timestamp;
+
+	/*
+	 * Timestamps were disabled or no virtual TS. All samples are assigned
+	 * the kernel time from when the trace block was emitted, or 0 if the
+	 * AUX records don't have PERF_SAMPLE_TIME.
+	 */
+	if (etmq->buffer->time == (u64)-1)
+		return 0;
+
+	return etmq->buffer->time;
 }
 
 static bool cs_etm__packet_has_branch(struct cs_etm_packet *packet)
@@ -1905,10 +1925,7 @@ static int cs_etm__synth_events(struct cs_etm_auxtrace *etm,
 	attr.sample_type = evsel->core.attr.sample_type & PERF_SAMPLE_MASK;
 	attr.sample_type |= PERF_SAMPLE_IP | PERF_SAMPLE_TID |
 			    PERF_SAMPLE_PERIOD;
-	if (etm->timeless_decoding)
-		attr.sample_type &= ~(u64)PERF_SAMPLE_TIME;
-	else
-		attr.sample_type |= PERF_SAMPLE_TIME;
+	attr.sample_type |= PERF_SAMPLE_TIME;
 
 	attr.exclude_user = evsel->core.attr.exclude_user;
 	attr.exclude_kernel = evsel->core.attr.exclude_kernel;
@@ -2954,7 +2971,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 		if (ret)
 			goto out;
 
-		cs_timestamp = cs_etm__etmq_get_timestamp(etmq, &trace_chan_id);
+		cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
 
 		if (!cs_timestamp) {
 			/*
@@ -3084,7 +3101,7 @@ static int cs_etm__process_event(struct perf_session *session,
 		 * for flush so that events from different threads are interleaved
 		 * properly.
 		 */
-		if (etm->per_thread_decoding && etm->timeless_decoding)
+		if (etm->per_thread_decoding && !etm->has_timestamps)
 			return cs_etm__process_timeless_queues(etm,
 							       event->fork.tid);
 		break;
@@ -3098,15 +3115,6 @@ static int cs_etm__process_event(struct perf_session *session,
 	case PERF_RECORD_SWITCH:
 		return cs_etm__process_switch(etm, sample);
 
-	case PERF_RECORD_AUX:
-		/*
-		 * Record the latest kernel timestamp available in the header
-		 * for samples so that synthesised samples occur from this point
-		 * onwards.
-		 */
-		if (sample->time && (sample->time != (u64)-1))
-			etm->latest_kernel_timestamp = sample->time;
-		break;
 
 	default:
 		break;
@@ -3144,23 +3152,6 @@ static int cs_etm__process_auxtrace_event(struct perf_session *session,
 	return 0;
 }
 
-static void cs_etm__setup_timeless_decoding(struct cs_etm_auxtrace *etm)
-{
-	/* Take first ETM as all options will be the same for all ETMs */
-	u64 *metadata = etm->metadata[0];
-
-	/* Override timeless mode with user input from --itrace=Z */
-	if (etm->synth_opts.timeless_decoding) {
-		etm->timeless_decoding = true;
-		return;
-	}
-
-	if (metadata[CS_ETM_MAGIC] == __perf_cs_etmv3_magic)
-		etm->timeless_decoding = !(metadata[CS_ETM_ETMCR] & ETMCR_TIMESTAMP_EN);
-	else
-		etm->timeless_decoding = !(metadata[CS_ETMV4_TRCCONFIGR] & TRCCONFIGR_TS);
-}
-
 /*
  * Read a single cpu parameter block from the auxtrace_info priv block.
  *
@@ -3328,7 +3319,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
 			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
-						 file_offset, 0, NULL);
+						 file_offset, sample->time, NULL);
 		if (err)
 			return err;
 
@@ -3590,6 +3581,51 @@ static int cs_etm__create_decoders(struct cs_etm_auxtrace *etm)
 	return 0;
 }
 
+static void cs_etm__timestamp_opts_init(struct cs_etm_auxtrace *etm)
+{
+	/*
+	 * Take first ETM for has_timestamps because record options are the same
+	 * for all ETMs.
+	 */
+	u64 *metadata = etm->metadata[0];
+
+	/* Leave both timestamp flags clear with --trace=Z */
+	if (etm->synth_opts.timeless_decoding)
+		return;
+
+	if (metadata[CS_ETM_MAGIC] == __perf_cs_etmv3_magic)
+		etm->has_timestamps = metadata[CS_ETM_ETMCR] & ETMCR_TIMESTAMP_EN;
+	else
+		etm->has_timestamps = metadata[CS_ETMV4_TRCCONFIGR] & TRCCONFIGR_TS;
+
+	if (!etm->has_timestamps)
+		return;
+
+	if (etm->synth_opts.use_timestamp) {
+		/*
+		 * Prior to Armv8.4, Arm CPUs don't support FEAT_TRF feature,
+		 * therefore the decoder cannot know if the timestamp trace is
+		 * same with the kernel time.
+		 *
+		 * If a user has knowledge for the working platform they can
+		 * specify itrace option 'T' to force the decoder to use the
+		 * traced timestamp as the kernel time.
+		 */
+		etm->has_virtual_ts = true;
+	} else {
+		/* Use virtual timestamps if all ETMs report ts_source = 1 */
+		etm->has_virtual_ts = cs_etm__has_virtual_ts(etm->metadata, etm->num_cpu);
+		if (!etm->has_virtual_ts) {
+			ui__warning(
+				"Virtual timestamps are not enabled, or not supported by the traced system.\n"
+				"The time field of the samples will not be set accurately.\n"
+				"For Arm CPUs prior to Armv8.4 or without support FEAT_TRF,\n"
+				"you can specify the itrace option 'T' for timestamp decoding\n"
+				"if the Coresight timestamp on the platform is same with the kernel time.\n\n");
+		}
+	}
+}
+
 int cs_etm__process_auxtrace_info_full(union perf_event *event,
 				       struct perf_session *session)
 {
@@ -3755,29 +3791,8 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
 	etm->metadata = metadata;
 	etm->auxtrace_type = auxtrace_info->type;
 
-	if (etm->synth_opts.use_timestamp)
-		/*
-		 * Prior to Armv8.4, Arm CPUs don't support FEAT_TRF feature,
-		 * therefore the decoder cannot know if the timestamp trace is
-		 * same with the kernel time.
-		 *
-		 * If a user has knowledge for the working platform and can
-		 * specify itrace option 'T' to tell decoder to forcely use the
-		 * traced timestamp as the kernel time.
-		 */
-		etm->has_virtual_ts = true;
-	else
-		/* Use virtual timestamps if all ETMs report ts_source = 1 */
-		etm->has_virtual_ts = cs_etm__has_virtual_ts(metadata, num_cpu);
-
-	if (!etm->has_virtual_ts)
-		ui__warning("Virtual timestamps are not enabled, or not supported by the traced system.\n"
-			    "The time field of the samples will not be set accurately.\n"
-			    "For Arm CPUs prior to Armv8.4 or without support FEAT_TRF,\n"
-			    "you can specify the itrace option 'T' for timestamp decoding\n"
-			    "if the Coresight timestamp on the platform is same with the kernel time.\n\n");
-
-	cs_etm__setup_timeless_decoding(etm);
+	/* Set etm->has_timestamps and etm->has_virtual_ts */
+	cs_etm__timestamp_opts_init(etm);
 
 	etm->tc.time_shift = tc->time_shift;
 	etm->tc.time_mult = tc->time_mult;
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index bf0e0f5a9711..9e842f1be9fc 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -269,7 +269,7 @@ enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
 int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 				       u8 trace_chan_id, ocsd_ex_level el,
 				       pid_t tid);
-bool cs_etm__etmq_is_timeless(struct cs_etm_queue *etmq);
+bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
 					      u8 trace_chan_id);
 struct cs_etm_packet_queue

-- 
2.43.0

