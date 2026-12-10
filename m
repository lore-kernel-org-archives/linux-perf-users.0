Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919985;
	b=sC1/ZrDFOjLSdOAnHkbAlnDPsvbq6/Ib/ret7zPhujBrpdfaYQCQjb2WsBuLmGJ6rajX
	 g8TBGd04we0NDekfQ47XhxW+O3Ue8I+Pjm4PPnKE0HiGidNcY+yX6d6meZSEWUw6iEYGf
	 oN7ePdhjLigwXb2d9eKx/jRsYhHnHbt8vdgdJCKcDOoXwTwA3CLa6mlo+TtSX9ZeyzG8q
	 PaYXPr/iGFQTqHuM/p1aUXho/oTN/5eJTm4oIz98QFrAoSyQ9R4j9SeniR0eKZlUVKUDw
	 50ccUIVdbuC4aPHovXDYM2MhrnUgRHEwVlRBjkwtrnVQ97mg6qXL9Pr1yNki2nkFnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
	b=D/Iqo8cx7tz4umK54mQj2bNHKwz0mXOdQ2lZlxOSiRCfmsWbhYaNmS8V3dprcu53SpPe
	 1Iv87vfInwan53/CHaXlbM6R6SneyUPN5g37Kl3cBYy87R6w0AvSeOoiljeRS4Phq25UR
	 8g0etWCsMi77eaLFwWFhsLg1eTA1bEaOqTKXGSO5PZRqpxXn6H1MMPTumVdv26nTqfENi
	 ypb+5yoMpJr15IfDJbjJTZdrHxhjRzSUOC4CggJZ0WZa7eUtL0GxTbo6diTu1vuYABn6B
	 qYkK4RKd6oRza4BxVg0LwDEZsrmSktOPzgB+7ts2cbv7LM0YDFHcejM6shvP9OAyR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H9tBE8Xz;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6055360A2604
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6055360A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H9tBE8Xz
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so498552f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919984; x=1797524784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
        b=H9tBE8Xz3BINEjQcQUPY0YtX43K5EXJ61Ep0e30ileEZKLnYwT9I3s5Da+TIDlgjSS
         jaieKotphd7rCwhIxVDp8y0pipvHGzleGoKKpScSSyEWLJXyYFfmJoa9RN/hkAI3i8G8
         OyabYte40kHiqEVcGnMF+UsQZUmZDnv2vjzgSW+qozuvD1AVOsuNbdlq6bCkHeVyyMrC
         WE9cvVa0oQUtZQwDTnmbcnBjbE9q3DGI0CMpKry+VrSTuCTdfJtTgn8PJ9hipgAwvDLh
         k3TcB92ekIy5fyYp1+GznEqJQ7BQ0zUQyJKhwAM+vXxY8leN7GI7EUPImUKba8B9yaL8
         1TXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919984; x=1797524784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTCP3qqz1hxA4a+P+H7gY8pq2ppg/785kDX7iITqLtk=;
        b=19YfnR62W3aG45vGwDlUeAWGtsNrDr1/Ic4cfXF5X5qlaSkjI0dDHhfPlVqRA47spi
         6JXKfvK6KmQGgvP9VVH5CLZmne7zjvB/Ps6oqaVnErljt10zNvj2eALhACNiEbLOHxXe
         EWMhAnWzIc9CREDTRaGXFIm5N3373NY/5SZd0/dsfyUcu1qV4eUYWhS2jHr+Ysj2dhcn
         d+gEIWRmo3WYE6QHTq3qYq2MyJWXHJDQnzQc8zPE0QQIVIsZDw9wUMEnhgvQpSlpJcPi
         HZgInZDGA1Kb/LjBR/zw/XVJOGYbpTVKgmZ0oozIrR2qov73DZlidcbVxeCnVBTP0MIh
         TS/A==
X-Gm-Message-State: AB4q+uEJsj3GEhvorCw+Ewsw1zKiYEblV2lfnnyG61M04DVvVYM/nUTR
	XxSGPKM0jj7kHSlMmUW+mP4271y3kjvo+3CUplQ1jToSBBuqIbM4xchVPsT+NP3l2ds=
X-Gm-Gg: AZFdTZdS0JLX4lfrIUVykj38khgRrgiOUmtYGTddx8N+ViqqHf1cT7mVGKHtnbA1n4o
	UmFIeWuIu8QO5pYY1TobE10sAmuVuKJ/uP6zTNlcVuPQfaSqka5E1Cz1G3FeXCcoDiaWCvPVVoE
	4WdGC3QT1lhkrjEp1u7pRN3ba3l1h3PX3jmHPADJzcnPgbWqL11JDA52fH4pN2pdWdByLuCmMKz
	mKa3OpuUNG81VfZ1DefVt9SJVhd/PhTvtrRQruaKv+/kzoUW/a5lnktuzt1Hw/LMBj8Blui5oB1
	yLKU/9dxr7U3muO2nxrIMmkw/tBrT8UtpN7l6rFOdwbecWIu6qBGm709ZIRR5EIZEJiShx10Xhc
	BVVEdoS0xrX18LRHkV1O7zfAOnz0d4hOAI1X56C195Mpan8vQY3BsctGVERbQ+qky/B7k+pCfBD
	LfvIJrOoXMLGnOEsJYlxznfsh7tjnt9QbzwFJuwErc0yY9RDMrE+4SPd/t7W3J2ciSCa7a1Tnvv
	5FtR9f8RkIx2WH3pqjeuomiyAP0qyzJfNY70W7ko8Kiom1CC/dj6obU7WJq6EYaSY6530bfN5UV
	nMfAA+7HaQtM+E8MWILHRK+Kfjipc9fB
X-Received: by 2002:a05:6000:2789:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4e045b74f3dmr7265866f8f.17.1796919983757;
        Thu, 10 Dec 2026 08:26:23 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:23 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:45 +0000
Subject: [PATCH v2 25/35] perf cs-etm: Share the thread ctxt between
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
Message-Id: <20261210-james-coresight-jit-v2-25-981dc795deb0@linaro.org>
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
index fba45795b63a..6697380f1d8d 100644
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
index 10802d7885c0..deea4c032e69 100644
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

