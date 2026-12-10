Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919983;
	b=pnX039kjmUuWUEYjPCcwrQPXOvUDHe1tA+C61kYit3gCRyjYZgRa6ZCPCSwdNi3pk2rw
	 NZgwkaE5fLpLQVyc4qtmWTzNDP72lAzGhf1dXRx1t2d9tzCKvdwpkVMdkUqxZqpEs3oLX
	 zAeFJFn/kri+qGu1AID/hvkHSrxHjAwWXLM4wok/1fnpXR8ylRecWskF15O6q/37+rlYt
	 5GR/tVlOfdRfKgTFhT49xBBJPUdPIAqsiwOTEplmDwq5ZHOLcfg3gl+pkFnftXkF8MNDa
	 JuiIfJg4FvV+rQVcF+THU9Ln/5p7Kcgk8dBKPNN8mxaN9feYofdheds8ZppiEahxGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BqVndGZENhhzfEwe8eePtjcOC1H1XngRhVih1NsejVQ=;
	b=2sOpmoXPPsLMXAHCzCu/UPbGP4uVrzxeIATCfnj/JqzvF9VbCo/lEcYYHIY7IJcaNbU4
	 fvhR/uCSNwo1Cv7wn2fE96vMPixoAQz0WvCdQky+Lt4s9fgG1RQsF/1AmeTo5FA+2tA/+
	 4w7lFR+BxqCq72ZCliNBc15+iSHt0fHwHEo6FMTBI607LKULh3BTnjNAB1lVB658C4AjZ
	 GQ7jjNou6NWrjujgNxS6PzWGyYRJ9pFUrdzZKN7Dy+2e7ECAhyFAfeljY5+Y7twaDSorZ
	 e/EwX8cPOSIh54qUVyai9Xu0UXzNQuQcxyV1rydYw5GTEsB79Xxh+ByEq+eABj/W6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="BtraPTx/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDA160A260C
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDA160A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BtraPTx/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so712846f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919981; x=1797524781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqVndGZENhhzfEwe8eePtjcOC1H1XngRhVih1NsejVQ=;
        b=BtraPTx/KFo6ytiLxlgV4oXU6wNsYARh/vAwl/uEdPnbdXSB+pg1+a7pqPHJnbVw/+
         DyfmuDUhw9/Bbk93jbrhlz2nt4L19QM1pItTioGvzRO60U0qJxSxmgFi4+PnM1c9Xzi7
         +j9LW6vmL2LzM8XYKrEnY1ormkYi9CE0X56vVqkCHbKnr4vYnmmZ2+zIduwiU0MPbPS/
         ObLNvmalv/fqeWjNp6aru49/00pNpqvPT4fg9ZzObCZI50J77vG9Oq310DUOhRN4AAWO
         hxUrXPOgIWeJb14VPXJMRhQbKRNEwEp/5r8NWfsiCBaJth3GJH4AHKHPQ1zsMJihd6Lk
         bYUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919981; x=1797524781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqVndGZENhhzfEwe8eePtjcOC1H1XngRhVih1NsejVQ=;
        b=qMsQKo3jO5R0cQ8MBpzCnJ+ViCKZrOZddR/WCZNiWpH02HXnL3Mx/jqpBxfiPKbuq/
         hvHBKYihYNbxK2NrHLwEltzEK2Ttekj/uVlbmCo7yO6eoXAbyI8ukIe5pRw8KxERcNV3
         xAgDOg/6h3Fy9dLEAZckRqvYvzvXjCl2h/K0R5YDW513AtHjTPdXDqkEopVvgxxobBzH
         WyjYUzRKJOYHKeFDNaWNoTH1EHn+OER6ZBQGWT02jF8gry6CRSBweFRjGJky09dtD0W8
         AHRIf1u75LhPCxy1+pCB6jhfXa4j7wsGplcCNBphWGrF2pgA9WezEBnzcCgYUIvE/1JG
         6sCw==
X-Gm-Message-State: AB4q+uECoTv3gzp8TGCNagDabFugDTybwHvJ377U4A2K+iyB5y3iIk0G
	R1ej8R+x3hFo/4c40CzRlyLShKL+WuZRubDrDuSEUGFfN2a46syPCx+lvcGxrJ1Uuko=
X-Gm-Gg: AZFdTZfyEj9SR+osj1FAQOsJjBneK27neL+DK30ov+6OrJjJJDK/+6kv4iy82KGRnTD
	/sp34dB1lGt//BK8Ppj6/iseFYUGGsH+h+NKKzDMJwSD74Vh3H8hayRnzSQVSERy5U+e1u7xqDl
	5GQ1sABeYRm36NfMPOVosOb0wLrMNrMQaXQZrJmMXr5IXjGoX4h0HNU9i7uG3BkGiv+xYJITCqj
	tlc2BcyXO64n6j7HLC6Wd2OvdMqQwjoI0ys8MpfO28gWyqy3r9JnshXi/kf7DatQtoZzy3u2BVR
	KIKb1NkbjaVhLdgzjn38bNq8CT8S8zCUASvhLvYnQItkaGN4UOMKJD/+Y5nnk3lK0WGUgHu47Hd
	TQ4VvHv6pTAJcI3lckk6jJla6/S7si8v2TjUcei8V8Sctwf2dk/jNXj7VsGH8uhbw2zpqWDIkrg
	zIjJkVGP2EP2DS/ak0Ixl1rD1VoQcySyoC4Ex7alvKjx/kICQZCsqMEA2wtZdnn87HvH0TtyNU/
	evsFtLesvX6jGAOhQq1u9vdciB+1Q2U7VOWgz6MneD9zKnufkSnwm7maJn5tBixAQS9yBaRYFhY
	SfWQ8wBdydXkVlEvCin7/K59Dhhpwt9w
X-Received: by 2002:a05:6000:2995:20b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4e1b930a7d2mr5161697f8f.6.1796919980478;
        Thu, 10 Dec 2026 08:26:20 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:20 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:42 +0000
Subject: [PATCH v2 22/35] perf cs-etm: Fold packet state into the trace ID
 queue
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
Message-Id: <20261210-james-coresight-jit-v2-22-981dc795deb0@linaro.org>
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

The packet queue no longer owns a packet buffer. The remaining timestamp
and packet_count state belongs to the surrounding trace ID queue.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 36 +++++-----
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |  4 +-
 tools/perf/util/cs-etm.c                        | 89 ++++++-------------------
 tools/perf/util/cs-etm.h                        | 39 ++++++++---
 4 files changed, 68 insertions(+), 100 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index e2eb606f2feb..53a99073fdb3 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -87,7 +87,7 @@ int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 	return 0;
 }
 
-int cs_etm_decoder__get_packet(struct cs_etm_packet_queue *packet_queue,
+int cs_etm_decoder__get_packet(struct cs_etm_traceid_queue *packet_queue,
 			       struct cs_etm_packet *packet)
 {
 	if (!packet_queue || !packet)
@@ -228,15 +228,15 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 				  const uint8_t trace_chan_id,
 				  const ocsd_trc_index_t indx)
 {
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *packet_queue;
 	u64 converted_timestamp;
 
 	/* Ignore trace timestamps when unavailable or disabled by --itrace=Z. */
 	if (!cs_etm__has_timestamps(etmq))
 		return OCSD_RESP_CONT;
 
-	/* First get the packet queue for this traceID */
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, trace_chan_id);
+	/* First get the decode context for this traceID */
+	packet_queue = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
 	if (!packet_queue)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
@@ -256,7 +256,7 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 
 	packet_queue->cs_timestamp = max(packet_queue->cs_timestamp, converted_timestamp);
 
-	/* Tell the front end which traceid_queue needs attention */
+	/* Tell the front end which decode context needs attention */
 	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
 
 	/* Halt processing until we are being told to proceed */
@@ -293,7 +293,7 @@ cs_etm_decoder__get_isa(const ocsd_generic_trace_elem *elem)
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
-			      struct cs_etm_packet_queue *packet_queue,
+			      struct cs_etm_traceid_queue *packet_queue,
 			      const ocsd_generic_trace_elem *elem,
 			      const u8 trace_chan_id,
 			      enum cs_etm_sample_type sample_type)
@@ -307,9 +307,7 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 	if (cs_etm__get_cpu(etmq, trace_chan_id, &cpu) < 0)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
-	if (!packet)
-		return OCSD_RESP_FATAL_SYS_ERR;
+	packet = packet_queue->packet;
 
 	packet_queue->packet_count++;
 	packet->sample_type = sample_type;
@@ -335,7 +333,7 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
-			     struct cs_etm_packet_queue *packet_queue,
+			     struct cs_etm_traceid_queue *packet_queue,
 			     const ocsd_generic_trace_elem *elem,
 			     const uint8_t trace_chan_id)
 {
@@ -347,7 +345,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = packet_queue->packet;
 
 	packet->start_addr = elem->st_addr;
 	packet->end_addr = elem->en_addr;
@@ -370,7 +368,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
-				     struct cs_etm_packet_queue *queue,
+				     struct cs_etm_traceid_queue *queue,
 				     const ocsd_generic_trace_elem *elem,
 				     const uint8_t trace_chan_id)
 {
@@ -380,7 +378,7 @@ cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
-				 struct cs_etm_packet_queue *queue,
+				 struct cs_etm_traceid_queue *queue,
 				 const ocsd_generic_trace_elem *elem,
 				 const uint8_t trace_chan_id)
 {
@@ -393,7 +391,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = queue->packet;
 	packet->exception_number = elem->exception_number;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
@@ -431,7 +429,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
-				     struct cs_etm_packet_queue *queue,
+				     struct cs_etm_traceid_queue *queue,
 				     const ocsd_generic_trace_elem *elem,
 				     const uint8_t trace_chan_id)
 {
@@ -441,7 +439,7 @@ cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
 
 static ocsd_datapath_resp_t
 cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
-			struct cs_etm_packet_queue *packet_queue,
+			struct cs_etm_traceid_queue *packet_queue,
 			const ocsd_generic_trace_elem *elem,
 			const uint8_t trace_chan_id)
 {
@@ -477,7 +475,7 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	packet = packet_queue->packet;
 	packet->tid = tid;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
@@ -495,10 +493,10 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 	ocsd_gen_trc_elem_t type;
 	struct cs_etm_decoder *decoder = (struct cs_etm_decoder *) context;
 	struct cs_etm_queue *etmq = decoder->data;
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *packet_queue;
 
 	/* First get the packet queue for this traceID */
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, trace_chan_id);
+	packet_queue = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
 	if (!packet_queue)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index 2a8214f17958..4420daaf159d 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -16,7 +16,7 @@
 
 struct cs_etm_decoder;
 struct cs_etm_packet;
-struct cs_etm_packet_queue;
+struct cs_etm_traceid_queue;
 
 struct cs_etm_queue;
 
@@ -102,7 +102,7 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      u64 start, u64 end,
 				      cs_etm_mem_cb_type cb_func);
 
-int cs_etm_decoder__get_packet(struct cs_etm_packet_queue *packet_queue,
+int cs_etm_decoder__get_packet(struct cs_etm_traceid_queue *packet_queue,
 			       struct cs_etm_packet *packet);
 
 int cs_etm_decoder__reset(struct cs_etm_decoder *decoder);
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 1143c3fbb100..d4fefb4e9498 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -70,28 +70,6 @@ struct cs_etm_auxtrace {
 	enum cs_etm_pid_fmt pid_fmt;
 };
 
-struct cs_etm_traceid_queue {
-	u8 trace_chan_id;
-	u64 period_instructions;
-	u64 kernel_start;
-	union perf_event *event_buf;
-	unsigned int br_stack_sz;
-	struct branch_stack *last_branch;
-	struct ip_callchain *callchain;
-	struct cs_etm_packet *prev_packet;
-	struct cs_etm_packet *packet;
-	struct cs_etm_packet_queue packet_queue;
-
-	struct thread *decode_thread;
-	ocsd_ex_level decode_el;
-
-	/*
-	 * Samples use the EL saved in their source packet. A branch sample
-	 * cannot change thread, so the thread is kept in the frontend context.
-	 */
-	struct thread *frontend_thread;
-};
-
 enum cs_etm_format {
 	UNSET,
 	FORMATTED,
@@ -587,7 +565,7 @@ void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
 static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 				      u8 *trace_chan_id)
 {
-	struct cs_etm_packet_queue *packet_queue;
+	struct cs_etm_traceid_queue *tidq;
 
 	if (!etmq->ready_chan_id)
 		return 0;
@@ -595,8 +573,8 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 	if (trace_chan_id)
 		*trace_chan_id = etmq->ready_chan_id;
 
-	packet_queue = cs_etm__etmq_get_packet_queue(etmq, etmq->ready_chan_id);
-	if (!packet_queue)
+	tidq = cs_etm__etmq_get_traceid_queue(etmq, etmq->ready_chan_id);
+	if (!tidq)
 		return 0;
 
 	/* Acknowledge pending status */
@@ -610,7 +588,7 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 		return etmq->buffer->time;
 
 	/* Use the last trace timestamp, or zero if none has been found yet. */
-	return packet_queue->cs_timestamp;
+	return tidq->cs_timestamp;
 }
 
 static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
@@ -677,7 +655,7 @@ static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 	return rc;
 }
 
-static struct cs_etm_traceid_queue
+struct cs_etm_traceid_queue
 *cs_etm__etmq_get_traceid_queue(struct cs_etm_queue *etmq, u8 trace_chan_id)
 {
 	int idx;
@@ -686,8 +664,8 @@ static struct cs_etm_traceid_queue
 	struct cs_etm_traceid_queue *tidq, **traceid_queues;
 
 	/*
-	 * Check if the traceid_queue exist for this traceID by looking
-	 * in the queue list.
+	 * Check if a decode context exists for this traceID by looking
+	 * in the context list.
 	 */
 	inode = intlist__find(traceid_queues_list, trace_chan_id);
 	if (inode) {
@@ -695,16 +673,16 @@ static struct cs_etm_traceid_queue
 		return etmq->traceid_queues[idx];
 	}
 
-	/* We couldn't find a traceid_queue for this traceID, allocate one */
+	/* We couldn't find a decode context for this traceID, allocate one */
 	tidq = malloc(sizeof(*tidq));
 	if (!tidq)
 		return NULL;
 
 	memset(tidq, 0, sizeof(*tidq));
 
-	/* Get a valid index for the new traceid_queue */
+	/* Get a valid index for the new decode context */
 	idx = intlist__nr_entries(traceid_queues_list);
-	/* Memory for the inode is free'ed in cs_etm_free_traceid_queues () */
+	/* Memory for the inode is freed in cs_etm__free_traceid_queues() */
 	inode = intlist__findnew(traceid_queues_list, trace_chan_id);
 	if (!inode)
 		goto out_free;
@@ -744,27 +722,6 @@ static struct cs_etm_traceid_queue
 	return NULL;
 }
 
-struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id)
-{
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
-	return tidq ? tidq->packet : NULL;
-}
-
-struct cs_etm_packet_queue
-*cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id)
-{
-	struct cs_etm_traceid_queue *tidq;
-
-	tidq = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
-	if (tidq)
-		return &tidq->packet_queue;
-
-	return NULL;
-}
-
 static void cs_etm__packet_swap(struct cs_etm_auxtrace *etm,
 				struct cs_etm_traceid_queue *tidq)
 {
@@ -947,7 +904,7 @@ static void cs_etm__free_traceid_queues(struct cs_etm_queue *etmq)
 		priv = (uintptr_t)inode->priv;
 		idx = priv;
 
-		/* Free this traceid_queue from the array */
+		/* Free this decode context from the array */
 		tidq = etmq->traceid_queues[idx];
 		thread__zput(tidq->frontend_thread);
 		thread__zput(tidq->decode_thread);
@@ -1561,10 +1518,9 @@ static inline u64 cs_etm__resolve_sample_time(struct cs_etm_queue *etmq,
 					       struct cs_etm_traceid_queue *tidq)
 {
 	struct cs_etm_auxtrace *etm = etmq->etm;
-	struct cs_etm_packet_queue *packet_queue = &tidq->packet_queue;
 
 	if (etm->has_virtual_ts)
-		return packet_queue->cs_timestamp;
+		return tidq->cs_timestamp;
 
 	/*
 	 * Timestamps were disabled or no virtual TS. All samples are assigned
@@ -2606,14 +2562,10 @@ static int cs_etm__process_traceid_queue(struct cs_etm_queue *etmq,
 					 struct cs_etm_traceid_queue *tidq)
 {
 	int ret;
-	struct cs_etm_packet_queue *packet_queue;
-
-	packet_queue = &tidq->packet_queue;
 
 	/* Process each packet in this chunk */
 	while (1) {
-		ret = cs_etm_decoder__get_packet(packet_queue,
-						 tidq->packet);
+		ret = cs_etm_decoder__get_packet(tidq, tidq->packet);
 		if (ret <= 0)
 			/*
 			 * Stop processing this chunk on
@@ -2693,6 +2645,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
 	struct cs_etm_traceid_queue *tidq;
+	u64 queue_time;
 
 	while (1) {
 		if (!etm->heap.heap_cnt)
@@ -2706,15 +2659,11 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 		etmq = queue->priv;
 
 		/* Don't go further than the trace timestamp or collection time */
-		if (etm->has_virtual_ts) {
-			if (etm->heap.heap_array[0].ordinal >= timestamp)
-				break;
-		} else {
-			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
-			if (timestamp != MAX_TIMESTAMP &&
-			    etmq->buffer->time >= timestamp)
-				break;
-		}
+		queue_time = etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
+						   etmq->buffer->time;
+		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
+		if (timestamp != MAX_TIMESTAMP && queue_time >= timestamp)
+			break;
 
 		/*
 		 * Remove the top entry from the heap since we are about
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index c757a1fb465d..1cbc8bc0aa06 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -193,11 +193,6 @@ struct cs_etm_packet {
 	pid_t tid;
 };
 
-struct cs_etm_packet_queue {
-	u32 packet_count;
-	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
-};
-
 #define KiB(x) ((x) * 1024)
 #define MiB(x) ((x) * 1024 * 1024)
 
@@ -247,6 +242,34 @@ enum cs_etm_pid_fmt {
 
 #ifdef HAVE_CSTRACE_SUPPORT
 #include <opencsd/ocsd_if_types.h>
+
+/*
+ * Decode context for a single trace ID stream. In a decode tree there is one
+ * of these for each stream.
+ */
+struct cs_etm_traceid_queue {
+	u8 trace_chan_id;
+	u64 period_instructions;
+	u64 kernel_start;
+	union perf_event *event_buf;
+	unsigned int br_stack_sz;
+	struct branch_stack *last_branch;
+	struct ip_callchain *callchain;
+	struct cs_etm_packet *prev_packet;
+	struct cs_etm_packet *packet;
+	u32 packet_count;
+	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
+
+	struct thread *decode_thread;
+	ocsd_ex_level decode_el;
+
+	/*
+	 * Samples use the EL saved in their source packet. A branch sample
+	 * cannot change thread, so the thread is kept in the frontend context.
+	 */
+	struct thread *frontend_thread;
+};
+
 int cs_etm__get_cpu(struct cs_etm_queue *etmq, u8 trace_chan_id, int *cpu);
 enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
 int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
@@ -255,10 +278,8 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
 					  u8 trace_chan_id);
-struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id);
-struct cs_etm_packet_queue
-*cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
+struct cs_etm_traceid_queue
+*cs_etm__etmq_get_traceid_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,
 				       struct perf_session *session __maybe_unused);
 u64 cs_etm__convert_sample_time(struct cs_etm_queue *etmq, u64 cs_timestamp);

-- 
2.43.0

