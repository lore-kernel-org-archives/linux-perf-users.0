Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919971;
	b=U8mfl24C7GfpoAXxfX1iekTW/FMusCVdmvoYRWnWokbXfja/Yl2Qp0K+5/2rdrjWZV8m
	 RmTm5VEUPtQ68UUmGyWFB6eZBJXdDX4iyMMKNkZsPqRHomxw71ogr64y4H0ybKji9uGrs
	 56J8LYXo7LBHNlsITplnqQkHc0hHyN8O5a9x2UCHtUtiSJYw6fNTA7CAy20fDm1ACfdsZ
	 CJ5/1LwYe7gBY5JaPQI1yGjdCObhI6Z3WinjXS0kCU4jzbdJ0nVKUr1MWPI0ySqPCseEu
	 Q3u3fzt31PG72ZZz7oi/gVUSh6cM+HqkNlCofCSBy/+CLr1uk6ujk25ai/fDI8R2itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
	b=3Mn5ptl/VznB97+MSZCjmiXEEDj0aEfJX9RvUhVhOLIxNfSkp8jDbd3CaQTPRhg9Re0S
	 CmjnhTqNs5UPsleTZ/K32Rz+83oXJaynw67zBongJtpy5hWH434sf15EVXeDREul14BKo
	 N4N/5Fz1wSrL0icdpts4FAkSq+eKLBMjPFQNT5kSsDU576RuHZ1avGQPMQRpUYdDrNiK5
	 1D/+gq5VFbewg4uhx8ozPSxLuAD92g7Hz1qcI/W4B/DbUfiNucBFX8Zn8/c7jIAKVv/3C
	 PObYbPL2yUMadPpUScP3vbtnNa3NTzdCpI2zjCxMDAC1Ufs7MAFmSr0b5vWXtc9TKKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZbo0rUb;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D62606A69A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D62606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZbo0rUb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e47347279so1463334f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919970; x=1797524770; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=cZbo0rUb2s6NReMuTCM1PEFBaZLjYVRePJTIYxR8L0Lm8OImcRD/ukb0XqTN5LvRs1
         1Fft5rBK1c7yGv0RmlCMsU+eCphqE+9fqDL1ptpsXcIRDV5ViQSZtXkE4W/E/TyIZAiY
         FgeVZFg98RxswyC9iwm1tLAyRLJ+PBd1hHcpOwL0sN9kjFCRIblyONV6EziNZTa1vUz2
         L5cHSnhQ+y6wXogdfkJNSsggPwZN5LsBMNODLy7FmmlqcKULfiOs9e4g97b2Qasx3lFo
         MLOnXDTQaYPhMqa0lH96XfDtcVVEEKEkLWrH6Am+eZ0zo6caRRVa2UdIBPYxSQgh4u0f
         SnhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919970; x=1797524770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=ncSasC9i3WR5g4IfjjicEipwXUKmk3wk5j8KnGXWkQ1l6xMVDqwR5N4FaQSlgsz+2O
         m4fx3st24+CSbrdF3dUWtBj2IejSDMNtrzwwhcgIX2SZsp+wSrfwssmMMlsfSAVYU7ch
         JddT0b/3MX1R2MyS/E8KjvQxrk7LLbuJAZP5JJ3ga9yL81BlLAljPr/yf0dq8sCNh+eW
         3+fXo5jgIKCbF0NyGPnm56RoMZoHjNzj27XvWnHRIJ8cEP9xIHKiEkzR0aAuDjhfhx3U
         RYAgWrKvUe+YsC4SxMeOH5O3U82711LO78hzQTSZc8bNenZX3SQATywr0JC/qo0j/uyM
         8haA==
X-Gm-Message-State: AB4q+uF4K/ETjkMnO8qGU8f1IAW1kTvNZ4slkKnmNqNpxiNIaAyjhtZX
	VQo+fikCDKyzUN4tKPy6sWbR9Ez1ASapVs7gjxRl0pK7egQ2n6YRSesWxHaKVaTJqtI=
X-Gm-Gg: AZFdTZealU5MzkzvISrq6dqa9DCG0t6efzj0TE5BxPPJ0uEQN3/ppR4ip+iqfFZaMVL
	kB3d3JKjzsXUHwQ8TOsQxaSGIGuwUQU93pEwEDN1THYuvRPMPiHF6sEQX1IURWyRloU6wsqCx5s
	iQO2V1JcrUaC14Z/9zLwQZxl207Mb/MzCHmL5mj7Y2PJWRTpYTGVsqbMuT1lhB0yAJXqIl393t8
	v09dVZhmigtk/h5EnaKhENmV0xY4krZud8ot5ayzUYf3BERB+3fM/7FLKBQBtJHISUEbVonhfyW
	ZNDgFspPQZC49gyd7q55VVeouxGdV2zTw+V9YTGNdn7iAVZMV4KKjx71vg6uae87H0Lao3QbrS5
	YlhX6cu/5e2Q7UgmNir7WCuRxTabcg2v+X2wYW5s2epr+iVRToogONsNUijE6fUveTIPIQXmFZb
	q1hhk1Sjz7qTJd9sTY2vgPyFUOcZzgoG2A81yM8hc1J+fbz/Q6p0S5fzPxKj9kSNmrBoiIwowM1
	GHyXkdSblpSsDiq9hPYtqceoQope2Lw6Z26aQUAFsgy5qRjcAveSPfDP5zMtqllNwbJk5AF/k1F
	02VIEbbaAXzoRZL8pe80Zs6ZZSw7W6hp
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr8881906f8f.6.1796919969689;
        Thu, 10 Dec 2026 08:26:09 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:32 +0000
Subject: [PATCH v2 12/35] perf cs-etm: Track threads in timeless mode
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
Message-Id: <20261210-james-coresight-jit-v2-12-981dc795deb0@linaro.org>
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

Associating TIDs with PIDs is useful with and without timestamps. This
is an old assumption from when timeless == per-thread mode so remove it.

Update the comment to say exactly why this needs to be done and move it
to a single function so it's not repeated.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 53 +++++++++++++++++-------------------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a2df3801b280..016629325b3f 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3003,23 +3003,22 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 	return ret;
 }
 
-static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
-					union perf_event *event)
+static int cs_etm__associate_tid(struct cs_etm_auxtrace *etm, pid_t pid,
+				 pid_t tid)
 {
 	struct thread *th;
 
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
+	 * TIDs share their maps with their PID, but the association between the
+	 * two is only tracked by Perf on COMM, FORK and SAMPLE records.
+	 * Trace doesn't generate normal samples, and COMM and FORK may be
+	 * missed when attaching so pass the relationship using other record
+	 * types.
+	 *
+	 * Only track for the host: only kernel trace is supported for guests
+	 * which wouldn't need pids so this should be fine.
 	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->itrace_start.pid,
-				     event->itrace_start.tid);
+	th = machine__findnew_thread(&etm->session->machines.host, pid, tid);
 	if (!th)
 		return -ENOMEM;
 
@@ -3028,19 +3027,18 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
+static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
+					union perf_event *event)
+{
+	return cs_etm__associate_tid(etm, event->itrace_start.pid,
+				     event->itrace_start.tid);
+}
+
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	struct thread *th;
 	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
 
-	/*
-	 * Context switch in per-thread mode are irrelevant since perf
-	 * will start/stop tracing as the process is scheduled.
-	 */
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
 	 * SWITCH_IN events carry the next process to be switched out while
 	 * SWITCH_OUT events carry the process to be switched in.  As such
@@ -3049,21 +3047,8 @@ static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 	if (!out)
 		return 0;
 
-	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
-	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->context_switch.next_prev_pid,
+	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
-	if (!th)
-		return -ENOMEM;
-
-	thread__put(th);
-
-	return 0;
 }
 
 static int cs_etm__process_event(struct perf_session *session,

-- 
2.43.0

