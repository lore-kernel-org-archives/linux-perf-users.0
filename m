Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919976;
	b=r+0eisijNMVPo8jlSxaYiR6WEGUsWCXJH0t8x1m6JwrJj0eXZV1GFwh32dydSxLj6oMi
	 eSUwMMOG3OtbghzsYDfB+Efg7g7OQ8a8o43pPjQPC27+S9WpgB6NZsSndZYgmyw7SRzRe
	 fLME/srxpwnfnWNQ4nS35ry08mBSo43mEKc5ReCwkFQQKeeql/ZL3CCZPxwxILZ924qoI
	 P0AMwUkCzu3Z3K/pH+maGWNuwOOKAV6bU7AYAe8nT/VK540T2udaD6NOWxw2e8fU+12qB
	 I+Y3NijdaeBQuxX/34DJRtirzBj7A91zBCxnxTSyqluJlwC/a74yXjRboY8LzNLKb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/A30b0d9XxBbyG81iIIyMgG9Kf8/8NbJjzSVHe0wwpY=;
	b=vHxA3bkujsOCRHllvgMjns6DxfU1s5lxBI/FEhD66qSJ6VnwguV6uGHSmFtBIRsd53De
	 zVTa+6evw886zuyrBcrcAgGGSgrPbPsysqi3+wCLwQv0m2LOcpqxGD5P9H+/rrrM6rjIi
	 ry1t5lDr4TVqKrGMbeaRuK2puqDmj+fWYJY+Ej+uaNdJG44ZYXLUfJ+DMLlxh5hDLnNNe
	 p6HWI0h6Prc2YdjhZSZDRukjBuTAYDQgfGEexnS2c8e5HxA1f0Tm30ytx2cgdkHTWys6X
	 8xi+5mMzhm5Fl3V5rFa8AKY5JBc3z1f3RRhkWTh2SflpItZfq6swQVvNqlwoATt3MDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tXxYZY2A;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DDF606A6AA
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03DDF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tXxYZY2A
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1512534f8f.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919974; x=1797524774; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/A30b0d9XxBbyG81iIIyMgG9Kf8/8NbJjzSVHe0wwpY=;
        b=tXxYZY2AuTn3diqK38jLUzf+rxvJK2aPo3ajs3dYkaT6/7GbFNzqf225mUoilNhFLu
         CUKJRnBdavHDYwv67r0fcC0B9XGTcU4tBNvgYjQKVDAP8OwggIC7KKqm+uEfK7Yfutqn
         Ylxf4V8EisQZh7FI0PPNqpakbiQp0J+xIi/jORCxzzAUMVQ1bWQcqOBw/LiyxeyUN+sO
         piIAzcTuZhbQ17Dvf9U/J0/eXksCbLtr8uQxpH9hFG1gwjz1eWo7vcKKg7LQozFRRaPx
         9Pel2y9T5eoqwv6T74vwF1Uqbp/qqrRkEB8pjioIevmCApE/67Yt/HW0h8MWWiHroB9F
         NOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919974; x=1797524774;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/A30b0d9XxBbyG81iIIyMgG9Kf8/8NbJjzSVHe0wwpY=;
        b=n64jIDqobgvGudPauYdQj7SMBs6HyXo6/LqOFRy84Ws4YEGvtTLNSwbYAdVm2R/qkG
         SWLATHpT2ypoOmDeVL5wxdFHdTaZy1qBdZ0hNjCYe0Jfp6d3DzesK8i73aC2ODAtMPaM
         V5ygr+AqWryKvSSJ4ZDb3ENoTwMYYM3IrlV9WVCBy9Y5SQz3uTY25oJwe49VH5p6b2XX
         PrvewAiMrpnVnNgA+4PzQXRDBRZ+BEOi0iObhm0WM3kEpSXxTGx2kcJDzeiNPzr93ZEg
         oeyJrh/+RXRp4DbLsrFL5K3pB9KEjYryZgG4bMrYDvDp6u2NJBgZmY/KbbLdfUNYQw8G
         eF8g==
X-Gm-Message-State: AB4q+uEbzv86N4cKLeaV9rKMrDj9A3DbYMmWvE6RPBMDVNliXXHKv2JZ
	/lWKwvZNijFPLPz/V6lqquxO43+3+PXizpnhaKTuwhlgcSXGSZ+fuMI/vvC+gafjCRI=
X-Gm-Gg: AZFdTZdynvgJQYQCEgbqLrJ9jg6BZBcMPb1t36pq7Cvl/UwOjdaXT9eSEkWV3RKlkPS
	lZMS23uzMmqhp1lP07OJSksGRWp5K3VWw4AfF/Slnrv43ni/VSOcmN4LfIC11pcQGmScyq2pfZv
	mQEbzlHPi3UhfmYu4wtpHPBcQS2PshaqFY2MSncmiqRSnaGEWzuyJw4UMzANwBVta2tAxNScaF+
	ZTf5x98xsNODdpjiAQCeHr64VGeRCJK+uILcEZ4l6xGiwobTRJhNvwGr2Iw9kNbLfaKfiy8YDOl
	SL5FAjR2KJ0RN0MrW54HbHo4iBwv7loo5SYRlemTbQZ7/GLrv9NZzytBtxwFg+zfS4shuXdBqg0
	zykpvcPuvdsOXFW0vrMAJw2XAeyQ6lW+kN/18K2o54Q+sEU2aXXtPJ7VeeLVZU886yfjUylnThQ
	IcyI9YAMHC5cf9m6j0/RbkLY18/V1im8Uj3Q+zb4BrKOyugLxJGd0kqUYczcb+DBYeuStGwKGdn
	/qDPrafN00B2gpEgFblXecItVrNs7zsxjHq0fXFGWItVN32WhIAWyyV+Ef7NIztzQXFvW+S+6cv
	FdUNlXWPA1Rc9Mrof4fZk7TdqW3mm2LT
X-Received: by 2002:a05:6000:186e:b0:4a5:1789:90fe with SMTP id ffacd0b85a97d-4e046701b3bmr11750931f8f.32.1796919974282;
        Thu, 10 Dec 2026 08:26:14 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:36 +0000
Subject: [PATCH v2 16/35] perf cs-etm: Use time from Perf samples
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
Message-Id: <20261210-james-coresight-jit-v2-16-981dc795deb0@linaro.org>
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

The time from the AUX record that's associated with a chunk of data can
be used as a time for the generated samples when there is no virtual
trace timestamp. This replaces 'latest_kernel_timestamp'.

Invert 'timeless_decoding' to 'has_timestamps' so that it's easier to
use and initialize it and 'has_virtual_ts' taking --itrace=Z into
account. That way the same codepaths can treat the trace as if it didn't
have timestamps, even if they exist in the trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/auxtrace.h                      |   2 +
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  15 +--
 tools/perf/util/cs-etm.c                        | 170 +++++++++++++-----------
 tools/perf/util/cs-etm.h                        |   2 +-
 4 files changed, 106 insertions(+), 83 deletions(-)

diff --git a/tools/perf/util/auxtrace.h b/tools/perf/util/auxtrace.h
index 980acb2dc687..c0f971b09b24 100644
--- a/tools/perf/util/auxtrace.h
+++ b/tools/perf/util/auxtrace.h
@@ -248,6 +248,7 @@ struct auxtrace {
  * @buffer_nr: used to number each buffer
  * @use_size: implementation actually only uses this number of bytes
  * @use_data: implementation actually only uses data starting at this address
+ * @time: PERF_SAMPLE_TIME associated with the trace
  */
 struct auxtrace_buffer {
 	struct list_head	list;
@@ -266,6 +267,7 @@ struct auxtrace_buffer {
 	u64			buffer_nr;
 	size_t			use_size;
 	void			*use_data;
+	u64			time;
 };
 
 /**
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
index 18e6b8748d08..ba5cd047eddd 100644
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
@@ -3081,7 +3098,7 @@ static int cs_etm__process_event(struct perf_session *session,
 		 * for flush so that events from different threads are interleaved
 		 * properly.
 		 */
-		if (etm->per_thread_decoding && etm->timeless_decoding)
+		if (etm->per_thread_decoding && !etm->has_timestamps)
 			return cs_etm__process_timeless_queues(etm,
 							       event->fork.tid);
 		break;
@@ -3095,15 +3112,6 @@ static int cs_etm__process_event(struct perf_session *session,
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
@@ -3141,23 +3149,6 @@ static int cs_etm__process_auxtrace_event(struct perf_session *session,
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
@@ -3306,6 +3297,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		/* Old per-thread files have no CPU (before v6.4) */
 		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
 		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
+		struct auxtrace_buffer *buffer = NULL;
 
 		if (!etmq)
 			return -EINVAL;
@@ -3325,10 +3317,16 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
 			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
-						 file_offset, NULL);
+						 file_offset, &buffer);
 		if (err)
 			return err;
 
+		/* Not queued because the CPU was filtered out with -C */
+		if (!buffer)
+			return 0;
+
+		buffer->time = sample->time;
+
 		format = (aux_event->flags & PERF_AUX_FLAG_CORESIGHT_FORMAT_RAW) ?
 				UNFORMATTED : FORMATTED;
 		if (etmq->format != UNSET && format != etmq->format) {
@@ -3587,6 +3585,51 @@ static int cs_etm__create_decoders(struct cs_etm_auxtrace *etm)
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
@@ -3752,29 +3795,8 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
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

