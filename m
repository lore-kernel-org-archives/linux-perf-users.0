Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260547;
	b=NIGGQXREGN3YUuV+pg2QqeqTIt99rZAEibqs/cvnaWsmg0F5n9q0JpA0vZ+szTsuIIkU
	 qqie1SwUygN21AfkVfK3hnfmWEgPIMYFl7wil4ytfCUbv1AMNpp1dnqFsB2L7vRYWGZVL
	 wbW4NNZNGaqRX326e8RpWtemxR6L1tHND3ySy/cI4JRKIIvGkU4wYKdZ+riuEvBNJ6/dc
	 Igz+kNXEgArXRpgORDNpk88tFAw1x/28MpEz2dcpN0Liah5ecj2+0BwE+LcsiBsLP2029
	 mStdUVB8EmfAdH0YeEFPS2P61vrgqGbAmNOhbNu1wqbRkFC97O3bKxZFKmC1SpNqHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
	b=CGV3NhABGJYOyUc+AiUBMzlkxylJebXEkmwfZudV4bHY6TMHySiZln93zfV8ufXKXs9b
	 61fTsTztP0ZMF2l8SSss8FD+9frMOfpGJQaRqcBeU2bMolkxbSbnJsknyZ1VNRJ+dF42d
	 aebRCfTBs2uLczV3o/MXd9SH7yfUykn5ywGKQ+I3a+DFeGY0vJ4XmbwVHxufFn42mkiqk
	 vbcCEpUZVaswMdddQg6H2l2EAs/KnZLS1YCSHK8Tk7aBWDEZiG99QpxuXpo5/wGscNgdt
	 StRXbND0k32lRh7DyccYSSxAFG6YydsPYogxQxfnCUHAmUYXhQrqfFNlYl39zSqTAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="YwjUb/IO";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7756606A685
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7756606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YwjUb/IO
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9809235e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260545; x=1797865345; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
        b=YwjUb/IOxmGUcflECagjQat4J92E+FPfo4XV4X+/lDqcihKx1i5JJbc70kKR8Ajpfk
         8sRtuLE3YbFCf7tj+AYFY4LGwhC2tJ3Wfyz6vI/5qhYd6V0NN9TF8wviMI2qCHhG6z5t
         n4xOl6QTLm2gQxgsJVzukLGLa2GVZFYk772eBHJogu/o12UyDF4+8ND3An6NJ1w7+DWL
         dpOk3qtiGuc1iAiqWw5poejS9BPdha2Aa3E1cKtxHqaRmFNbegiKM9EibkABrcWyAu14
         0hIiqMobF7jpWHDOWy+xuM5rSAXkwXfqxeO6tkp8tJWE5qyeHNhx5sI52syek/DSL6gl
         zyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260545; x=1797865345;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJO+SLPsZNXHf6Ck/83q5HsUOUIVcgRdYitgA+Mev8=;
        b=DPoUowWDeta0oA3JCTsTFYCiGbD634wWZ35aGLb3dBvwCND9r3SdW5U1oCaqcmP5O/
         Vhr+O2TDGU2QITUvfFm+fNtb/9AqZCDhwSqm+ZOApjxNRSO9Ls5KmTzgH00fHF+bzh9J
         FjGs5ONaF+wZN8+jqNipPqSPLlP2BscLw2MeqfVOKh9XYDlFh3bl/jIJ2juzN0GUjds/
         NeddjKL1RQLsDcbZmtWyfHzJnogpmdT8jT1r5z/4r8PIe/Etg9+m6Ut6cxUfZ4iunRSP
         /DyrzpS0XV20acBTua4sVAbGiKCpFWgKbOPPamu0enWpK4HIz/oC0C9PqNaP1R3LU+s9
         wmhQ==
X-Gm-Message-State: APuU4Z8bVxPgoMv1efnezQIi1eeZjkEv32hIFeMD2ERei2UEI/tvxa2F
	zuAxYs+sVJuo/d2sHlGC9bnQajHYGyPH8NENjJAOmM+gVNy+1B5lCUbO5i8I8uQ60bd/AJMGdIC
	ZyFjp
X-Gm-Gg: AZFdTZd4RY2LiOfmu7fciHtS1PhYGoVuOUvLFSov0dncbrenVqtsvCWA43oY+DBbDBP
	t7oDLM+yDIXcwurRAbCFa3MBiLgvGjBKlfiGh4ITYfaewyc8JQ7uUG80KcX5AhHN2THVWglO/JQ
	Izlgl8vUsiDls4LXgUwTbJ9UXobTwLQZM32QY9gbBEX57pO8WmRZQRJ7hq/wGZjcH64cQehcutw
	P/YKy9JP6YHlzTMnkGv/B/SOg0Y0CsCCouS2JedXqK8w28FN1Bl48N3T5a8crNnroh11DeEf6lj
	zeE2bU3tRBAXXI9aaYNYqXdKV30UzOiDQCZExDLPNmRp4ze+Px/Yy17M3TxHg8NbOT3HpKeaXXO
	TcFKSvZvbnLPF9bJemVATnsN8WGl4U3gtDo5jM0Cxp0aNNGuIZ3TOIHZkirdpUXeLRnlcVQpSp3
	boDNgFkvOghMY8SqTUPrwHdDPXOA3p/QiMra95GkITZ7Rcj8vj1YpMdFhg6DlHWdi6d6qy8X2jv
	Z0Nbicyx9vADfxajzBEAkqXpcTowCH00ljWzdnPUuFUR2yzbSKCXtXnzk8nJxbj/hEUZsnmxqCq
	F2AGLyrsU18ZwGhhRGASFrUz7Mr+c4AU/g==
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc3689add8mr116353205e9.13.1797260545112;
        Mon, 14 Dec 2026 07:02:25 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:24 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:25 +0000
Subject: [PATCH v3 20/36] perf cs-etm: Don't special case per-thread mode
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
Message-Id: <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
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

This was always an extra edge case to have to understand, and keeping it
would require another new special case in the following change to add a
timestamp decoder tree per trace ID. Removing it makes both cases
simpler and nothing is really lost anyway. The only change needed is to
seed every trace ID context with the TID from the AUX record, rather
than only updating the single special context.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 41 +++++++++++++++++++----------------------
 tools/perf/util/cs-etm.h | 10 ----------
 2 files changed, 19 insertions(+), 32 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 9c0dcf29bcda..debc23bf8b28 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -51,13 +51,6 @@ struct cs_etm_auxtrace {
 
 	/* Trace timestamps are available and not disabled by --itrace=Z. */
 	bool has_timestamps;
-
-	/*
-	 * Per-thread ignores the trace channel ID and instead assumes that
-	 * everything in a buffer comes from the same process regardless of
-	 * which CPU it ran on. It also implies no context IDs so the TID is
-	 * taken from the auxtrace buffer.
-	 */
 	bool per_thread_decoding;
 	bool snapshot_mode;
 	bool has_virtual_ts; /* Trace timestamps can be used as kernel time. */
@@ -715,14 +708,8 @@ static struct cs_etm_traceid_queue
 {
 	int idx;
 	struct int_node *inode;
-	struct intlist *traceid_queues_list;
+	struct intlist *traceid_queues_list = etmq->traceid_queues_list;
 	struct cs_etm_traceid_queue *tidq, **traceid_queues;
-	struct cs_etm_auxtrace *etm = etmq->etm;
-
-	if (etm->per_thread_decoding)
-		trace_chan_id = CS_ETM_PER_THREAD_TRACEID;
-
-	traceid_queues_list = etmq->traceid_queues_list;
 
 	/*
 	 * Check if the traceid_queue exist for this traceID by looking
@@ -2198,17 +2185,27 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	cs_etm__flush_all_stack(etmq);
 
 	/*
-	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
-	 * different threads. When the TID from the AUX record on a CPU changes,
-	 * re-initialize the thread using the AUX record/buffer fragment TID so
-	 * we can start decoding even if the context ID packet was cropped or
-	 * they're disabled.
+	 * When the TID on the trace buffer changes in per-thread mode, use it
+	 * to re-initialise the thread on the context associated with that CPU.
+	 * This allows us to decode accurately even if the context ID packet was
+	 * cropped or they're disabled.
 	 */
 	if (etm->per_thread_decoding) {
-		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
-							CS_ETM_PER_THREAD_TRACEID);
+		struct int_node *inode;
+
+		intlist__for_each_entry(inode, etmq->traceid_list) {
+			struct cs_etm_traceid_queue *tidq;
+			u64 *cpu_metadata = inode->priv;
+
+			if (cpu_metadata[CS_ETM_CPU] != etmq->queue_nr)
+				continue;
+
+			tidq = cs_etm__etmq_get_traceid_queue(etmq, inode->i);
+			if (!tidq)
+				return -ENOMEM;
+			if (thread__tid(tidq->decode_thread) == etmq->buffer->tid)
+				continue;
 
-		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
 			thread__zput(tidq->frontend_thread);
 			thread__zput(tidq->decode_thread);
 			tidq->frontend_thread = machine__findnew_thread(
diff --git a/tools/perf/util/cs-etm.h b/tools/perf/util/cs-etm.h
index 71b1ef321625..ffe3a33885a7 100644
--- a/tools/perf/util/cs-etm.h
+++ b/tools/perf/util/cs-etm.h
@@ -195,16 +195,6 @@ struct cs_etm_packet {
 
 #define CS_ETM_PACKET_MAX_BUFFER 1024
 
-/*
- * When working with per-thread scenarios the process under trace can
- * be scheduled on any CPU and as such, more than one traceID may be
- * associated with the same process.  Since a traceID of '0' is illegal
- * as per the CoreSight architecture, use that specific value to
- * identify the queue where all packets (with any traceID) are
- * aggregated.
- */
-#define CS_ETM_PER_THREAD_TRACEID 0
-
 struct cs_etm_packet_queue {
 	u32 packet_count;
 	u32 head;

-- 
2.43.0

