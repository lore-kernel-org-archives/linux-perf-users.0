Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260550;
	b=W1/UotEX5Z2BcTl3TeK1UTezSKBcb9Sx8zYlJIen/DB6hRlCmeu7lQi3HQ94reL6a4Ap
	 Vu/WHzz9StSYX8L2QGWadGlz/Gr7oKTOtUnCTOrzTWnOTCvOPE5pF7Zs/5beyjE3LpJD1
	 V2nOgd52henL6Jx+LeYGQ1YjR6GaXquBDR154sFvu2YRc5c89XCkBys3p6ZCO0tRdyD7j
	 GGerJsV9GPgGunKugQqEuppCsi2dcWt+HN1jVxoz4EuxiyH7orJxsN3ZRql+GfHM3hOLE
	 Affo06Jv+FhdPNdSstaxCFx+NI7hWwIgFBivbLaaqB7aQDtK/u5bKszCIG9n5n25TXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BDm3qjRmLdEjOE36CsHg08fI6TmKtagQa0EtYOgMXYQ=;
	b=H5YUFsTUA/6k78nyglcI8YDngPjsf83PfGzN2p2uui1wPL/hhbhxlyvyY/kwA/gtJNwE
	 4qCadtcBdH69y5sePag7ALPa13i2GiFK0G3zS+qT0/0yeZflrb1htXIAp1GNOB6ux0h3L
	 3cVpHhCdT0RCp9pz5zpdAZJNiHllj1G/xWA/Hd9qQFq+DM4YlHpguprQx0+iCzaHZPTHF
	 SQuMJzu62Vp+I8qPeppoKv0FzMfN6ZZvJdQVrOFTnOk1LKGEDEv6xXqRKJwY7zAN9NZhv
	 1ItLJ82r3k1Piez2SzHKVi4NnRiNzqZtUbOjL5kY2pfFl8x0g+5DxYdW/mv4S5P9cfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aJ6abfAS;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04654606B460
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04654606B460
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aJ6abfAS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so35360385e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260547; x=1797865347; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDm3qjRmLdEjOE36CsHg08fI6TmKtagQa0EtYOgMXYQ=;
        b=aJ6abfASYNBQ1hetarLTpyWtzWHUsN917FIN7AnKuuJ0fnjmeq7+1faTuN404BBb/n
         YJVK7QrxXuy0xjVhrumDYSQSn+K25w5jXlkmMaYZmnPIwX6uIpMgpFbEd1QkJubUDxmP
         9VNBl8Vy89pEt52OrgjN05QhxNXERXClD3tafDWhwZ2m3DA1+tnLQ8fdT15rqQ/xkUyv
         Ra3QzbTJXsm6QPEI4KgGotfduWXdgq1LllmLx+Hk8B7YpNRWrKcCA89WOrVOGYKBI+0d
         0vqkk5kyfgOOoLP1J9oQN6rVr53s/p4QIGKJijGL2oCLyXzwR6Vk3XZdYXvyumKm4F43
         F4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260547; x=1797865347;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDm3qjRmLdEjOE36CsHg08fI6TmKtagQa0EtYOgMXYQ=;
        b=rtBWcCy7q1dw4J/AZDyXY4tRc3IZRtJjkKGbrJqzODqm4B5MFeAl7fdFKOlQN17fkt
         b0BZ1ar7aTT0j7l1BMCoBh7r/DvLAj92kl2xW8prUoGKqAG3rrUAHmaLmDTV+5r8laS2
         J0UQIOkofqqTQfFSagzlsrP/nhujdxms1f/FW5aUuueqFu4CQEtHfFBFDnWHhtdV6Rvu
         5exISYBsMUjp14zCDK3jsBUHqIXQRD8GQWYYf3sdSUwXTDMVvJOdR7IQONr7nU7RQ/Bq
         LEZXzosfclFB3kGOS8CCtFxZOxu6Eq1Murn5ckOSheJP8XGXBPIy3LpWFGrw4Qmprjw1
         wBtg==
X-Gm-Message-State: APuU4Z9Xb5DVpgEhlAp+6f8gRC3LoQ/8Xzka3fzFsAKA/U9h1pNdIXxd
	iBMLSxB604bN9h9bGH/tRjrL7n+udtfxl17pldc7P0b4EFDjyWEV4wOSeHeXOHcKVJ4OEiVAYEB
	UpJob
X-Gm-Gg: AZFdTZenGlZa38z+CQLExK92aOVMslfJRB9g//zdQ7ObAHqKC53Ic2g7APDwQGCh9ZK
	VRsEYcoYCtAvNOE7rlWd2EoIiJKX3xdS9phYE2JCkCczp7yTGwylN0dF9tetcSM75iCWmQUUMdK
	IUIr8XGBUqMfl9j1mZwNSdYkEz3+vLvFqzTrv+w8rjm1wkyL96auRKMvh1h/VAJKEyolXV6rawp
	kNVNBKLxs5eCg2ipRslrNeT1C6Lncpd1srTKyv3Q5nfOuat5+LTa09RGh9KxlCmaGUSvOGpj04q
	9zrXMuZBXgPG+iZAZ1ujyGSVjud0WXqfTZPW8GObXvGdckf/1k8xLedvaJe5GLf2YRamYWNn9eW
	0yRGu+G/LenJQ3M3m8DIj9wXcM8zS+/5CU7Pa7v5zfG+geWlj6U9sJVuw5mJ6wPQaX8WSZJEPXU
	oSFYHhR6qOb3sms6k7tmx7Efp77RTk92knlObrGACZnUOKNPzYJtngbPU64BEkqPn2cyuYgpFCe
	xBoBL7Z8tK5jkgxYnNGz+66ZPZaWN/R8OFb7REjzrBLICc58BsTWG02dJJngdZg+q7azvzgbjKQ
	fDP5YUH2A0tiJb1lHqBt3lJB6cSv0KIa
X-Received: by 2002:a05:600c:310f:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bc3686ed96mr115987835e9.7.1797260547293;
        Mon, 14 Dec 2026 07:02:27 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:26 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:27 +0000
Subject: [PATCH v3 22/36] perf cs-etm: Remove the packet ring buffer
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
Message-Id: <20261214-james-coresight-jit-v3-22-ded477841da5@linaro.org>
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

Decoding now stops after every output packet, so the buffer only ever
has one packet in it.

Write directly into the frontend's current packet instead. Remove the
ring storage but retain the packet count as the pending-packet
indicator, which will be removed later.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c | 64 ++++++++++---------------
 tools/perf/util/cs-etm.c                        | 35 ++++----------
 tools/perf/util/cs-etm.h                        |  7 +--
 3 files changed, 36 insertions(+), 70 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index d7b596aeaa41..e2eb606f2feb 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -96,22 +96,8 @@ int cs_etm_decoder__get_packet(struct cs_etm_packet_queue *packet_queue,
 	/* Nothing to do, might as well just return */
 	if (packet_queue->packet_count == 0)
 		return 0;
-	/*
-	 * The queueing process in function cs_etm_decoder__buffer_packet()
-	 * increments the tail *before* using it.  This is somewhat counter
-	 * intuitive but it has the advantage of centralizing tail management
-	 * at a single location.  Because of that we need to follow the same
-	 * heuristic with the head, i.e we increment it before using its
-	 * value.  Otherwise the first element of the packet queue is not
-	 * used.
-	 */
-	packet_queue->head = (packet_queue->head + 1) &
-			     (CS_ETM_PACKET_MAX_BUFFER - 1);
-
-	*packet = packet_queue->packet_buffer[packet_queue->head];
 
 	packet_queue->packet_count--;
-
 	return 1;
 }
 
@@ -312,36 +298,36 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *etmq,
 			      const u8 trace_chan_id,
 			      enum cs_etm_sample_type sample_type)
 {
-	u32 et = 0;
+	struct cs_etm_packet *packet;
 	int cpu;
 
-	if (packet_queue->packet_count >= CS_ETM_PACKET_MAX_BUFFER - 1)
+	if (packet_queue->packet_count)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
 	if (cs_etm__get_cpu(etmq, trace_chan_id, &cpu) < 0)
 		return OCSD_RESP_FATAL_SYS_ERR;
 
-	et = packet_queue->tail;
-	et = (et + 1) & (CS_ETM_PACKET_MAX_BUFFER - 1);
-	packet_queue->tail = et;
-	packet_queue->packet_count++;
+	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
+	if (!packet)
+		return OCSD_RESP_FATAL_SYS_ERR;
 
-	packet_queue->packet_buffer[et].sample_type = sample_type;
-	packet_queue->packet_buffer[et].isa = cs_etm_decoder__get_isa(elem);
-	packet_queue->packet_buffer[et].cpu = cpu;
-	packet_queue->packet_buffer[et].start_addr = CS_ETM_INVAL_ADDR;
-	packet_queue->packet_buffer[et].end_addr = CS_ETM_INVAL_ADDR;
-	packet_queue->packet_buffer[et].instr_count = 0;
-	packet_queue->packet_buffer[et].last_instr_taken_branch = false;
-	packet_queue->packet_buffer[et].last_instr_size = 0;
-	packet_queue->packet_buffer[et].last_instr_type = 0;
-	packet_queue->packet_buffer[et].last_instr_subtype = 0;
-	packet_queue->packet_buffer[et].last_instr_cond = 0;
-	packet_queue->packet_buffer[et].flags = 0;
-	packet_queue->packet_buffer[et].exception_number = UINT32_MAX;
-	packet_queue->packet_buffer[et].trace_chan_id = trace_chan_id;
-	packet_queue->packet_buffer[et].el = ocsd_EL_unknown;
-	packet_queue->packet_buffer[et].tid = -1;
+	packet_queue->packet_count++;
+	packet->sample_type = sample_type;
+	packet->isa = cs_etm_decoder__get_isa(elem);
+	packet->cpu = cpu;
+	packet->start_addr = CS_ETM_INVAL_ADDR;
+	packet->end_addr = CS_ETM_INVAL_ADDR;
+	packet->instr_count = 0;
+	packet->last_instr_taken_branch = false;
+	packet->last_instr_size = 0;
+	packet->last_instr_type = 0;
+	packet->last_instr_subtype = 0;
+	packet->last_instr_cond = 0;
+	packet->flags = 0;
+	packet->exception_number = UINT32_MAX;
+	packet->trace_chan_id = trace_chan_id;
+	packet->el = ocsd_EL_unknown;
+	packet->tid = -1;
 
 	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
 	return OCSD_RESP_WAIT;
@@ -361,7 +347,7 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = &packet_queue->packet_buffer[packet_queue->tail];
+	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
 
 	packet->start_addr = elem->st_addr;
 	packet->end_addr = elem->en_addr;
@@ -407,7 +393,7 @@ cs_etm_decoder__buffer_exception(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = &queue->packet_buffer[queue->tail];
+	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
 	packet->exception_number = elem->exception_number;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
@@ -491,7 +477,7 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 	if (ret != OCSD_RESP_CONT && ret != OCSD_RESP_WAIT)
 		return ret;
 
-	packet = &packet_queue->packet_buffer[packet_queue->tail];
+	packet = cs_etm__etmq_get_packet(etmq, trace_chan_id);
 	packet->tid = tid;
 	if (elem->context.el_valid)
 		packet->el = elem->context.exception_level;
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 80b9d7e210d8..02daade57840 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -613,30 +613,6 @@ static u64 cs_etm__etmq_get_sort_timestamp(struct cs_etm_queue *etmq,
 	return packet_queue->cs_timestamp;
 }
 
-static void cs_etm__clear_packet_queue(struct cs_etm_packet_queue *queue)
-{
-	int i;
-
-	queue->head = 0;
-	queue->tail = 0;
-	queue->packet_count = 0;
-	for (i = 0; i < CS_ETM_PACKET_MAX_BUFFER; i++) {
-		queue->packet_buffer[i].isa = CS_ETM_ISA_UNKNOWN;
-		queue->packet_buffer[i].start_addr = CS_ETM_INVAL_ADDR;
-		queue->packet_buffer[i].end_addr = CS_ETM_INVAL_ADDR;
-		queue->packet_buffer[i].instr_count = 0;
-		queue->packet_buffer[i].last_instr_taken_branch = false;
-		queue->packet_buffer[i].last_instr_size = 0;
-		queue->packet_buffer[i].last_instr_type = 0;
-		queue->packet_buffer[i].last_instr_subtype = 0;
-		queue->packet_buffer[i].last_instr_cond = 0;
-		queue->packet_buffer[i].flags = 0;
-		queue->packet_buffer[i].exception_number = UINT32_MAX;
-		queue->packet_buffer[i].trace_chan_id = UINT8_MAX;
-		queue->packet_buffer[i].cpu = INT_MIN;
-	}
-}
-
 static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 				      struct cs_etm_traceid_queue *tidq,
 				      u8 trace_chan_id)
@@ -645,8 +621,6 @@ static int cs_etm__init_traceid_queue(struct cs_etm_queue *etmq,
 	struct auxtrace_queue *queue;
 	struct cs_etm_auxtrace *etm = etmq->etm;
 
-	cs_etm__clear_packet_queue(&tidq->packet_queue);
-
 	queue = &etmq->etm->queues.queue_array[etmq->queue_nr];
 	tidq->trace_chan_id = trace_chan_id;
 	tidq->decode_el = ocsd_EL_unknown;
@@ -770,6 +744,15 @@ static struct cs_etm_traceid_queue
 	return NULL;
 }
 
+struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
+					      u8 trace_chan_id)
+{
+	struct cs_etm_traceid_queue *tidq;
+
+	tidq = cs_etm__etmq_get_traceid_queue(etmq, trace_chan_id);
+	return tidq ? tidq->packet : NULL;
+}
+
 struct cs_etm_packet_queue
 *cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id)
 {
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index e404753820dc..c757a1fb465d 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -193,14 +193,9 @@ struct cs_etm_packet {
 	pid_t tid;
 };
 
-#define CS_ETM_PACKET_MAX_BUFFER 1024
-
 struct cs_etm_packet_queue {
 	u32 packet_count;
-	u32 head;
-	u32 tail;
 	u64 cs_timestamp; /* Timestamp, in ns when has_virtual_ts == true */
-	struct cs_etm_packet packet_buffer[CS_ETM_PACKET_MAX_BUFFER];
 };
 
 #define KiB(x) ((x) * 1024)
@@ -260,6 +255,8 @@ int cs_etm__etmq_update_decode_context(struct cs_etm_queue *etmq,
 bool cs_etm__has_timestamps(struct cs_etm_queue *etmq);
 void cs_etm__etmq_set_traceid_queue_ready(struct cs_etm_queue *etmq,
 					  u8 trace_chan_id);
+struct cs_etm_packet *cs_etm__etmq_get_packet(struct cs_etm_queue *etmq,
+					      u8 trace_chan_id);
 struct cs_etm_packet_queue
 *cs_etm__etmq_get_packet_queue(struct cs_etm_queue *etmq, u8 trace_chan_id);
 int cs_etm__process_auxtrace_info_full(union perf_event *event __maybe_unused,

-- 
2.43.0

