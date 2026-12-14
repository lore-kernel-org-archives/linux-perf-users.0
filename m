Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260539;
	b=ABmFuPuAF/Lfc2FOL1P9VpWUsq2KgpRU0Fjc+2W3LB8UlsqiouWQJ6+mDcKjdLD1XjiB
	 glL4m+F2q6LgmKL4EnMFvEWUtaAyLoiEdxCaskricOFMmiSynz9eMp+C1poF3Kuq/3cpY
	 +1uZ7wv67ZKrpCh7XvgRqg/Vm4lXkJOxvpU6qtKyLCBsT+HiF+QpfZ9PhgnaD2b18LRgS
	 +VbuwXEFWf/QGf1g9+Ftkoa+E85kZGwJQ+rFRjEPNwZvmxqTf/qv4P8R13bZAWstq9AMb
	 4lSa0tyXA9H2WGbc5Tdrld4pRv8oEBIqYQNpXSEeD9vlEq75DlAyhD+E0yVqEBoo+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
	b=OY69vo8XmixFRhG4L9krSutTHHkvaeIRbHdZokZmiQw3v+TJIBNvNMbDGAZ5bHzW2PGa
	 lKBKex2GHS9RnqDjv2nJsh7Mudk+TPX4h/XpJtiwLppJmGN1639nMNbGKLc25pMLegR7Y
	 fhX++nxRc8ikV2EaMK4VR9VHXSvcF1xwSOvO/d1sSZ9cAhyHUqTgHqQorJ1B/PjFqYpWz
	 zICCnKMSo3SBIM6gj5JYYbmK39VjEkiBPDVYzGmtOvKW2pwFFriih4X43MAdVHhX8F97K
	 vVFUdfc8UX2gn74QEBvWCFqNtMnzXAudd3+sdRWK5ZtO3zqPKtovP26wzrA4VdcYQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qr2rPRl2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3955560A383B
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3955560A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qr2rPRl2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso5358945e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260537; x=1797865337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=qr2rPRl28JCYtojbz5U/lMSvadRAU9gC/ckX1N/OHLRQ2QcaxmRjo0ZfCeUKrkb+64
         n7FNLRTaRUr23YYSvUT9wR0mUFpLWMJsBLYQBp69HLDkwQUm02MSMdLi9YTeL1FoGbd/
         1p2XJYqtpExuF2XS9h/G1UGU2xH+HtiewdqeuOKMmgBPdQX42fe85oXNpNf1QmZBy3yE
         J4xYoPsE9bxUZQLBg73wJJcAQzYgabTBox1hSf8neuIVTKEmoux3f6wiWw4XxSw5zCQc
         X4+66wjIaqDIVw6rr5d65S2WhzHbXEr1HS8mjRoHadT//+SKgfIIrJw6QpjB182eOvph
         OmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260537; x=1797865337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=aXBnhvYsKnrqVlFVcVGkcyEEXkqJDi2kx+CEWmsiVgCpcToc7pjeorjdhgzJLw1jVy
         GuHVN3NwgKfcCPFWp5JbbJGNv6SQxsbZhMWukltnjd82+d6piroojpMPUj/C1XNKiWtL
         SQxl1n+9V4hXL1QiSSiTw0226LJZTqxvHbU855L2P1GmN+CfZs7ehxTw+9Tncqbd+zyn
         sSZk+675aP23P5wOLq1ohuYZtyDprixkl6/6o3BCmQ3s6PZ3F5lxBfHUu6/1FFbeiMnY
         1gkxZuVY1+P5ZJy53vNcECP/HnJTN1TjWtSZknURUllQ2LDiKBYk+IyYAkNZi999fKhk
         pn9w==
X-Gm-Message-State: APuU4Z+J6Q9dHAAjYUgXecK1C6o4Pv9eCC6ERyK3yRb5ga9aj9SKYzXb
	0MRq3WgotKoVk879R99U6Y29dAnwykXpadjZ37w6VNGdSrivxxLfFBT3cszthz9+li+1sQXI+fe
	vcSQI
X-Gm-Gg: AZFdTZdDUP/RKluTZ5IRIS7JQkrMzRVK2coMZDWeZiO8L2Z3P3o1zXYqkfb048fXdfi
	++B8HuhKKvx9ezCPr1WdATBujovM1pNSJZdQ4EaZZCBVPaoLS3cP4R5XQshi/defzs3baCnBxzG
	K5N28vhfwPYmnKCl/jVAGAn7EUhQ8HRoAXv0NPLNUdyG+t0g+B7t+5Hdwvk5vOHVsE2WkNkcjRw
	izcldQZ/x7erS6gW5UMUIPznEr7k0anzmhWlHzw7SsjpE9zEi5/mDxeOVw6MSTOwVj76hexPpTC
	Bd1uUs2xMsknTvv0s5Zt1OLQdbI4wdw/hBYbbrp7tvyDXdKBFL2hj+6rSaTLc6+/Kh+6jdzExJM
	3e9oIZuRXXpBWIMfZPpwhbbTJgv4gq1uhWPBRnVl8gI4Hx+QhabOmpigFAGt4bmXBzezGUtv/1h
	kzcRa5mnaQVb93VG0AnSR0aMJFAI4xreTRXqWTYcXk5hfrIsxIk7FGb5abHpY5HpE4zkCRr/706
	d4m+rPclyY/903QEE3mIL1X80cmSECBoQp89g7GhZ+3bP/MJ+oYHn6W9g6c0qH9JbEpaXcAX7sC
	J/NopWPz/h+blddvkUS59ymF94d/8Z3K
X-Received: by 2002:a05:600c:3490:b0:4bc:9068:fc43 with SMTP id 5b1f17b1804b1-4bc9068fce8mr82631565e9.20.1797260536320;
        Mon, 14 Dec 2026 07:02:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:15 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:17 +0000
Subject: [PATCH v3 12/36] perf cs-etm: Track threads in timeless mode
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
Message-Id: <20261214-james-coresight-jit-v3-12-ded477841da5@linaro.org>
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

