Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260562;
	b=AC8SsyPcRa5EZeP+v0JbW4AAeKJQW0TWzsOqa/Le5hQZAUgDK541qZex71K6tocSRhR0
	 04CiwXJZDr8AXufYKnmAZSfXvcMpOr9ELVnYVFsMMwWmRxb4KIh8FdYz95oS0K/r6PM8A
	 T0XLLlInrITJXZWPw/k1qavTIwovoqH0oQGurkSsO8MYpVlr3GrL/tPGRKyVgSawsJ8Md
	 kD0uOW306iSpbf8HAdK6+Mrly8A+AtHbnspxvB4AqRfjod46We+eChOChUpEKTiLOt9/E
	 iVzKI15tyDmYULjpl5+hnWDtV/b5d/sGGiUp+EVWbsSbWmS8v270CnCC388Dmwmi+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=cdDqH+lhP6oSDoshdcku4M1HSumkPRjAOj6w5ynsikg=;
	b=JaqXqKmCqfm7YuB3WQYJO/ReqHlswKQVdapc2Z/bwR+tk6bHLPVpRhV7pf96YJbkKsbC
	 CRoXAxN0Lq4ZzR9qzWE04DkluEzl2o3j3G9QYYw4IiiiEOXDe4dHtRbqgIWY6ThjnFWHz
	 dkJeggdoM2kbqd6HUzjyAbOz4gvhjx9yBPOmR16OgHE5t3nky8WppJLSmYYv5UPwDH5+f
	 XLIhVtVErYFsDiTZirryECnvJwl2q0ixvk96dOixP5lYf+rFTOfAw8sgbFJLzPkpUKmWY
	 jE6A8QJkK2nRixVdgqo/36Ji3RMBjGsM/xMcHfwcObh7xDpnF1pIEbNFvTn0oqUKYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cUWmhfjm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16ED0606A339
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16ED0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cUWmhfjm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1166985e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260559; x=1797865359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdDqH+lhP6oSDoshdcku4M1HSumkPRjAOj6w5ynsikg=;
        b=cUWmhfjmgGtCQ6iXl6toSAeQA8jPQdDpDehz5V6+OrZ6vlrQ6/qz1JHQ6hDKuCswiy
         I9IvqNyo7OXt6CPZVfztTyA6Iuz39iYsL25niRK+TVZ6GBdJl3sd5yAj5q8vbiTFhBJx
         nKPYNYEB6SvSjlACwvHPgIdl8DVWx15i6buXFKSXlpfBd6hDBK9cii5PIgwP67wR5To0
         VvUBsRIz3yAW4zyw9N1eMdQvDsWQrlhfrhTZMmOCYGoeUd1JQTwpaB84rGboYu+Y/dt5
         ji7aUpY09VDp/1RytEKyG1Lpab3bznUykzMZBDvTID9spN8GM+dmeoa4fggIVgtZZsgJ
         L80Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260559; x=1797865359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdDqH+lhP6oSDoshdcku4M1HSumkPRjAOj6w5ynsikg=;
        b=sER38mLJplIPLzoSp0xmUHlHodkT5c8mb3hd+C1ZJ+Tu9Kdj27d4w3Jm80b8IffVDv
         JG/cZ+wdW2eYEHAxtri+UUaVukJGPBZtBP8bmloKdWjI+2HCpOXPq/oZCJug9ojWACQw
         BSjt/TYqgexsYo2Gwxq6QICYpr/FWBOousf/5+L3x+qAjdwDN30UoTM8+zEoA1Hyu7yj
         mKIFljnnydqJQLp6zF2JjYGj1HRXbnARcwq4mc7fGdcBcGjMUgdi9c6exlYNTTGJdGYa
         aQ3ZEovtHwvdy7zQxmnr9eqnbbW67MSWpjDJTnLTrranUyIOag8RWQb3Mo7YcFm2OcO8
         7xpQ==
X-Gm-Message-State: APuU4Z9E7cTE4pWQybMq3nIP1fbRd/DZ4Nri+EIkZz7trPcFnd/86FQS
	rHSTfJiM8FMvs5lNKy9rQbNuO7dyK3X+6m1UZIcY2YG6j3B0WuZBjktqBMSA1HOhbS1taLvsPHy
	ZNPRn
X-Gm-Gg: AZFdTZfPDXo6rMVqCFaLRLolqpSiW+k/mH328eJMARY1A8uIlipI5DM2Rwe3UwEvmQX
	6ncVr/oWBMtfe/8uYOteaYJ3lhTweaOykfZ7OQzLwSbDYibpMJrVkBjlE+XNk+6W2zOmefRonwd
	pSuEXWO6g8ckOss5lF0YQBbe9/ba4BPNZw41+E3O7WJsdJ1/8YB1MfELvm3BwokBD3deH3VEeBr
	YiESd6tf0zMP+C2yvnBGASm6JR0GfBgsaR2YVR0qp9O3M3WGb8kHNOzrhlLie42z3tpfbaR1t+5
	mCrIR9CGb0AFOAxxU+pZGf507nY61eBfiQ+KKVo0iNKbnhK+FkmsdtIcA1HxSqO7rqWOLMpRrbl
	RZ7HIlyng1V3LZa5GmG1dlASzKsc0muTo1gZLsHljBUbZt+qumN5/xqeOTHMEoBgO2oNmdRIQja
	vFYRQsZvPB+r9uma92/44rkzJU6gp9U3h2RmwnvOh6rO6fUevB3RTTPyCDCjkU5mArSYnB+erNP
	uirR7OVZVzwRMI1CkxwDBZG+v7pkTtPF9atZ6uRzQtDkY/B4LXC5INqkXKjN1bsHXagVd0wGkqD
	4bOAcgNd0wZnOIdphG6zWAoDQRvZ4KXfAA==
X-Received: by 2002:a05:600d:8645:20b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd896c3326mr4788265e9.16.1797260555845;
        Mon, 14 Dec 2026 07:02:35 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:35 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:34 +0000
Subject: [PATCH v3 29/36] perf cs-etm: Use OpenCSD's re-ordered timestamps
 option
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
Message-Id: <20261214-james-coresight-jit-v3-29-ded477841da5@linaro.org>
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

Use OpenCSD's context timestamp option to search ahead for the next
timestamp after each context, so the time is known before the frontend
needs to look up the thread and mappings for the new context. This means
that we can always process contexts and MMAPs at their correct time
in relation to Perf events.

Re-work the decode loop because now FLUSH before resetting isn't enough.
Flushing doesn't cancel active timestamp searches, so we need to send
EOT to cancel them and force a "full flush".

Further simplify the heap popping function by dropping the trace ID from
the heap and only storing the queue number. We never used the heap to
re-order between individual trace ID streams anyway, and now that the
decoder returns last decoded context directly, storing the ID in the
heap does nothing.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  77 ++++++---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |   3 +-
 tools/perf/util/cs-etm.c                        | 204 ++++++++++--------------
 tools/perf/util/cs-etm.h                        |   1 +
 4 files changed, 145 insertions(+), 140 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index 512e7ae1490c..35a607b4cff3 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -40,6 +40,7 @@ struct cs_etm_decoder {
 	dcd_tree_handle_t dcd_tree;
 	cs_etm_mem_cb_type mem_access;
 	ocsd_datapath_resp_t prev_return;
+	bool eot_sent;
 	const char *decoder_name;
 	struct cs_etm_traceid_ctxt *traceid_ctxt;
 };
@@ -73,11 +74,12 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 	return 0;
 }
 
-int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
+static int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 {
 	ocsd_datapath_resp_t dp_ret;
 
 	decoder->prev_return = OCSD_RESP_CONT;
+	decoder->eot_sent = false;
 	decoder->suppress_printing = true;
 	dp_ret = ocsd_dt_process_data(decoder->dcd_tree, OCSD_OP_RESET,
 				      0, 0, NULL, NULL);
@@ -210,11 +212,12 @@ cs_etm_decoder__init_def_logger_printing(struct cs_etm_decoder_params *d_params,
 }
 
 static int
-cs_etm_decoder__do_hard_timestamp(struct cs_etm_queue *etmq,
+cs_etm_decoder__do_hard_timestamp(struct cs_etm_decoder *decoder,
 				  const ocsd_generic_trace_elem *elem,
 				  const uint8_t trace_chan_id,
 				  const ocsd_trc_index_t indx)
 {
+	struct cs_etm_queue *etmq = decoder->data;
 	struct cs_etm_traceid_ctxt *tidc;
 	u64 converted_timestamp;
 
@@ -490,7 +493,7 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 		 * Do timestamps if we're not ignoring them, otherwise get the
 		 * next packet.
 		 */
-		ret = cs_etm_decoder__do_hard_timestamp(etmq, elem,
+		ret = cs_etm_decoder__do_hard_timestamp(decoder, elem,
 							trace_chan_id,
 							indx);
 	} else if (type == OCSD_GEN_TRC_ELEM_PE_CONTEXT) {
@@ -506,6 +509,8 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_trace_elem_printer(
 
 	/* Save what trace ID ctxt was processed last */
 	decoder->traceid_ctxt = tidc;
+	/* Every packet type gets the last seen timestamp */
+	tidc->packet->timestamp = tidc->cs_timestamp;
 
 	/* Break out of decoding to let the front end handle the packet */
 	return OCSD_RESP_WAIT;
@@ -554,6 +559,15 @@ cs_etm_decoder__create_etm_decoder(struct cs_etm_decoder_params *d_params,
 		decode_flags |= OCSD_OPFLG_N_UNCOND_DIR_BR_CHK | OCSD_OPFLG_CHK_RANGE_CONTINUE |
 				ETM4_OPFLG_PKTDEC_AA64_OPCODE_CHK;
 #endif
+		/*
+		 * Ask OpenCSD to copy the next timestamp to just before each
+		 * context. Only ETMv4 and ETE support this and it requires
+		 * timestamps.
+		 */
+		if (cs_etm__has_timestamps(decoder->data) &&
+		    (t_params->protocol == CS_ETM_PROTO_ETMV4i ||
+		     t_params->protocol == CS_ETM_PROTO_ETE))
+			decode_flags |= ETM4_OPFLG_PKTDEC_CONTEXT_TS;
 		if (ocsd_dt_create_decoder(decoder->dcd_tree,
 					   decoder->decoder_name,
 					   decode_flags,
@@ -639,43 +653,61 @@ cs_etm_decoder__new(int decoders, struct cs_etm_decoder_params *d_params,
 	return NULL;
 }
 
+/*
+ * Decode until a packet is returned. If @reset is set, flush packets when data
+ * is used up then reset the decoder. The packet decoded is returned in @tidc,
+ * which is NULL when there was no data left.
+ */
 int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 				       u64 indx, const u8 *buf,
-				       size_t len, size_t *consumed,
+				       size_t len, bool reset, size_t *consumed,
 				       struct cs_etm_traceid_ctxt **tidc)
 {
 	int ret = 0;
 	ocsd_datapath_resp_t cur = OCSD_RESP_CONT;
 	ocsd_datapath_resp_t prev_return = decoder->prev_return;
+	ocsd_datapath_op_t op = OCSD_OP_DATA;
 	size_t processed = 0;
 	u32 count;
 
 	decoder->traceid_ctxt = NULL;
 
-	/* Drain buffered output even if the last input byte was consumed. */
-	while (processed < len || OCSD_DATA_RESP_IS_WAIT(prev_return)) {
+	while (1) {
 		if (OCSD_DATA_RESP_IS_WAIT(prev_return)) {
-			cur = ocsd_dt_process_data(decoder->dcd_tree,
-						   OCSD_OP_FLUSH,
-						   0,
-						   0,
-						   NULL,
-						   NULL);
-		} else if (OCSD_DATA_RESP_IS_CONT(prev_return)) {
-			cur = ocsd_dt_process_data(decoder->dcd_tree,
-						   OCSD_OP_DATA,
-						   indx + processed,
-						   len - processed,
-						   &buf[processed],
-						   &count);
-			processed += count;
+			/*
+			 * From OpenCSD programmers guide: "After a WAIT, the
+			 * input side must respond with flush operations, until
+			 * a CONT is seen again".
+			 */
+			op = OCSD_OP_FLUSH;
+		} else if (processed < len) {
+			/* Must be CONT and we have more data, so feed more. */
+			op = OCSD_OP_DATA;
+		} else if (reset && !decoder->eot_sent) {
+			/*
+			 * Data used up, send end of trace if we're planning to
+			 * reset. This triggers a full flush, even of streams
+			 * with ongoing timestamp searches.
+			 */
+			op = OCSD_OP_EOT;
+			decoder->eot_sent = true;
 		} else {
-			ret = -EINVAL;
+			/* Data used up and EOT has completed */
+			if (reset && cs_etm_decoder__reset(decoder))
+				ret = -EINVAL;
 			break;
 		}
 
+		count = 0;
+		cur = ocsd_dt_process_data(decoder->dcd_tree, op,
+					   indx + processed,
+					   len - processed,
+					   &buf[processed],
+					   &count);
+		processed += count;
+
 		/* Return to the input code if processing was paused. */
-		if (OCSD_DATA_RESP_IS_WAIT(cur))
+		if (OCSD_DATA_RESP_IS_WAIT(cur) || OCSD_DATA_RESP_IS_FATAL(cur))
 			break;
 
 		prev_return = cur;
@@ -683,6 +715,7 @@ int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 
 	decoder->prev_return = cur;
 	*consumed = processed;
+	/* Pass last decoded context back to frontend */
 	if (tidc)
 		*tidc = decoder->traceid_ctxt;
 	if (OCSD_DATA_RESP_IS_FATAL(cur))
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index afe9a466986a..663e3bbb2e2c 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -89,7 +89,7 @@ enum cs_etm_decoder_operation {
 
 int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
 				       u64 indx, const u8 *buf,
-				       size_t len, size_t *consumed,
+				       size_t len, bool reset, size_t *consumed,
 				       struct cs_etm_traceid_ctxt **tidc);
 
 struct cs_etm_decoder *
@@ -104,7 +104,6 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      cs_etm_mem_cb_type cb_func);
 
 
-int cs_etm_decoder__reset(struct cs_etm_decoder *decoder);
 const char *cs_etm_decoder__get_name(struct cs_etm_decoder *decoder);
 
 #endif /* INCLUDE__CS_ETM_DECODER_H__ */
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 4010daf10343..a77a48c22396 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -79,6 +79,8 @@ enum cs_etm_format {
 struct cs_etm_queue {
 	struct cs_etm_auxtrace *etm;
 	struct cs_etm_decoder *decoder;
+	/* current packet/context */
+	struct cs_etm_traceid_ctxt *tidc;
 	struct auxtrace_buffer *buffer;
 	unsigned int queue_nr;
 	enum cs_etm_format format;
@@ -101,8 +103,8 @@ struct cs_etm_queue {
 static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp);
 static int cs_etm__flush_queues(struct cs_etm_auxtrace *etm);
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq);
-static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
-				     struct cs_etm_traceid_ctxt **tidc);
+static int cs_etm__decode_packet(struct cs_etm_queue *etmq,
+				 struct cs_etm_traceid_ctxt **tidc);
 static int cs_etm__metadata_get_trace_id(u8 *trace_chan_id, u64 *cpu_metadata);
 static u64 *get_cpu_data(struct cs_etm_auxtrace *etm, int cpu);
 static int cs_etm__metadata_set_trace_id(u8 trace_chan_id, u64 *cpu_metadata);
@@ -110,16 +112,6 @@ static int cs_etm__metadata_set_trace_id(u8 trace_chan_id, u64 *cpu_metadata);
 /* PTMs ETMIDR [11:8] set to b0011 */
 #define ETMIDR_PTM_VERSION 0x00000300
 
-/*
- * A struct auxtrace_heap_item only has a queue_nr and a timestamp to
- * work with.  One option is to modify to auxtrace_heap_XYZ() API or simply
- * encode the etm queue number as the upper 16 bit and the channel as
- * the lower 16 bit.
- */
-#define TO_CS_QUEUE_NR(queue_nr, trace_chan_id)	\
-		      (queue_nr << 16 | trace_chan_id)
-#define TO_QUEUE_NR(cs_queue_nr) (cs_queue_nr >> 16)
-#define TO_TRACE_CHAN_ID(cs_queue_nr) (cs_queue_nr & 0x0000ffff)
 #define SINK_UNSET ((u32) -1)
 #define MAX_TIMESTAMP (~0ULL)
 
@@ -543,32 +535,6 @@ static int cs_etm__process_aux_output_hw_id(struct perf_session *session,
 	return err;
 }
 
-/*
- * Timestamp used to order sample generation between queues.
- *
- * This can either be a virtual or non-virtual CoreSight timestamp value, or the
- * kernel time from the AUX record if there are no timestamps. The only
- * requirement is that it's the same timebase between queues so comparisons
- * work, the absolute value isn't important.
- *
- * This is not the same as the timestamp assigned to synthesized samples
- * (cs_etm__resolve_sample_time()) and may be zero before a timestamp is
- * received, at which point sample generation is still un-ordered.
- */
-static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
-					struct cs_etm_traceid_ctxt *tidc)
-{
-	/*
-	 * If there are no timestamps, use the TS from the AUX records to sort
-	 * in order of trace collection.
-	 */
-	if (!etmq->etm->has_timestamps)
-		return etmq->buffer->time;
-
-	/* Use the last trace timestamp, or zero if none has been found yet. */
-	return tidc->cs_timestamp;
-}
-
 static int cs_etm__init_traceid_ctxt(struct cs_etm_queue *etmq,
 				      struct cs_etm_traceid_ctxt *tidc,
 				      u8 trace_chan_id)
@@ -836,14 +802,12 @@ static void cs_etm__dump_event(struct cs_etm_queue *etmq,
 		ret = cs_etm_decoder__process_data_block(
 				etmq->decoder, buffer->offset,
 				&((u8 *)buffer->data)[buffer_used],
-				buffer->size - buffer_used, &consumed, NULL);
+				buffer->size - buffer_used, true, &consumed, NULL);
 		if (ret)
 			break;
 
 		buffer_used += consumed;
 	} while (buffer_used < buffer->size);
-
-	cs_etm_decoder__reset(etmq->decoder);
 }
 
 static int cs_etm__flush_events(struct perf_session *session,
@@ -1213,25 +1177,24 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
-static int cs_etm__add_to_heap(struct cs_etm_queue *etmq,
-			       struct cs_etm_traceid_ctxt *tidc)
+static int cs_etm__add_to_heap(struct cs_etm_queue *etmq, u64 timestamp)
 {
 	struct cs_etm_auxtrace *etm = etmq->etm;
-	unsigned int cs_queue_nr;
 
-	if (!tidc) {
-		struct int_node *inode = intlist__first(etmq->traceid_list);
+	/*
+	 * Use collection time only when trace timestamps are unavailable or
+	 * disabled. Otherwise keep the last trace timestamp, or zero until
+	 * one is found.
+	 */
+	if (!etm->has_timestamps)
+		timestamp = etmq->buffer->time;
 
-		if (!inode)
-			return -EINVAL;
-		tidc = cs_etm__etmq_get_traceid_ctxt(etmq, inode->i);
-	}
-	if (!tidc)
-		return -ENOMEM;
+	return auxtrace_heap__add(&etm->heap, etmq->queue_nr, timestamp);
+}
 
-	cs_queue_nr = TO_CS_QUEUE_NR(etmq->queue_nr, tidc->trace_chan_id);
-	return auxtrace_heap__add(&etm->heap, cs_queue_nr,
-				  cs_etm__etmq_get_sort_timestamp(etmq, tidc));
+static void cs_etm__end_queue(struct cs_etm_queue *etmq)
+{
+	etmq->buf = NULL;
 }
 
 static inline int cs_etm__t32_instr_size(struct cs_etm_queue *etmq,
@@ -1450,12 +1413,12 @@ u64 cs_etm__convert_sample_time(struct cs_etm_queue *etmq, u64 cs_timestamp)
 }
 
 static inline u64 cs_etm__resolve_sample_time(struct cs_etm_queue *etmq,
-					       struct cs_etm_traceid_ctxt *tidc)
+					       struct cs_etm_packet *packet)
 {
 	struct cs_etm_auxtrace *etm = etmq->etm;
 
 	if (etm->has_virtual_ts)
-		return tidc->cs_timestamp;
+		return packet->timestamp;
 
 	/*
 	 * Timestamps were disabled or no virtual TS. All samples are assigned
@@ -1557,7 +1520,7 @@ static int cs_etm__synth_instruction_sample(struct cs_etm_queue *etmq,
 	event->sample.header.size = sizeof(struct perf_event_header);
 
 	/* Set time field based on etm auxtrace config. */
-	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
+	sample.time = cs_etm__resolve_sample_time(etmq, packet);
 
 	sample.ip = addr;
 	sample.pid = thread__pid(tidc->thread);
@@ -1653,7 +1616,7 @@ static int cs_etm__synth_branch_sample(struct cs_etm_queue *etmq,
 	event->sample.header.size = sizeof(struct perf_event_header);
 
 	/* Set time field based on etm auxtrace config. */
-	sample.time = cs_etm__resolve_sample_time(etmq, tidc);
+	sample.time = cs_etm__resolve_sample_time(etmq, tidc->packet);
 
 	sample.ip = ip;
 	sample.pid = thread__pid(tidc->thread);
@@ -2045,20 +2008,6 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	if (!etmq->buf_len)
 		return 0;
 
-	/*
-	 * We cannot assume consecutive blocks in the data file
-	 * are contiguous, reset the decoder to force re-sync.
-	 */
-	ret = cs_etm_decoder__reset(etmq->decoder);
-	if (ret)
-		return ret;
-
-	/*
-	 * Since the decoder is reset, this causes a global trace
-	 * discontinuity. Flush all thread stacks.
-	 */
-	cs_etm__flush_all_stack(etmq);
-
 	/*
 	 * When the TID on the trace buffer changes in per-thread mode, use it
 	 * to re-initialise the thread on the context associated with that CPU.
@@ -2465,17 +2414,27 @@ static int cs_etm__set_sample_flags(struct cs_etm_queue *etmq,
 	return 0;
 }
 
-static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
-				     struct cs_etm_traceid_ctxt **tidc)
+/*
+ * Decode the next packet and put its context in tidc.
+ */
+static int cs_etm__decode_packet(struct cs_etm_queue *etmq,
+				 struct cs_etm_traceid_ctxt **tidc)
 {
 	int ret = 0;
 	size_t processed = 0;
 
+	/*
+	 * We cannot assume consecutive blocks in the data file are
+	 * contiguous, reset the decoder at the end of each one to force
+	 * re-sync.
+	 */
+	bool reset = true;
+
 	/* Stop at a packet, a timestamp update, or the end of the buffer. */
 	ret = cs_etm_decoder__process_data_block(etmq->decoder,
 						 etmq->offset,
 						 &etmq->buf[etmq->buf_used],
-						 etmq->buf_len,
+						 etmq->buf_len, reset,
 						 &processed, tidc);
 	if (ret < 0)
 		goto out;
@@ -2484,6 +2443,13 @@ static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
 	etmq->buf_used += processed;
 	etmq->buf_len -= processed;
 
+	/*
+	 * No packet means the buffer is finished and the decoder was reset.
+	 * This causes a global trace discontinuity. Flush all thread stacks.
+	 */
+	if (reset && !*tidc)
+		cs_etm__flush_all_stack(etmq);
+
 out:
 	return ret;
 }
@@ -2493,6 +2459,10 @@ static int cs_etm__process_traceid_ctxt(struct cs_etm_queue *etmq,
 {
 	int ret;
 
+	/* A timestamp update only reschedules decoding; it consumes no trace. */
+	if (tidc->packet->sample_type == CS_ETM_TIMESTAMP)
+		return 0;
+
 	/*
 	 * Since packet addresses are swapped in packet
 	 * handling within below switch() statements,
@@ -2533,7 +2503,7 @@ static int cs_etm__process_traceid_ctxt(struct cs_etm_queue *etmq,
 		 * Discontinuity in trace, flush
 		 * previous branch stack
 		 */
-		cs_etm__flush(etmq, tidc);
+		ret = cs_etm__flush(etmq, tidc);
 		break;
 	case CS_ETM_EMPTY:
 		/*
@@ -2553,11 +2523,11 @@ static int cs_etm__process_traceid_ctxt(struct cs_etm_queue *etmq,
 static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 {
 	int ret = 0;
-	unsigned int cs_queue_nr, queue_nr;
-	u8 trace_chan_id;
+	unsigned int queue_nr;
+	u64 cs_timestamp;
 	struct auxtrace_queue *queue;
 	struct cs_etm_queue *etmq;
-	struct cs_etm_traceid_ctxt *tidc, *decoded;
+	struct cs_etm_traceid_ctxt *heap_tidc;
 	u64 queue_time;
 
 	while (1) {
@@ -2565,61 +2535,63 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
 			break;
 
 		/* Take the entry at the top of the min heap */
-		cs_queue_nr = etm->heap.heap_array[0].queue_nr;
-		queue_nr = TO_QUEUE_NR(cs_queue_nr);
-		trace_chan_id = TO_TRACE_CHAN_ID(cs_queue_nr);
+		queue_nr = etm->heap.heap_array[0].queue_nr;
+		cs_timestamp = etm->heap.heap_array[0].ordinal;
 		queue = &etm->queues.queue_array[queue_nr];
 		etmq = queue->priv;
 
-		/* Don't go further than the trace timestamp or collection time */
-		queue_time = etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
+		/*
+		 * Non-virtual timestamps only order queues against each other,
+		 * wait for the buffer collection time before decoding. The heap
+		 * is still sorted by trace timestamp, so a queue at the top
+		 * with a later collection time can hold back other queues. This
+		 * only delays decoding, which is the trade-off for keeping
+		 * trace ordered between queues.
+		 */
+		queue_time = etm->has_virtual_ts ? cs_timestamp :
 						   etmq->buffer->time;
 		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
 		if (timestamp != MAX_TIMESTAMP && queue_time >= timestamp)
 			break;
 
 		/*
-		 * Remove the top entry from the heap since we are about
-		 * to process it.
+		 * Remove the top entry from the heap since we are about to
+		 * process it.
 		 */
 		auxtrace_heap__pop(&etm->heap);
 
-		tidc  = cs_etm__etmq_get_traceid_ctxt(etmq, trace_chan_id);
-		if (!tidc) {
-			/*
-			 * No traceID queue has been allocated for this traceID,
-			 * which means something somewhere went very wrong.  No
-			 * other choice than simply exit.
-			 */
-			ret = -EINVAL;
-			goto out;
-		}
-
-		ret = cs_etm__decode_data_block(etmq, &decoded);
-		if (ret < 0)
-			goto out;
-		if (decoded) {
-			tidc = decoded;
-			ret = cs_etm__process_traceid_ctxt(etmq, tidc);
+		/* Process what was already on the heap */
+		heap_tidc = etmq->tidc;
+		etmq->tidc = NULL;
+		if (heap_tidc) {
+			ret = cs_etm__process_traceid_ctxt(etmq, heap_tidc);
 			if (ret)
 				goto out;
-			goto add_to_heap;
 		}
 
-		ret = cs_etm__get_data_block(etmq);
+		/* Get the next packet to insert back into the heap */
+		ret = cs_etm__decode_packet(etmq, &etmq->tidc);
 		if (ret < 0)
 			goto out;
 
-		/*
-		 * No more auxtrace_buffers to process in this etmq, simply
-		 * move on to another entry in the auxtrace_heap.
-		 */
-		if (!ret)
-			continue;
+		if (etmq->tidc) {
+			/* Got a new packet */
+			cs_timestamp = etmq->tidc->packet->timestamp;
+		} else {
+			/* Must have finished the buffer, get the next one */
+			ret = cs_etm__get_data_block(etmq);
+			if (ret < 0)
+				goto out;
+
+			/* No more data, handle the very end. */
+			if (!ret) {
+				cs_etm__end_queue(etmq);
+				continue;
+			}
+		}
 
-add_to_heap:
-		/* Schedule the next decode step after consuming the current packet. */
-		ret = cs_etm__add_to_heap(etmq, tidc);
+		/* Re-insert into heap */
+		ret = cs_etm__add_to_heap(etmq, cs_timestamp);
 		if (ret)
 			goto out;
 	}
@@ -3279,7 +3251,7 @@ static int cs_etm__prime_heap(struct cs_etm_auxtrace *etm)
 		 * Add at 0 timestamp. The pop loop will decode the first
 		 * packet, find its timestamp and re-add.
 		 */
-		ret = cs_etm__add_to_heap(etmq, NULL);
+		ret = cs_etm__add_to_heap(etmq, 0);
 		if (ret)
 			return ret;
 	}
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 5d9cc31b08d0..58e54180f9e6 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -172,6 +172,7 @@ enum cs_etm_isa {
 struct cs_etm_queue;
 
 struct cs_etm_packet {
+	u64 timestamp; /* Timestamp, in ns when has_virtual_ts == true */
 	enum cs_etm_sample_type sample_type;
 	enum cs_etm_isa isa;
 	/* For exceptions: source PC, or CS_ETM_INVAL_ADDR. */

-- 
2.43.0

