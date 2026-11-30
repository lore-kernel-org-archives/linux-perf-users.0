Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043365;
	b=bYL/qpIQ3aGoZODjuZCTJbXu6OuLUNlUcXx7fjzTKwSN+yRJA3plryNA4yrgceR4fhXf
	 bbXlmjcSGhvHUlyL3ALLebay42gGxR/ujysFFS6Q5ZcYIqLdujC0i+HhsRkD4x4K5pz93
	 YsBdK7grYiuo3he3hr9LhdE2SwtpFeUDVviHFQdmZzgNiKKGztb9p4cnZuvUmoMQLNxru
	 jr8EgPGNrMaJqBaiuODxGMYrbU0Ib7UlHq85rbAePqDIBhddGQW1R2CLrFhuEjA+/WTZ1
	 5KfeWJLXnG3xhqUgsHWSuG0MXodD2zXyr9bfk4k7clyp9/KNNnuUr5i/2nch4aCQIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
	b=lyJnvCIcS57qJqm/UJRxUOeSD4OiAOxhE3WxeOU/mMQDcmO1u1Q4roGhlfntSA5UzRHo
	 YLXie7dZVQ38gJfqyDPw/GrrdRjq3gSvqgZeSDpCAr8sUTgDJQ2jaj3A6MepbzN30USY4
	 iw0rpx41R8HgVN3OV/ogo5tvMAI636OZFerr7NRqMApuaATvcmqowwG6FdR+wLyCT2xza
	 a8rJIFZEZmRPPOtPS0O6bFo8198u9y1IpootwfPvxHkO40zh9fN39TC47NeQ0ZvLmhTKb
	 PItH0lJztA2qNbaQQdjX2z2QP30G3KaKkY14LBTN++6FXWqsaFW4mHzECFnZ02TKXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tv7bbTO2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493C5606A33C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493C5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tv7bbTO2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6643922f8f.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043364; x=1796648164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=Tv7bbTO2yGvQgCrE91Dl56pk2C9TM2cPisF6Dnnj4RcB4sd7uxsrCPj/U1DoVy5yNR
         Jnuui+LxXiGsSGuv4i32vRONqs5tTpsv+uQOL1Z5XZ34FIP3azRmOO2+9AnxOPwbHEMI
         1VnZRSc9G1iofuu1bz1cknQRW2Bwi0oUWQXLcBocQeUMqGIowKMQHj2hvCDP1SfT0Nhx
         gC/7taPjiuerEaCAHI7CaUlZyQHU5hRn0OGdd2g2ejyav3xvWGBmXBBKPh3HNJa3AB95
         yST+d5dG1/j63ah7BStLaBlJmluYuoyIbXhiBjet63P09NB7tsULquoq4sipNZ/rAYB/
         2lUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043364; x=1796648164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=rUW+Pt+nqBZclcDQmESvGRO5JLcun57mFgWCBYX90VNWSV6QWIM1diZc785R6WS5UL
         6RQ42Zw0eF/z7M13JErWilhXwpwabpevv8xXEiLT+X5gtGtAsMl25sGfPv6xC973BJbk
         XcIUepkw7ggDTFlNyfDfB3HS8Zmd7mlIdmeFADlQxtDI4bQfrpiWkT62V0Dma2YKlkvW
         e16heowJbQA556Ly4wf9gVcAgt6oik6yei1uYlgigLVAoItInZVkisCuoAo5JwuX0JDj
         4+Dmsel9IFJ5j4NrqvYiXxzEoVahfVaSZ2pIFQvLPPpBEEvSvJ2Oohtaw++XUxLA/Zem
         mvOg==
X-Forwarded-Encrypted: i=1; AL+hErHB6nc6k5s1YHrIItqFP5sTH40o26Cv7d2jn1aRcjOwNJdtQUmikmPOnxE7ayyoquiQClXQiE9tEuu2+q+KI4pe@vger.kernel.org
X-Gm-Message-State: APuU4Z8FY2mTwWWnkGkjy1vj8uo0BCeiUCcevMsQD+h0g3eTPgdcfGcc
	Nzwc3gTDcjbv4St/sIDOIwIUvkSD+3K+hESuEcnZnLhCjFn9CIMyNwA6KOK9/kjt6R4=
X-Gm-Gg: AZFdTZdA3FOgb7J2c6S84qeJb6qt6UeYcolcF65JYKXwKJ8FmHgoaTvZ16heEvpD0W8
	wH8J+BpSZGl9ZR7cMinEjH3AoqRraYaufiNfBuXHTJxxqarQDP76Pu6NK8pwh/y1hdwdiF+K2AN
	eJfjrIxvb+QlcA1BgHr1YlgBjwQ8gSyIzGiPRckGUYuwpc3qu6P3UWn+5RbcPylHSUHZvlx+Pz6
	/3IIV40vea9R/UJbxw2YEoHRqpKxKUV2d5T4BGkcrYj2sAH0e8aZ1fC4ZeNTU5Bf91heAOvJeGk
	1g4j4sppc4MDBeJ+ICWFQz6aJAzelZ1APqf8Ov1Pwyqsn1jHh6x/SbbYVOEleFDbGy8kXxOWc8k
	VdvUMs309aXS8TXVm0c9Mauh7OFt9uV8g3FggxgGp7XdFKxkKWIEoz10Yq3pHpYFrwrxgYOn8+7
	2wnpyaQNya8QXUl/aCy+EGQyt9Mjf7D8Eq6SdsGgMg9Wly2DfmrVIBTOYDudpVnGp4Bk3TVYkui
	Vh9DOTbRsGvbIx62ZrdNPQbjbUcsedr+jzaXLQxR2msh0h4g8Y8VqtBFwdDpPH2mSG6kUtJ7sR+
	B9ZwimXZNlanIVFRjm9fMtk9Z2DB5du4rJuO7oIjPxfm/CCE9fHYrA==
X-Received: by 2002:a05:600d:18:b0:4bb:9001:1aa with SMTP id 5b1f17b1804b1-4bb900102b8mr501863055e9.10.1796043363707;
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:16 +0000
Subject: [PATCH v5 04/19] perf cs-etm: Use per-CPU queues for per-thread
 mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-4-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

This makes it easier to support multiple threads without creating a
decode tree for every CPU for every thread. It also fixes the CPU field
of synthesised samples being incorrect when the CPU can't be retrieved
using the trace ID in unformatted mode.

It also simplifies by removing a special case in the decode path for
per-thread mode. Per-thread mode is now decoded in exactly the same way
as per-CPU (apart from pre-initialising the context).

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 6f981ea53ca2..1045960cb126 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -296,9 +296,6 @@ static int cs_etm__map_trace_id(struct cs_etm_queue *etmq, u8 trace_chan_id,
 
 static struct cs_etm_queue *cs_etm__get_queue(struct cs_etm_auxtrace *etm, int cpu)
 {
-	if (etm->per_thread_decoding)
-		return etm->queues.queue_array[0].priv;
-
 	if (cpu < 0 || cpu >= (int)etm->queues.nr_queues)
 		return NULL;
 
@@ -436,11 +433,7 @@ static int cs_etm__map_unformatted_trace_ids(struct cs_etm_auxtrace *etm)
 			return -EINVAL;
 		}
 
-		if (etm->per_thread_decoding)
-			cpu_data = etm->metadata[0];
-		else
-			cpu_data = get_cpu_data(etm, queue->cpu);
-
+		cpu_data = get_cpu_data(etm, queue->cpu);
 		if (!cpu_data) {
 			pr_err("CS_ETM: Unformatted queue missing CPU metadata\n");
 			return -EINVAL;
@@ -1304,7 +1297,7 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	queue->priv = etmq;
 	etmq->etm = etm;
 	etmq->queue_nr = queue_nr;
-	queue->cpu = queue_nr; /* Placeholder, may be reset to -1 in per-thread mode */
+	queue->cpu = queue_nr;
 	etmq->offset = 0;
 	etmq->sink_id = SINK_UNSET;
 
@@ -2197,6 +2190,7 @@ static void cs_etm__flush_all_stack(struct cs_etm_queue *etmq)
  */
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 {
+	struct cs_etm_auxtrace *etm = etmq->etm;
 	int ret;
 
 	/* The current block is not finished */
@@ -2225,6 +2219,29 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	 */
 	cs_etm__flush_all_stack(etmq);
 
+	/*
+	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
+	 * different threads. When the TID from the AUX record on a CPU changes,
+	 * re-initialize the thread using the AUX record/buffer fragment TID so
+	 * we can start decoding even if the context ID packet was cropped or
+	 * they're disabled.
+	 */
+	if (etm->per_thread_decoding) {
+		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
+							CS_ETM_PER_THREAD_TRACEID);
+
+		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
+			thread__zput(tidq->frontend_thread);
+			thread__zput(tidq->decode_thread);
+			tidq->frontend_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+			tidq->decode_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+		}
+	}
+
 	return 1;
 }
 
@@ -3307,7 +3324,9 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 
 	if (aux_offset >= auxtrace_event->offset &&
 	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
-		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, auxtrace_event->cpu);
+		/* Old per-thread files have no CPU (before v6.4) */
+		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
+		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
 
 		if (!etmq)
 			return -EINVAL;
@@ -3320,6 +3339,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		auxtrace_fragment.auxtrace.size = aux_size;
 		auxtrace_fragment.auxtrace.offset = aux_offset;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
+		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
 		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64

-- 
2.43.0

