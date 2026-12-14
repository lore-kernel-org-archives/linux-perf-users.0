Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260545;
	b=QPZxpGS/s/K8DjiMbW/BBDtfLBHYy/MvyHKBgN4VIuflhhvmxXhSVqtxE28usGxAe7a+
	 CUsIRGS64XhVJxgFMtG3TDNn3OxJkw/4RutFzZAZmtUBwd8rPZuA1aCmKs5lBFBIb5FKL
	 uW3r9zmtRuqoQ/yG0Y/ImuRFf9WFOHRXHAPDgQX20DnjsIXXFOM9UmMGRt80ytSrk8/mz
	 ncs+Q18h3MvduoN2XK1DmT3BbRlglEqucHVszhnXFMPFhUYbhahVQ+SVqBDMilnmiA4Vn
	 p0TiipOVBoByEgt1pgJTxKzR08GYED1vsV3jLtSvYuJ1j4nkvDyAiSzyy4qUXWR0uNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
	b=Ldv9dOPpJK4cZg4egK44eC9zV7NtufUgncEmUPJNJXo6sZvETvYQp+Nm2RYnnSgaKG2X
	 WLamoCWBtOJNtCwYIx3j+/Bjori6401dd+s3NH6gfqi1c0eoLXNG7uD7owgTjj3YKoiEF
	 EMiTbOaZhQnxvNcpnoO1UjYDfKhNsJjQpDyL1RFJdqh4IKDKpEHplQhwNfvXkz2zayNsZ
	 yUxWUDDFHdA0q/QZUNN+a5XoORIdmAawBQgSZ14cQed22buBCUtRevdvr/kMMMKbQt85M
	 9UTqOGIDsSShWmBYV8pEOZmfP+xZXzu0/oZZAE5IJksSlHbLHPrW1jS2Fyhrfo40v8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wh3jLLdK;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A795460A260D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A795460A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wh3jLLdK
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so15761375e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260543; x=1797865343; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
        b=wh3jLLdKKOBqR7CEp4weAMSgkNNW5hKb9HE45Xmci2c3HkSn3iFEJY4GI1oY55hUiF
         BRMEz35r0mU3T2de0aT6Gr0ir7AIYlohT0XwYJkK/jvGrehDfmaDWkczKUKryqUqG+ig
         1lb/IPRBnosibEhXJTDie3reOTE9d53MKikV032MJG/5zrJ70s3DxjY1kGB+P9/An9Gt
         uwt15Jo2FfDGHVefD0cjqvHOYkno+Lw4LoeM0n76RK6hyNtrroT83xZVnwlxBdybRmvZ
         nMgfcrMW05t8YBsUEm4bab7dVcRUE0rasnsKYFdDNyMxBY5k2Of6DnwY75DmgW/Z+2OP
         zbqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260543; x=1797865343;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vC3gLHKPOfsBFP6Nxq8zHn6LE7mSd72uRcTG3/IHXwM=;
        b=fdgaw5+/ohzD8zhauUYegTg3bviovJNlp1wFyHXBhocgZxCZIRg33PLmUaQIk0pVc5
         /9TPZy/hUYVO6sgQK7gQ0vgqSzz58lYqc6aOvwBHgFihhAXxRK+mPfdpJSd+cjSs6+Th
         DQhWxfB6Ad5hm9uPFZ3oe4m5xD413m5Knlo6LmkvrmmQs26YjYChLnJljcKhhfYI3oZS
         IaY3Q1mxi8gF0WVMMTirHiJ0AcmroNf356n29MdfR1tK8ZXP+m4lw9MV0IYqCS7FuLl6
         6hXUTX4My45jtIzyj0x1tcWBNU2on1eHqXqZkb9pnDFbydlZ74hBEPsGR4agtQGKRBiE
         mAVA==
X-Gm-Message-State: APuU4Z82DNn6plAhSh0NllSmM14DU0uhBpHCqZnXvSPqtM6fm5ykKcu6
	ugLfGTyCNYZirVQJ22QbXhUKfl1JVmmoNxmUGwqZGf2AuzbnB4pmUCfDJDVGHn/hMYFtAuDUhJf
	XscBq
X-Gm-Gg: AZFdTZcmXeBNrhBnu18ZZFCcmUPsGG0qNsD3uLeD3AWLSKMEUoFJWu5iMBDQb80zmDy
	avXLphbAvL+2GXxteY9yGUYha3GVqgUfp3ETEVX0RZdCHi/PGQdodCOFH/CxjlslYtVX0S5tVER
	z0p9TfVaSQ14rzOwuiX4Me4Lj0w9sBil0+Uf1c93F0NeKuLlzoufox0dpPHI9k4ieRdQvXnIUv1
	n4IQYpc+NwGRjsfz2Dz5GtKkUOuq7D5KJ4iZJwWiDFlTMUGDyO+cDp6a00hE87P+lEPU0H9Ctjb
	5VoDt9St6yZPM3QlkyoCNDc31+uvNmmdgtKEr8RBLK1z40JnAkBqVECARSq56GN+HjVnj3XGD2c
	uYUdRDDq2R1ON2bL5trwYaDgTlBKGPR+3S94jKl2KcNfhhK99GZLYHXtqiZzh0owWGNug/jaGKQ
	87bainH7cy0v+AX47A1hCcnhw0vVWmxY8ADKvcU6VtpLkNcJjeEqGEUbb66nBK3OqIH2xCBF3SJ
	zJP1bMx0SmM+C9bPSO1stEI5Xw4xTtpO4FHUucWYiRoDggc43/a46MthQ8hRaQOHlw2r6ky0P6H
	tVai2eCEUKtebFfUGkbu12FNM2XAr/c+
X-Received: by 2002:a05:600c:4e47:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bc9068fdcbmr91918335e9.17.1797260542918;
        Mon, 14 Dec 2026 07:02:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:23 +0000
Subject: [PATCH v3 18/36] perf cs-etm: Don't buffer non-timestamped packets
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
Message-Id: <20261214-james-coresight-jit-v3-18-ded477841da5@linaro.org>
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
index 80fcdda324a5..b6cd263be7cc 100644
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

