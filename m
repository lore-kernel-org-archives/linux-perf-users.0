Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260556;
	b=bnSB7dfpwfABnMZSRx+Wgr++gtxKWaFrIyTTintbDKlSFOlI387ocO5lAyYqlQf5kNua
	 xn2UTThpmJKR2QoXm245Dp9DZuB5Q2AIJa6YEW45wICkqY6akmW7+TbXmk8VWcpTxSMUV
	 GPfJBwLsitC6I2YbgAH6sdZE79ndbujW7rN9VDBScKyH+FBWbBoJfAkoamVjCga1giLvK
	 NP+Bq0gyw7HW+oiTdy7vOSGwY4l+O7sWcFgVqmYA3yR/NIYEx/dI1rwXOlz78u0ynVz3q
	 TbywOzlxe+BghI/D0C6rsQkA4ZOJTvXnKTi5OffsXISQXkhrdz3Bb6obLf66eFYw0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7d6EncUIExJloUdTTh5rL4/hJzb6nOAGz5GtA03XtLk=;
	b=B3qi6fqZrGJB9uV5rFBjJRH0h249mDBj96A3QZhqqXkJ/9sXwKBT2lcAnPgUSm50ovAm
	 TD+OsIRBeu8h7/fbbm1rL3F6ZVUriHXdHpusmtEGV+Ljd7ro2o7G5kVSWZqVIw6pYOOH7
	 tyjndbw98CoPkRdv46+eU1KARuZcpw8p967KLz5W8x8AVt/OqHuFidM4zLUBm6PaXGeg+
	 kt4hzYSzbXut/EcmebNPcZ8cssP3NrXsv1Mn1gAJhx8T37JyC4lyWWFmVFhKf2uKmvwup
	 1jAr8Xf2jDmpkuj7PuX6kxUF1ziUWXkWXrt6bfmq5EKvuqo+mggWB6NdM9mAGg6i9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wBtQ6qlp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A38606C5E1
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A38606C5E1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wBtQ6qlp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso2423425f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260554; x=1797865354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d6EncUIExJloUdTTh5rL4/hJzb6nOAGz5GtA03XtLk=;
        b=wBtQ6qlpGKj6MnO0ueKBjfBf299e/ai+vTK4j6HijyPeoYWBX3kNiwBvuciaXO/7Yl
         H6LhBpRO2pPh7nhuT+IZ2c0/RjDhvjmjdsjWYh0s07v814v876KpkK0WlTiCX/8sqRIa
         C0BoTlSbLzcYPiuRxexyOUeMeNfrCTZwjMN71556TFHZF2LolN/yUQ61rO6XKFcdrgde
         rg1bV/HWw0PwKg5GUNhWy9rLWHfie/Qa0Z8eZDIzNKvMUqCDk5zl9axdLXc1YG7eooAh
         MCulnFZSLFK+4faNTRiPKYym1UsbIaxtgSdP4YRgGiJ4n9nK7blcxk5H98+VQCS0+D/A
         xGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260554; x=1797865354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d6EncUIExJloUdTTh5rL4/hJzb6nOAGz5GtA03XtLk=;
        b=k7SVAbPgX2vYnO1EkvFuwQVp+IhqQREjC4iEwIKeFZ5G6eaAu3lGTYezZFB4y2bV2y
         funl66FIDrRK20dzHijepeVDX+Q2IMHJIBiDB8DsVBPlqVZ+aOwSVCnNgB7W0P/L1ZCY
         9lcN22yVlZAuQMnxhZyK5X0rpCUJQui3Kqbkb5hZhS1Rs+5LFKn8058JnppqkeGAKHXO
         9XujTak9gBtNvkMy7xPYqYkflyOp1WIPRVvxrT1qdvCEvArQVhs94zbwGlzMGyQD8ha+
         F6CS0EOUIEhdI1NwEUn1MPNPffstbuExQyoTMTjyhxwIN/JM9BPBO3AELXCwWNZ2ShR+
         Gn/Q==
X-Gm-Message-State: APuU4Z8kgrqFQWtGT2KMCuBP5OPe4tKXGr8P+Fax+3ldMAtZKKudZkAJ
	279YT6C3H9SeBtfvbCKEj0hKEqStfZJVhFCCkdGxy+M4B656Er7BQZJ+j65hneB5cYn7aPtUpFX
	iCvuK
X-Gm-Gg: AZFdTZdGxio0crbocO0KeU2KezJbXjMxuxDHymqAdOtGSpV+hG/uIbHgZxgHk/tJI6F
	5CbtkWDzPzwONdidXfKszzcM6yX9ozFI1Yg6lR8kwNPAYhzpYUWdakRPnTSOuSZuQcho2VXRV6G
	YjhzBZPqc92IZNxruvQsBJI7jbHg1tN3u2caDD8JQQuVeux5zQ0jLMJIyjL/zAiLplDHlA7w0/A
	UdMbNpr4UtIpDBqhNuYy1yqxf+BudHbcnjTLKodY5w92jXto89QwoHJG7ArvvN5EwPVvZ2IBbKc
	0RF7lAnNu0IdYwa914DBTDyiZ33hzctmR2UT8o45tc5mX8j4HyJ0yKh4AEiP+wCIn8mZNgmuDaN
	lziUiStBK5k4ksMKPjxaj96nGE7Fmxw1bO1gQCz2kay3dsZXIpNfdAXXmhr193ahJ50JX0aMG/O
	/Wqd146fXZqW2vxxpIayyXpGvAM1gU05MNhXBcJeUJfQerskRuNJ/kdtPqW2nFg3IxhEmPIkp2G
	TS8uuUCF2HDu1UFcNjxKVhmBjrImNDYNrEX4PdaZe0J1yH+c/cD/4acGU9L1EGh8X7wOxV4wPQd
	xZzm4VobFTel3hVYOigKBadGwBEmmsjU
X-Received: by 2002:a05:600c:524c:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bc34d44d3cmr137319795e9.9.1797260553773;
        Mon, 14 Dec 2026 07:02:33 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:33 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:32 +0000
Subject: [PATCH v3 27/36] perf cs-etm: Consume each OpenCSD packet
 immediately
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
Message-Id: <20261214-james-coresight-jit-v3-27-ded477841da5@linaro.org>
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

Decode and consume one packet during each heap iteration. Return the
context directly from the backend so that the packet can be processed.
If the packet was a timestamp, then there is no action other than
inserting that queue back into the heap at the new time.

Drain the decoder on the last trace byte of each buffer because it gets
reset across each buffer and that would drop the last bit of unprocessed
trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 134 +++++++------
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |   5 +-
 tools/perf/util/cs-etm.c                        | 247 ++++++++++--------------
 tools/perf/util/cs-etm.h                        |   4 +-
 4 files changed, 175 insertions(+), 215 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index bebde99f740a..512e7ae1490c 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -41,6 +41,7 @@ struct cs_etm_decoder {
 	cs_etm_mem_cb_type mem_access;
 	ocsd_datapath_resp_t prev_return;
 	const char *decoder_name;
+	struct cs_etm_traceid_ctxt *traceid_ctxt;
 };
 
 static u32
@@ -87,20 +88,6 @@ int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 	return 0;
 }
 
-int cs_etm_decoder__get_packet(struct cs_etm_traceid_ctxt *tidc,
-			       struct cs_etm_packet *packet)
-{
-	if (!tidc || !packet)
-		return -EINVAL;
-
-	/* Nothing to do, might as well just return */
-	if (tidc->packet_count == 0)
-		return 0;
-
-	tidc->packet_count--;
-	return 1;
-}
-
 static int cs_etm_decoder__gen_etmv3_config(struct cs_etm_trace_params *params,
 					    ocsd_etmv3_cfg *config)
 {
@@ -222,7 +209,7 @@ cs_etm_decoder__init_def_logger_printing(struct cs_etm_decoder_params *d_params,
 	return 0;
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 				  const ocsd_generic_trace_elem *elem,
 				  const uint8_t trace_chan_id,
@@ -231,14 +218,10 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 	struct cs_etm_traceid_ctxt *tidc;
 	u64 converted_timestamp;
 
-	/* Ignore trace timestamps when unavailable or disabled by --itrace=Z. */
-	if (!cs_etm__has_timestamps(etmq))
-		return OCSD_RESP_CONT;
-
 	/* First get the decode context for this traceID */
 	tidc = cs_etm__etmq_get_traceid_ctxt(etmq, trace_chan_id);
 	if (!tidc)
-		return OCSD_RESP_FATAL_SYS_ERR;
+		return -EINVAL;
 
 	/*
 	 * Coresight timestamps are raw timer values which need to be scaled to ns. Assume
@@ -251,16 +234,12 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 		pr_warning_once("Bad Coresight timestamp found at Idx:%" OCSD_TRC_IDX_STR
 				". Decode in order of trace collection by prepending 'Z' to your current --itrace arguments.\n",
 				indx);
-		return OCSD_RESP_CONT;
 	}
 
 	tidc->cs_timestamp = max(tidc->cs_timestamp, converted_timestamp);
+	tidc->packet->sample_type = CS_ETM_TIMESTAMP;
 
-	/* Tell the front end which decode context needs attention */
-	cs_etm__etmq_set_traceid_ctxt_ready(etmq, trace_chan_id);
-
-	/* Halt processing until we are being told to proceed */
-	return OCSD_RESP_WAIT;
+	return 0;
 }
 
 static enum cs_etm_isa
@@ -291,25 +270,19 @@ cs_etm_decoder__get_isa(const ocsd_generic_trace_elem *elem)
 	}
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 			      struct cs_etm_traceid_ctxt *tidc,
 			      const ocsd_generic_trace_elem *elem,
 			      const u8 trace_chan_id,
 			      enum cs_etm_sample_type sample_type)
 {
-	struct cs_etm_packet *packet;
+	struct cs_etm_packet *packet = tidc->packet;
 	int cpu;
 
-	if (tidc->packet_count)
-		return OCSD_RESP_FATAL_SYS_ERR;
-
 	if (cs_etm__get_cpu(etmq, trace_chan_id, &cpu) < 0)
-		return OCSD_RESP_FATAL_SYS_ERR;
-
-	packet = tidc->packet;
+		return -EINVAL;
 
-	tidc->packet_count++;
 	packet->sample_type = sample_type;
 	packet->isa = cs_etm_decoder__get_isa(elem);
 	packet->cpu = cpu;
@@ -327,11 +300,10 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 	packet->el = ocsd_EL_unknown;
 	packet->tid = -1;
 
-	cs_etm__etmq_set_traceid_ctxt_ready(etmq, trace_chan_id);
-	return OCSD_RESP_WAIT;
+	return 0;
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 			     struct cs_etm_traceid_ctxt *tidc,
 			     const ocsd_generic_trace_elem *elem,
@@ -342,7 +314,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 	ret = cs_etm_decoder__buffer_packet(etmq, tidc, elem,
 					    trace_chan_id, CS_ETM_RANGE);
-	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
+	if (ret)
 		return ret;
 
 	packet = tidc->packet;
@@ -366,7 +338,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	return ret;
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
 				     struct cs_etm_traceid_ctxt *tidc,
 				     const ocsd_generic_trace_elem *elem,
@@ -376,7 +348,7 @@ cs_etm_decoder__buffer_discontinuity(struct cs_etm_queue *etmq,
 					     CS_ETM_DISCONTINUITY);
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 				 struct cs_etm_traceid_ctxt *tidc,
 				 const ocsd_generic_trace_elem *elem,
@@ -388,7 +360,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 
 	ret = cs_etm_decoder__buffer_packet(etmq, tidc, elem, trace_chan_id,
 					    CS_ETM_EXCEPTION);
-	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
+	if (ret)
 		return ret;
 
 	packet = tidc->packet;
@@ -427,7 +399,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 	return ret;
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
 				     struct cs_etm_traceid_ctxt *tidc,
 				     const ocsd_generic_trace_elem *elem,
@@ -437,7 +409,7 @@ cs_etm_decoder__buffer_exception_ret(struct cs_etm_queue *etmq,
 					     CS_ETM_EXCEPTION_RET);
 }
 
-static ocsd_datapath_resp_t
+static int
 cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 			struct cs_etm_traceid_ctxt *tidc,
 			const ocsd_generic_trace_elem *elem,
@@ -468,7 +440,7 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 
 	ret = cs_etm_decoder__buffer_packet(etmq, tidc, elem,
 					    trace_chan_id, CS_ETM_CONTEXT);
-	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
+	if (ret)
 		return ret;
 
 	packet = tidc->packet;
@@ -485,7 +457,7 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 				const u8 trace_chan_id __maybe_unused,
 				const ocsd_generic_trace_elem *elem)
 {
-	ocsd_datapath_resp_t resp = OCSD_RESP_CONT;
+	int ret;
 	ocsd_gen_trc_elem_t type;
 	struct cs_etm_decoder *decoder = (struct cs_etm_decoder *) context;
 	struct cs_etm_queue *etmq = decoder->data;
@@ -500,27 +472,43 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 	if (type == OCSD_GEN_TRC_ELEM_EO_TRACE ||
 	    type == OCSD_GEN_TRC_ELEM_NO_SYNC ||
 	    type == OCSD_GEN_TRC_ELEM_TRACE_ON ||
-	    type == OCSD_GEN_TRC_ELEM_ADDR_NACC)
-		resp = cs_etm_decoder__buffer_discontinuity(etmq, tidc,
-							    elem, trace_chan_id);
-	else if (type == OCSD_GEN_TRC_ELEM_INSTR_RANGE)
-		resp = cs_etm_decoder__buffer_range(etmq, tidc, elem,
-						    trace_chan_id);
-	else if (type == OCSD_GEN_TRC_ELEM_EXCEPTION)
-		resp = cs_etm_decoder__buffer_exception(etmq, tidc, elem,
-							trace_chan_id);
-	else if (type == OCSD_GEN_TRC_ELEM_EXCEPTION_RET)
-		resp = cs_etm_decoder__buffer_exception_ret(etmq, tidc,
-							    elem, trace_chan_id);
-	else if (type == OCSD_GEN_TRC_ELEM_TIMESTAMP)
-		resp = cs_etm_decoder__do_hard_timestamp(etmq, elem,
-							 trace_chan_id,
-							 indx);
-	else if (type == OCSD_GEN_TRC_ELEM_PE_CONTEXT)
-		resp = cs_etm_decoder__set_tid(etmq, tidc,
-					       elem, trace_chan_id);
-
-	return resp;
+	    type == OCSD_GEN_TRC_ELEM_ADDR_NACC) {
+		ret = cs_etm_decoder__buffer_discontinuity(etmq, tidc,
+							   elem, trace_chan_id);
+	} else if (type == OCSD_GEN_TRC_ELEM_INSTR_RANGE) {
+		ret = cs_etm_decoder__buffer_range(etmq, tidc, elem,
+						   trace_chan_id);
+	} else if (type == OCSD_GEN_TRC_ELEM_EXCEPTION) {
+		ret = cs_etm_decoder__buffer_exception(etmq, tidc, elem,
+						       trace_chan_id);
+	} else if (type == OCSD_GEN_TRC_ELEM_EXCEPTION_RET) {
+		ret = cs_etm_decoder__buffer_exception_ret(etmq, tidc,
+							   elem, trace_chan_id);
+	} else if (type == OCSD_GEN_TRC_ELEM_TIMESTAMP &&
+		   cs_etm__has_timestamps(etmq)) {
+		/*
+		 * Do timestamps if we're not ignoring them, otherwise get the
+		 * next packet.
+		 */
+		ret = cs_etm_decoder__do_hard_timestamp(etmq, elem,
+							trace_chan_id,
+							indx);
+	} else if (type == OCSD_GEN_TRC_ELEM_PE_CONTEXT) {
+		ret = cs_etm_decoder__set_tid(etmq, tidc,
+					      elem, trace_chan_id);
+	} else {
+		/* Didn't handle this packet type, get the next packet */
+		return OCSD_RESP_CONT;
+	}
+
+	if (ret)
+		return OCSD_RESP_FATAL_SYS_ERR;
+
+	/* Save what trace ID ctxt was processed last */
+	decoder->traceid_ctxt = tidc;
+
+	/* Break out of decoding to let the front end handle the packet */
+	return OCSD_RESP_WAIT;
 }
 
 static int
@@ -653,7 +641,8 @@ cs_etm_decoder__new(int decoders, struct cs_etm_decoder_params *d_params,
 
 int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 				       u64 indx, const u8 *buf,
-				       size_t len, size_t *consumed)
+				       size_t len, size_t *consumed,
+				       struct cs_etm_traceid_ctxt **tidc)
 {
 	int ret = 0;
 	ocsd_datapath_resp_t cur = OCSD_RESP_CONT;
@@ -661,7 +650,10 @@ int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 	size_t processed = 0;
 	u32 count;
 
-	while (processed < len) {
+	decoder->traceid_ctxt = NULL;
+
+	/* Drain buffered output even if the last input byte was consumed. */
+	while (processed < len || OCSD_DATA_RESP_IS_WAIT(prev_return)) {
 		if (OCSD_DATA_RESP_IS_WAIT(prev_return)) {
 			cur = ocsd_dt_process_data(decoder->dcd_tree,
 						   OCSD_OP_FLUSH,
@@ -691,6 +683,10 @@ int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 
 	decoder->prev_return = cur;
 	*consumed = processed;
+	if (tidc)
+		*tidc = decoder->traceid_ctxt;
+	if (OCSD_DATA_RESP_IS_FATAL(cur))
+		return -EINVAL;
 
 	return ret;
 }
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index f29f286f1d8b..afe9a466986a 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -89,7 +89,8 @@ enum cs_etm_decoder_operation {
 
 int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 				       u64 indx, const u8 *buf,
-				       size_t len, size_t *consumed);
+				       size_t len, size_t *consumed,
+				       struct cs_etm_traceid_ctxt **tidc);
 
 struct cs_etm_decoder *
 cs_etm_decoder__new(int num_cpu,
@@ -102,8 +103,6 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      u64 start, u64 end,
 				      cs_etm_mem_cb_type cb_func);
 
-int cs_etm_decoder__get_packet(struct cs_etm_traceid_ctxt *tidc,
-			       struct cs_etm_packet *packet);
 
 int cs_etm_decoder__reset(struct cs_etm_decoder *decoder);
 const char *cs_etm_decoder__get_name(struct cs_etm_decoder *decoder);
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index f850e005402d..4010daf10343 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -81,7 +81,6 @@ struct cs_etm_queue {
 	struct cs_etm_decoder *decoder;
 	struct auxtrace_buffer *buffer;
 	unsigned int queue_nr;
-	u8 ready_chan_id;
 	enum cs_etm_format format;
 	u64 offset;
 	const unsigned char *buf;
@@ -102,7 +101,8 @@ struct cs_etm_queue {
 static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp);
 static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm);
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq);
-static int cs_etm__decode_data_block(struct cs_etm_queue *etmq);
+static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
+				     struct cs_etm_traceid_ctxt **tidc);
 static int cs_etm__metadata_get_trace_id(u8 *trace_chan_id, u64 *cpu_metadata);
 static u64 *get_cpu_data(struct cs_etm_auxtrace *etm, int cpu);
 static int cs_etm__metadata_set_trace_id(u8 trace_chan_id, u64 *cpu_metadata);
@@ -543,13 +543,6 @@ static int cs_etm__process_aux_output_hw_id(struct perf_session *session,
 	return err;
 }
 
-void cs_etm__etmq_set_traceid_ctxt_ready(struct cs_etm_queue *etmq,
-					  u8 trace_chan_id)
-{
-	/* Tell the frontend which queue the last processed packet is in. */
-	etmq->ready_chan_id = trace_chan_id;
-}
-
 /*
  * Timestamp used to order sample generation between queues.
  *
@@ -563,23 +556,8 @@ void cs_etm__etmq_set_traceid_ctxt_ready(struct cs_etm_queue *etmq,
  * received, at which point sample generation is still un-ordered.
  */
 static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
-				      u8 *trace_chan_id)
+					struct cs_etm_traceid_ctxt *tidc)
 {
-	struct cs_etm_traceid_ctxt *tidc;
-
-	if (!etmq->ready_chan_id)
-		return 0;
-
-	if (trace_chan_id)
-		*trace_chan_id = etmq->ready_chan_id;
-
-	tidc = cs_etm__etmq_get_traceid_ctxt(etmq, etmq->ready_chan_id);
-	if (!tidc)
-		return 0;
-
-	/* Acknowledge pending status */
-	etmq->ready_chan_id = 0;
-
 	/*
 	 * If there are no timestamps, use the TS from the AUX records to sort
 	 * in order of trace collection.
@@ -858,7 +836,7 @@ static void cs_etm__dump_event(struct cs_etm_queue *etmq,
 		ret = cs_etm_decoder__process_data_block(
 				etmq->decoder, buffer->offset,
 				&((u8 *)buffer->data)[buffer_used],
-				buffer->size - buffer_used, &consumed);
+				buffer->size - buffer_used, &consumed, NULL);
 		if (ret)
 			break;
 
@@ -1235,40 +1213,25 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
-/*
- * Decode up to the next timestamp or packet and add the queue to the heap. The
- * queue isn't added when there is no more data.
- */
-static int cs_etm__add_to_heap(struct cs_etm_queue *etmq)
+static int cs_etm__add_to_heap(struct cs_etm_queue *etmq,
+			       struct cs_etm_traceid_ctxt *tidc)
 {
 	struct cs_etm_auxtrace *etm = etmq->etm;
-	int ret;
 	unsigned int cs_queue_nr;
-	u8 trace_chan_id;
-	u64 cs_timestamp;
 
-	do {
-		ret = cs_etm__get_data_block(etmq);
-		if (ret <= 0)
-			return ret;
+	if (!tidc) {
+		struct int_node *inode = intlist__first(etmq->traceid_list);
 
-		ret = cs_etm__decode_data_block(etmq);
-		if (ret)
-			return ret;
-	} while (!etmq->ready_chan_id);
-
-	cs_timestamp = cs_etm__etmq_get_sort_timestamp(etmq, &trace_chan_id);
+		if (!inode)
+			return -EINVAL;
+		tidc = cs_etm__etmq_get_traceid_ctxt(etmq, inode->i);
+	}
+	if (!tidc)
+		return -ENOMEM;
 
-	/*
-	 * We have a timestamp.  Add it to the min heap to reflect when
-	 * instructions conveyed by the range packets of this traceID queue
-	 * started to execute.
-	 *
-	 * Note that any packets decoded above are still in the traceID's packet
-	 * queue and will be processed later.
-	 */
-	cs_queue_nr = TO_CS_QUEUE_NR(etmq->queue_nr, trace_chan_id);
-	return auxtrace_heap__add(&etm->heap, cs_queue_nr, cs_timestamp);
+	cs_queue_nr = TO_CS_QUEUE_NR(etmq->queue_nr, tidc->trace_chan_id);
+	return auxtrace_heap__add(&etm->heap, cs_queue_nr,
+				  cs_etm__etmq_get_sort_timestamp(etmq, tidc));
 }
 
 static inline int cs_etm__t32_instr_size(struct cs_etm_queue *etmq,
@@ -2493,6 +2456,7 @@ static int cs_etm__set_sample_flags(struct cs_etm_queue *etmq,
 		}
 		break;
 	case CS_ETM_CONTEXT:
+	case CS_ETM_TIMESTAMP:
 	case CS_ETM_EMPTY:
 	default:
 		break;
@@ -2501,22 +2465,19 @@ static int cs_etm__set_sample_flags(struct cs_etm_queue *etmq,
 	return 0;
 }
 
-static int cs_etm__decode_data_block(struct cs_etm_queue *etmq)
+static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
+				     struct cs_etm_traceid_ctxt **tidc)
 {
 	int ret = 0;
 	size_t processed = 0;
 
-	/*
-	 * Packets are decoded and added to the decoder's packet queue
-	 * until the decoder packet processing callback has requested that
-	 * processing stops or there is nothing left in the buffer.
-	 */
+	/* Stop at a packet, a timestamp update, or the end of the buffer. */
 	ret = cs_etm_decoder__process_data_block(etmq->decoder,
 						 etmq->offset,
 						 &etmq->buf[etmq->buf_used],
 						 etmq->buf_len,
-						 &processed);
-	if (ret)
+						 &processed, tidc);
+	if (ret < 0)
 		goto out;
 
 	etmq->offset += processed;
@@ -2528,81 +2489,64 @@ static int cs_etm__decode_data_block(struct cs_etm_queue *etmq)
 }
 
 static int cs_etm__process_traceid_ctxt(struct cs_etm_queue *etmq,
-					 struct cs_etm_traceid_ctxt *tidc)
+				 struct cs_etm_traceid_ctxt *tidc)
 {
 	int ret;
 
-	/* Process each packet in this chunk */
-	while (1) {
-		ret = cs_etm_decoder__get_packet(tidc, tidc->packet);
-		if (ret <= 0)
-			/*
-			 * Stop processing this chunk on
-			 * end of data or error
-			 */
-			break;
+	/*
+	 * Since packet addresses are swapped in packet
+	 * handling within below switch() statements,
+	 * thus setting sample flags must be called
+	 * prior to switch() statement to use address
+	 * information before packets swapping.
+	 */
+	ret = cs_etm__set_sample_flags(etmq, tidc);
+	if (ret < 0)
+		return ret;
 
+	switch (tidc->packet->sample_type) {
+	case CS_ETM_RANGE:
 		/*
-		 * Since packet addresses are swapped in packet
-		 * handling within below switch() statements,
-		 * thus setting sample flags must be called
-		 * prior to switch() statement to use address
-		 * information before packets swapping.
+		 * If the packet contains an instruction
+		 * range, generate instruction sequence
+		 * events.
 		 */
-		ret = cs_etm__set_sample_flags(etmq, tidc);
-		if (ret < 0)
-			break;
-
-		switch (tidc->packet->sample_type) {
-		case CS_ETM_RANGE:
-			/*
-			 * If the packet contains an instruction
-			 * range, generate instruction sequence
-			 * events.
-			 */
-			ret = cs_etm__sample(etmq, tidc);
-			if (ret)
-				goto out;
-			break;
-		case CS_ETM_CONTEXT:
-			/*
-			 * Update context but don't swap packet. Keep the
-			 * previous one for branch source address info, if
-			 * tracing the kernel the context packet will be emitted
-			 * between two ranges.
-			 */
-			ret = cs_etm__context(etmq, tidc);
-			if (ret)
-				goto out;
-			break;
-		case CS_ETM_EXCEPTION:
-			ret = cs_etm__exception(etmq, tidc);
-			if (ret)
-				goto out;
-			break;
-		case CS_ETM_EXCEPTION_RET:
-			/* The return annotates the preceding instruction range. */
-			break;
-		case CS_ETM_DISCONTINUITY:
-			/*
-			 * Discontinuity in trace, flush
-			 * previous branch stack
-			 */
-			cs_etm__flush(etmq, tidc);
-			break;
-		case CS_ETM_EMPTY:
-			/*
-			 * Should not receive empty packet,
-			 * report error.
-			 */
-			pr_err("CS ETM Trace: empty packet\n");
-			return -EINVAL;
-		default:
-			break;
-		}
+		ret = cs_etm__sample(etmq, tidc);
+		break;
+	case CS_ETM_CONTEXT:
+		/*
+		 * Update context but don't swap packet. Keep the
+		 * previous one for branch source address info, if
+		 * tracing the kernel the context packet will be emitted
+		 * between two ranges.
+		 */
+		ret = cs_etm__context(etmq, tidc);
+		break;
+	case CS_ETM_EXCEPTION:
+		ret = cs_etm__exception(etmq, tidc);
+		break;
+	case CS_ETM_EXCEPTION_RET:
+		/* The return annotates the preceding instruction range. */
+		break;
+	case CS_ETM_DISCONTINUITY:
+		/*
+		 * Discontinuity in trace, flush
+		 * previous branch stack
+		 */
+		cs_etm__flush(etmq, tidc);
+		break;
+	case CS_ETM_EMPTY:
+		/*
+		 * Should not receive empty packet,
+		 * report error.
+		 */
+		pr_err("CS ETM Trace: empty packet\n");
+		return -EINVAL;
+	case CS_ETM_TIMESTAMP:
+	default:
+		break;
 	}
 
-out:
 	return ret;
 }
 
@@ -2613,7 +2557,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 	u8 trace_chan_id;
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
-	struct cs_etm_traceid_ctxt *tidc;
+	struct cs_etm_traceid_ctxt *tidc, *decoded;
 	u64 queue_time;
 
 	while (1) {
@@ -2651,20 +2595,31 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 			goto out;
 		}
 
-		/*
-		 * Packets associated with this timestamp, if any, are already in
-		 * the etmq's traceID queue, so process them.
-		 */
-		ret = cs_etm__process_traceid_ctxt(etmq, tidc);
+		ret = cs_etm__decode_data_block(etmq, &decoded);
+		if (ret < 0)
+			goto out;
+		if (decoded) {
+			tidc = decoded;
+			ret = cs_etm__process_traceid_ctxt(etmq, tidc);
+			if (ret)
+				goto out;
+			goto add_to_heap;
+		}
+
+		ret = cs_etm__get_data_block(etmq);
 		if (ret < 0)
 			goto out;
 
 		/*
-		 * Add the next timestamp or decoded packets to the min heap.
-		 * Packets will be processed and synthesized during the next call
-		 * to cs_etm__process_traceid_ctxt() for this queue/traceID.
+		 * No more auxtrace_buffers to process in this etmq, simply
+		 * move on to another entry in the auxtrace_heap.
 		 */
-		ret = cs_etm__add_to_heap(etmq);
+		if (!ret)
+			continue;
+
+add_to_heap:
+		/* Schedule the next decode step after consuming the current packet. */
+		ret = cs_etm__add_to_heap(etmq, tidc);
 		if (ret)
 			goto out;
 	}
@@ -3312,7 +3267,19 @@ static int cs_etm__prime_heap(struct cs_etm_auxtrace *etm)
 		return 0;
 
 	for (i = 0; i < etm->queues.nr_queues; i++) {
-		ret = cs_etm__add_to_heap(etm->queues.queue_array[i].priv);
+		struct cs_etm_queue *etmq = etm->queues.queue_array[i].priv;
+
+		ret = cs_etm__get_data_block(etmq);
+		if (ret < 0)
+			return ret;
+		if (!ret)
+			continue;
+
+		/*
+		 * Add at 0 timestamp. The pop loop will decode the first
+		 * packet, find its timestamp and re-add.
+		 */
+		ret = cs_etm__add_to_heap(etmq, NULL);
 		if (ret)
 			return ret;
 	}
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index c41a7b5dd62f..5d9cc31b08d0 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -159,6 +159,7 @@ enum cs_etm_sample_type {
 	CS_ETM_EXCEPTION,
 	CS_ETM_EXCEPTION_RET,
 	CS_ETM_CONTEXT,
+	CS_ETM_TIMESTAMP,
 };
 
 enum cs_etm_isa {
@@ -257,7 +258,6 @@ struct cs_etm_traceid_ctxt {
 	struct ip_callchain *callchain;
 	struct cs_etm_packet *prev_packet;
 	struct cs_etm_packet *packet;
-	u32 packet_count;
 	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
 
 	ocsd_ex_level decode_el;
@@ -268,8 +268,6 @@ struct cs_etm_traceid_ctxt {
 int cs_etm__get_cpu(struct cs_etm_queue *etmq, u8 trace_chan_id, int *cpu);
 enum cs_etm_pid_fmt cs_etm__get_pid_fmt(struct cs_etm_queue *etmq);
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
-void cs_etm__etmq_set_traceid_ctxt_ready(struct cs_etm_queue *etmq,
-					  u8 trace_chan_id);
 struct cs_etm_traceid_ctxt
 *cs_etm__etmq_get_traceid_ctxt(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,

-- 
2.43.0

