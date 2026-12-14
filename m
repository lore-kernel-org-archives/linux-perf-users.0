Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260555;
	b=IYEpiyLDBC3ck+fS40+k4ho6pNjGMqeiPg7GdP6hpO9iiM+/XOVNcmouUf7k463nSa+b
	 GtnaeSHUoO7oUBnZUgCLLUUcfSwh7pZJLMblWKZEoDsn6sZJdQH2PzeEi0Wv6M0XUtSrV
	 +ZTC4InjzAcmbmZxLI04nQ4BfSMQ2mYXtYzXWgjSQy5+2BdERbH4GuQfYhkjBe89lwx/8
	 socU29+j9TiOgQwvkp3wBgJ5MWhuurMJ4V6zTmOVhXXqGly4wQ9b7/obcnVHiNfbBGIdR
	 79tz3ZBxUTvaaWdRXZqUpgp+o0J6gqL81vTLAiGlcmENshVk5BkCNr5ENNYAvoNXZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
	b=hbeeVqv0ZiwtOvJ3+M/s4pUvfluP8AVrA4Ta4Y2MmNJ/1w77WL2L7AzsnRe4oU7KEdWY
	 fFAZgRK1R/0AEaRRhOjU24YqJEiv/iUEKk+UjqNOZ7pPa4mGCJ9u2yNKWhTyhL0FUktEn
	 eQnZDOk96JmvNuG47zGlZ3kxavd9sIQ9AW5FJpdjO+/UdUMF+55rSNBUdx6R8bulPlV2g
	 mSSfEqrKJ34UE+NclACQ0v3HIbI4kHCpaKrOaWoMCLOGfbXMC28SBgohfE8Kl2Rr+rSP0
	 SYPtUUJb+SPs7a5z+nsdJ0kDxgFNsMuZReWXsh01RYjHjIF2DfUSc29abswefRvP/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgessSOp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59331606C5D7
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59331606C5D7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgessSOp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2074075f8f.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260553; x=1797865353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
        b=UgessSOp3hxWmstSNN3IEgMKYhBgvJfjC6AaCTVtyQS6zCgZUkC5lB1fF4hSTjA74Q
         84mh/KCdBZCK3enAxpyck/bmtN39OuR6fHq+de4fw8KHNe1zreiE4EsJgfdn3+/8th/U
         //CMUKJw9ip5ti88Xe8x0Ga8uVSXIpiqVWiba+1yPW9WPKYD0cmj3sYqHzu6MZ8IyZr5
         lCG21H2auHw4sru4IGUr+ksYGj6PJPBiMcaiwIySQQ//xAFILapktdZBlDOIHThdx9MW
         dW8zKrH7WU7mGEwpNfrgholnxtBkbzkwuAAKmTZ6iX62I01j10HUyDfpajXfnajrO/lt
         lJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260553; x=1797865353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ScE1f+DbGI/goj+0zN77NLZ3/Nyw8XyNRfFPYCcyH0I=;
        b=0ieRcpTMr4q+YkpO80I35NHVGQ2r32WWkVSjxj+IIvBkch5+27WQixn6tDUnh8NHp5
         s2ljRDUM3GRoPdLb+SXOVE1VyW8pc1L7OOG+ZM5NHXlz4f3akNMqyipmx9xEmVhuVEx0
         pZ0+hr0dWL9W583D6acICDudLCaOvSjBUlit0TSMbYpNwjXbd+QO+0r3B76u4wn/d3gX
         MXqfT7FQhfanb4qBCL1xyKtJA1kTFwxwS0+AHsgqEu7z6f3xbAR9vq2QAw6r4EaNM3JV
         eBRstLOrrV7POiTVmwL2l3A85VUdRqNrsnJ3CudCkWWQ32ObYsXpk44vkFH3zMWQDe1/
         MK8g==
X-Gm-Message-State: APuU4Z+IEzBa7+a7gYtB9kkJTCFIbDCz3/O1muplKDBA5VFp2M9klXY/
	9xCiV0JRC01gDw/gwmzdRFYMvjWd/KQ3A59RNfLk19zeKBR0/upwmCrwD2f3ap9pNNUyt43RI2N
	UyqhD
X-Gm-Gg: AZFdTZfe+ao7Ym3LOTMFpVsSD7YNEXKKF8P7ekJ0CcQ716AyiTftKdbTEHZCNQd1mHv
	nkO07Ls4DYPepUjCCHsEMVVTgv2r0jX4H2OZkHOdkOabl1tclRKQP+y6CnZs3qApD6pVEtscMDM
	Jo88bF7a9sFabdZzjVBnnNbJseVu3LnoHPFds8WPJbIS5E6qonFJIHt94RfAAESRLDUZzIecw71
	iqtjX++pXFdaHPpJgYGoDMNB553tm+7sfkOBH5fbekedfyFXh910186+ZXJD+em8HVVNYJt8OUT
	uYJx7HYECYOzrccjpPWPFSiJ46BauI55Y5D9AvAiOQ3IWnHR+7yqg82xoR+8j5DevrAeQrOf8d2
	sPqhqXhzoaZC3yZh57P4bMrhIVUK86/Rms+cQkxkzuAH4fK6CJOY30OxF5Rkjle4k7Bt6HdWD81
	AeWhxDEnciB+70atTHvWJmD/bWAtcHHwn5MF2wEqfDN2JOqyE/i+OVl4rDHu6pGY/aq3c1c2P47
	vSmdt1nLy+ML4CNFIBev7wT3+AI15TwZf50R8GffFYfmGi6m30HxpXLSjaliufcsjy5Y7dFMzEi
	RdIGugh5Nlxk+tK+5Da4UW+cm98/klT2dg==
X-Received: by 2002:a05:600c:6383:b0:4bc:8888:bf01 with SMTP id 5b1f17b1804b1-4bc88d50b40mr79230645e9.20.1797260552660;
        Mon, 14 Dec 2026 07:02:32 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:32 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:31 +0000
Subject: [PATCH v3 26/36] perf cs-etm: Share the thread ctxt between
 frontend and backend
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
Message-Id: <20261214-james-coresight-jit-v3-26-ded477841da5@linaro.org>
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

The decoder stops at every context packet and resumes only after the
frontend has processed it, so now we only need to keep track of a single
thread context.

The thread gets updated when the frontend processes a context packet.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  4 --
 tools/perf/util/cs-etm.c                        | 73 +++++++------------------
 tools/perf/util/cs-etm.h                        | 10 +---
 3 files changed, 22 insertions(+), 65 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index 2cf6ed7b1544..bebde99f740a 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -466,10 +466,6 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 		break;
 	}
 
-	if (cs_etm__etmq_update_decode_context(etmq, trace_chan_id,
-				elem->context.exception_level, tid))
-		return OCSD_RESP_FATAL_SYS_ERR;
-
 	ret = cs_etm_decoder__buffer_packet(etmq, tidc, elem,
 					    trace_chan_id, CS_ETM_CONTEXT);
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 217c59ebf69c..f850e005402d 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -602,11 +602,9 @@ static int cs_etm__init_traceid_ctxt(struct cs_etm_queue *etmq,
 	queue = &etmq->etm->queues.queue_array[etmq->queue_nr];
 	tidc->trace_chan_id = trace_chan_id;
 	tidc->decode_el = ocsd_EL_unknown;
-	tidc->frontend_thread = machine__findnew_thread(&etm->session->machines.host, -1,
+	tidc->thread = machine__findnew_thread(&etm->session->machines.host, -1,
 					       queue->tid);
-	tidc->decode_thread = machine__findnew_thread(&etm->session->machines.host, -1,
-					       queue->tid);
-	if (!tidc->frontend_thread || !tidc->decode_thread)
+	if (!tidc->thread)
 		goto out;
 
 	tidc->packet = zalloc(sizeof(struct cs_etm_packet));
@@ -650,8 +648,7 @@ static int cs_etm__init_traceid_ctxt(struct cs_etm_queue *etmq,
 	zfree(&tidc->prev_packet);
 	zfree(&tidc->packet);
 out:
-	thread__zput(tidc->frontend_thread);
-	thread__zput(tidc->decode_thread);
+	thread__zput(tidc->thread);
 	return rc;
 }
 
@@ -906,8 +903,7 @@ static void cs_etm__free_traceid_ctxts(struct cs_etm_queue *etmq)
 
 		/* Free this decode context from the array */
 		tidc = etmq->traceid_ctxts[idx];
-		thread__zput(tidc->frontend_thread);
-		thread__zput(tidc->decode_thread);
+		thread__zput(tidc->thread);
 		zfree(&tidc->event_buf);
 		zfree(&tidc->callchain);
 		zfree(&tidc->last_branch);
@@ -1166,7 +1162,7 @@ static int cs_etm__frontend_mem_access(struct cs_etm_queue *etmq,
 				       u64 address, size_t size, u8 *buffer)
 {
 	if (__cs_etm__mem_access(etmq, address, size, buffer, 0, packet->el,
-				 tidc->frontend_thread) != size)
+				 tidc->thread) != size)
 		return -EIO;
 
 	return 0;
@@ -1184,7 +1180,7 @@ static u32 cs_etm__decoder_mem_access(struct cs_etm_queue *etmq, u8 trace_chan_i
 
 	return __cs_etm__mem_access(etmq, address, size, buffer,
 				    mem_space, tidc->decode_el,
-				    tidc->decode_thread);
+				    tidc->thread);
 }
 
 static struct cs_etm_queue *cs_etm__alloc_queue(void)
@@ -1443,30 +1439,6 @@ static int cs_etm__etmq_update_thread(struct cs_etm_queue *etmq,
 	return 0;
 }
 
-/*
- * Set the thread and EL of the decode context which is ahead in time of the
- * frontend context.
- */
-int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
-				       u8 trace_chan_id,
-				       ocsd_ex_level el, pid_t tid)
-{
-	struct cs_etm_traceid_ctxt *tidc;
-	int ret;
-
-	tidc = cs_etm__etmq_get_traceid_ctxt(etmq, trace_chan_id);
-	if (!tidc)
-		return -EINVAL;
-
-	ret = cs_etm__etmq_update_thread(etmq, el, tid,
-					 &tidc->decode_thread);
-	if (ret)
-		return ret;
-
-	tidc->decode_el = el;
-	return 0;
-}
-
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq)
 {
 	return etmq->etm->has_timestamps;
@@ -1562,14 +1534,14 @@ static void cs_etm__add_stack_event(struct cs_etm_queue *etmq,
 		to = cs_etm__first_executed_instr(tidc->packet);
 
 		/* Enable callchain so thread stack entry can be allocated */
-		thread_stack__event(tidc->frontend_thread, tidc->prev_packet->cpu,
+		thread_stack__event(tidc->thread, tidc->prev_packet->cpu,
 				    tidc->prev_packet->flags, from, to,
 				    tidc->prev_packet->last_instr_size,
 				    etmq->buffer->buffer_nr + 1,
 				    etmq->etm->use_callchain,
 				    tidc->br_stack_sz, 0);
 	} else {
-		thread_stack__set_trace_nr(tidc->frontend_thread,
+		thread_stack__set_trace_nr(tidc->thread,
 					   tidc->prev_packet->cpu,
 					   etmq->buffer->buffer_nr + 1);
 	}
@@ -1580,14 +1552,14 @@ static void cs_etm__sample_branch_stack(struct cs_etm_auxtrace *etm,
 					struct perf_sample *sample)
 {
 	if (etm->synth_opts.last_branch) {
-		thread_stack__br_sample(tidc->frontend_thread, tidc->packet->cpu,
+		thread_stack__br_sample(tidc->thread, tidc->packet->cpu,
 					tidc->last_branch, tidc->br_stack_sz);
 		sample->branch_stack = tidc->last_branch;
 	}
 
 	if (etm->synth_opts.callchain) {
 		if (tidc->kernel_start)
-			thread_stack__sample(tidc->frontend_thread,
+			thread_stack__sample(tidc->thread,
 					     tidc->packet->cpu,
 					     tidc->callchain,
 					     etm->synth_opts.callchain_sz + 1,
@@ -1625,8 +1597,8 @@ static int cs_etm__synth_instruction_sample(struct cs_etm_queue *etmq,
 	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
 
 	sample.ip = addr;
-	sample.pid = thread__pid(tidc->frontend_thread);
-	sample.tid = thread__tid(tidc->frontend_thread);
+	sample.pid = thread__pid(tidc->thread);
+	sample.tid = thread__tid(tidc->thread);
 	sample.id = etmq->etm->instructions_id;
 	sample.stream_id = etmq->etm->instructions_id;
 	sample.period = period;
@@ -1721,8 +1693,8 @@ static int cs_etm__synth_branch_sample(struct cs_etm_queue *etmq,
 	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
 
 	sample.ip = ip;
-	sample.pid = thread__pid(tidc->frontend_thread);
-	sample.tid = thread__tid(tidc->frontend_thread);
+	sample.pid = thread__pid(tidc->thread);
+	sample.tid = thread__tid(tidc->thread);
 	sample.addr = cs_etm__first_executed_instr(tidc->packet);
 	sample.id = etmq->etm->branches_id;
 	sample.stream_id = etmq->etm->branches_id;
@@ -1969,16 +1941,17 @@ static int cs_etm__context(struct cs_etm_queue *etmq,
 	}
 
 	tidc->kernel_start = machine__kernel_start(machine);
+	tidc->decode_el = el;
 
 	ret = cs_etm__etmq_update_thread(etmq, el, tidc->packet->tid,
-					 &tidc->frontend_thread);
+					 &tidc->thread);
 	if (ret)
 		goto err;
 
 	return 0;
 
 err:
-	thread__zput(tidc->frontend_thread);
+	thread__zput(tidc->thread);
 	tidc->kernel_start = 0;
 	return ret;
 }
@@ -2027,7 +2000,7 @@ static int cs_etm__flush(struct cs_etm_queue *etmq,
 
 	/* Reset last branches after flush the trace */
 	if (etm->use_thread_stack)
-		thread_stack__flush(tidc->frontend_thread);
+		thread_stack__flush(tidc->thread);
 
 	return err;
 }
@@ -2142,15 +2115,11 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 			tidc = cs_etm__etmq_get_traceid_ctxt(etmq, inode->i);
 			if (!tidc)
 				return -ENOMEM;
-			if (thread__tid(tidc->decode_thread) == etmq->buffer->tid)
+			if (thread__tid(tidc->thread) == etmq->buffer->tid)
 				continue;
 
-			thread__zput(tidc->frontend_thread);
-			thread__zput(tidc->decode_thread);
-			tidc->frontend_thread = machine__findnew_thread(
-				&etm->session->machines.host, -1,
-				etmq->buffer->tid);
-			tidc->decode_thread = machine__findnew_thread(
+			thread__zput(tidc->thread);
+			tidc->thread = machine__findnew_thread(
 				&etm->session->machines.host, -1,
 				etmq->buffer->tid);
 		}
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 115def9c6abb..c41a7b5dd62f 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -260,21 +260,13 @@ struct cs_etm_traceid_ctxt {
 	u32 packet_count;
 	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
 
-	struct thread *decode_thread;
 	ocsd_ex_level decode_el;
 
-	/*
-	 * Samples use the EL saved in their source packet. A branch sample
-	 * cannot change thread, so the thread is kept in the frontend context.
-	 */
-	struct thread *frontend_thread;
+	struct thread *thread;
 };
 
 int cs_etm__get_cpu(struct cs_etm_queue *etmq, u8 trace_chan_id, int *cpu);
 enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
-int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
-				       u8 trace_chan_id, ocsd_ex_level el,
-				       pid_t tid);
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_ctxt_ready(struct cs_etm_queue *etmq,
 					  u8 trace_chan_id);

-- 
2.43.0

