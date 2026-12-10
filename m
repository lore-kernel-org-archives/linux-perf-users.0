Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919977;
	b=ITh5cIWz4Dk6NqQb8LprarUav0bcs3Tr8RuF5424LsxjOlTMseXU7ZJsMxUy7pVdlYAE
	 0mgOe979HTR8J8Eqj62rl35RBLR3UpRYnFUlUEtWJwpFfkO5kYfQyaUUdfasStHi650dV
	 rBOIL3h2QFYzYGZeviZ00aV09CHG+lmRN4ktUD5w+RS6RHXc5hVJsdwidEJTLRfqCzJk/
	 LPcKXXYtuCDVouiPM41MnzpqZZGsuttWvlXm0BjibdwT/KEycmdSJ/bjjBkYX/VJ8poul
	 9NCpkYoQFDI+pxmx1p0s6NXDPOz+rPC9B4oQJ55guEcMmNzsofijRK9zvCmc56wc4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=o2KB0UykWSVzHusAT6sNNx+WrWW3ka/fbVeTvuuY4L0=;
	b=K0pl3ztrD9ixzFEHutP2rgyft4j/z/V2aGT8dIcaGkves9BFdP2U0GDufa9odW75hxSs
	 kAc7sHmZcqTjUsNo35FAXRJzMWSdHEOkPPrAKKFD/wcl9DnmGLP4yc9f/Bi/1n4xycHSR
	 43/0ZgLAZdH1fcDQpUqxYLxrKIJZPbajmLm7nZEvb/sdVp58qEsTBOzx0AYFK36Kv/4G2
	 4qzG8UWm64jpT6uOaasonb/Ik4qhrxaxIdV8laJMR+eXUxpJFOsv90njIqlx2D1kEeN2M
	 UR/xPh/ipiTA6DXywN/rVLn418UgRYkbQ70YzppyLc20s5Gjl0oBrjDDESB19D1sfoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="AFED/YN9";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086CD60A260A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086CD60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFED/YN9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so68825e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919975; x=1797524775; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o2KB0UykWSVzHusAT6sNNx+WrWW3ka/fbVeTvuuY4L0=;
        b=AFED/YN9b21j+RxxXdDQCc3tkA8IrAkMW9BlVHdLbQ+qGMt6A/UC2/rxtSF6sPoIrB
         WLRMbN1LznsWiB7IY0DOXMs+3SEULVhSdMyHrmE8CxHbdlKXr2CgWNP7E7OyHIEW6EBe
         NU9PwhIDkz/Pr0VuAgnQC7eVbdAV9Zax0nMTwzOYjaymlqG6IMT0goYIXlJGaLgOjpFW
         9YjBs/8eejWpOqHO30ByGPSbkDn0gYNrccAiP/LvesTxraZnYvlXQ11+313YzeDOkW94
         Encs/ZVARuqjSMx7LHKTQy/JK114xKmpPg4urXJkRMe3fo3/7jIeyp9NbYmU+FVzhc14
         5vLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919975; x=1797524775;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o2KB0UykWSVzHusAT6sNNx+WrWW3ka/fbVeTvuuY4L0=;
        b=sDAQc6bN7PUtAsqMb9HoV2Y3JrBsCK6E6IEPbEfGXt4IJ7YeJ1AUWc8xprKlXvy8PR
         a6UMqbtwwyNQB3dBXwi9Uwlfrn0cdPp7dN5Ber4iEMKS36q0VBSdKmlUoXZisbzbx6y+
         vlDFLVyKYPzJkyBPqzHDVFL75ijnnTOYkQqWdgfHtpSBMOxMTUGy9bAS7ttW6tigoTl2
         KQPpTfz1S56C9rH7QbF9BHNlw8osZdo/VOk21hpp1yWn/JBwtOrPaH3q3Co/m75+9X+w
         7QwkbeOgcewK0NmaAVhOHlSWmIQ2km7ZZkOTu1t2jcs98AyqBVjWewkYqqcHpQ/LrMmA
         u53g==
X-Gm-Message-State: APuU4Z+MVoXZlF3APloymYA8b70UEn3asXS3G8dr57RH3pGlXRniquyf
	B/gp8hDNHGOAIsy8oQOukT9Uy+qpFoPDQt9U3OoT9J48+BRLWLOdcUpZO/GAuZ8MOfs=
X-Gm-Gg: AZFdTZdLPfCqebMwaJfEi9ROO1vipURX0E/bE66Wx2dgvGVjLmAKorixxneT21bfg2m
	quKHCUSD8Ct1o6GqbriO4q2lpNk6DB8jqI1q9Un6R0AKwOIEl9FsL6eEW/UoshdfyfoRsG6cZln
	z8l0nWkKn6MpyuTgrJBx4Vk4NFlace9A2dNZlFOsoqPmZIzPb8cdCPQ1N8X91UVCqd6ZBR2KSiO
	IHWAnfrZWl6+lD5yqHVh35mfn9cg8ecRME44vhdPJvFGkQxFiTiyI3JK71brcYtkV1kgUKcWFeL
	ykalUJ1wWg8Ln59dkYFe86ai8/Fdio0T+7FJa/SD8U9vFFMetHSqnH1LRXC/oW0o6PNz/XvJw5m
	t3xZriqqMH/q5yr1uR9xkYadRdI0ZgjeRB2XTowqZH49vqo50swiOTXiXaNaiH1pUWSAyldJZ7u
	s2bkU0esKUde7BA1Z6cdX5nXByxy5wdvWMklttomc3JDWUBJNzueBGZb2u5Ps7Pe0KKQEKjOrD9
	TIK8VTbyyDxFUr3LBi1xZXsY3K08W8qOUvjoTOBkEMQNSNdrB5qmNqVUzqC5CRpsI68jd8+xx1P
	YrQV9MbkhL/6gojtiLYiWfmszntpt1LC
X-Received: by 2002:a05:600c:828f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc0ed48007mr110094525e9.12.1796919975371;
        Thu, 10 Dec 2026 08:26:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:37 +0000
Subject: [PATCH v2 17/35] perf cs-etm: Don't buffer non-timestamped packets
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
Message-Id: <20261210-james-coresight-jit-v2-17-981dc795deb0@linaro.org>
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

We're going to use the same decode path for timestamped and not
timestamped, but we don't want to buffer non-timestamped trace
unnecessarily. Buffering is only for searching for a timestamp and doing
it when there are no timestamps only results in not generating samples
in trace order.

Let the backend know if timestamps are expected or not so it can decide
to buffer or not.

Rename pending_timestamp_chan_id because now it just means that a packet
is pending, either due to a timestamp being found or the first packet
decoded.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 50 +++++++++++--------------
 tools/perf/util/cs-etm.c                        | 23 ++++--------
 tools/perf/util/cs-etm.h                        |  4 +-
 3 files changed, 31 insertions(+), 46 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index d260d89453ef..895e85a1f54b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -259,27 +259,16 @@ cs_etm_decoder__init_def_logger_printing(struct cs_etm_decoder_params *d_params,
 	return 0;
 }
 
-static ocsd_datapath_resp_t
-cs_etm_decoder__do_soft_timestamp(struct cs_etm_queue *etmq,
-				  struct cs_etm_packet_queue *packet_queue,
-				  const uint8_t trace_chan_id)
+static void
+cs_etm_decoder__do_soft_timestamp(struct cs_etm_packet_queue *packet_queue)
 {
 	u64 estimated_ts;
 
-	/* No timestamp packet has been received, nothing to do */
-	if (!packet_queue->next_cs_timestamp)
-		return OCSD_RESP_CONT;
-
 	estimated_ts = packet_queue->cs_timestamp +
 			cs_etm_decoder__dec_instr_count_to_ns(&packet_queue->instr_count);
 
 	/* Estimated TS can never be higher than the next real one in the trace */
 	packet_queue->cs_timestamp = min(packet_queue->next_cs_timestamp, estimated_ts);
-
-	/* Tell the front end which traceid_queue needs attention */
-	cs_etm__etmq_set_traceid_queue_timestamp(etmq, trace_chan_id);
-
-	return OCSD_RESP_WAIT;
 }
 
 static ocsd_datapath_resp_t
@@ -358,7 +347,7 @@ cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
 	packet_queue->instr_count = 0;
 
 	/* Tell the front end which traceid_queue needs attention */
-	cs_etm__etmq_set_traceid_queue_timestamp(etmq, trace_chan_id);
+	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
 
 	/* Halt processing until we are being told to proceed */
 	return OCSD_RESP_WAIT;
@@ -437,10 +426,13 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 	packet_queue->packet_buffer[et].el = ocsd_EL_unknown;
 	packet_queue->packet_buffer[et].tid = -1;
 
-	if (packet_queue->packet_count == CS_ETM_PACKET_MAX_BUFFER - 1)
-		return OCSD_RESP_WAIT;
+	/* Keep decoding until a timestamp is hit or queue fills up */
+	if (cs_etm__has_timestamps(etmq) &&
+	    packet_queue->packet_count < CS_ETM_PACKET_MAX_BUFFER - 1)
+		return OCSD_RESP_CONT;
 
-	return OCSD_RESP_CONT;
+	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
+	return OCSD_RESP_WAIT;
 }
 
 static ocsd_datapath_resp_t
@@ -475,19 +467,19 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 
 	packet->last_instr_size = elem->last_instr_sz;
 
-	/*
-	 * The packet queue is full and we haven't seen a timestamp (had we
-	 * seen one the packet queue wouldn't be full).  Let the front end
-	 * deal with it.
-	 */
-	if (ret == OCSD_RESP_WAIT)
-		goto out;
-
 	packet_queue->instr_count += elem->num_instr_range;
-	/* Tell the front end we have a new timestamp to process */
-	ret = cs_etm_decoder__do_soft_timestamp(etmq, packet_queue,
-						trace_chan_id);
-out:
+
+	if (packet_queue->next_cs_timestamp) {
+		/*
+		 * Once a real timestamp has been received, every range can be
+		 * handed to the frontend without queueing using an estimated
+		 * soft timestamp.
+		 */
+		cs_etm_decoder__do_soft_timestamp(packet_queue);
+		cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
+		return OCSD_RESP_WAIT;
+	}
+
 	return ret;
 }
 
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index ba5cd047eddd..63d063668854 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -110,7 +110,7 @@ struct cs_etm_queue {
 	struct cs_etm_decoder *decoder;
 	struct auxtrace_buffer *buffer;
 	unsigned int queue_nr;
-	u8 pending_timestamp_chan_id;
+	u8 ready_chan_id;
 	enum cs_etm_format format;
 	u64 offset;
 	const unsigned char *buf;
@@ -568,17 +568,10 @@ static int cs_etm__process_aux_output_hw_id(struct perf_session *session,
 	return err;
 }
 
-void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id)
+void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
+					  u8 trace_chan_id)
 {
-	/*
-	 * When a timestamp packet is encountered the backend code
-	 * is stopped so that the front end has time to process packets
-	 * that were accumulated in the traceID queue.  Since there can
-	 * be more than one channel per cs_etm_queue, we need to specify
-	 * what traceID queue needs servicing.
-	 */
-	etmq->pending_timestamp_chan_id = trace_chan_id;
+	etmq->ready_chan_id = trace_chan_id;
 }
 
 /*
@@ -598,19 +591,19 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 {
 	struct cs_etm_packet_queue *packet_queue;
 
-	if (!etmq->pending_timestamp_chan_id)
+	if (!etmq->ready_chan_id)
 		return 0;
 
 	if (trace_chan_id)
-		*trace_chan_id = etmq->pending_timestamp_chan_id;
+		*trace_chan_id = etmq->ready_chan_id;
 
 	packet_queue = cs_etm__etmq_get_packet_queue(etmq,
-						     etmq->pending_timestamp_chan_id);
+						     etmq->ready_chan_id);
 	if (!packet_queue)
 		return 0;
 
 	/* Acknowledge pending status */
-	etmq->pending_timestamp_chan_id = 0;
+	etmq->ready_chan_id = 0;
 
 	/*
 	 * If there are no timestamps, use the TS from the AUX records to sort
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 9e842f1be9fc..71b1ef321625 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -270,8 +270,8 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 				       u8 trace_chan_id, ocsd_ex_level el,
 				       pid_t tid);
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
-void cs_etm__etmq_set_traceid_queue_timestamp(struct cs_etm_queue *etmq,
-					      u8 trace_chan_id);
+void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
+					  u8 trace_chan_id);
 struct cs_etm_packet_queue
 *cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,

-- 
2.43.0

