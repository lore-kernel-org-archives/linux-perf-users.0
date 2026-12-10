Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919970;
	b=kAmcsTg1/Bp8tJE+iw6+yCNgUGP9+OOYhbBAetXk3ARYCL1UtPpEBf3lVFDc+4kTz9rt
	 n8juD0jWZ+AeolKntiftvuxWBCFU8Z2DQH9UX4uF1bwiv8GSyAiN4YpTIf0fhNF/aqVbm
	 wSFnECfrVdsHnhadsQCbmxJqj0mPt3VplYVja9jHNC2b3OHJSxNXZtww6jMexan/Cz2M+
	 gSwBFdm2LeoBf+MkE6HJReBB4LFrlDfHt7FOwj/C4Kn//nsh/hAexPjCXCjDQO0gTi/Or
	 ADmVxGk8VtqtAmYEZGVv0Ed26QbahltzlBpOuyGe/Mc9+1YpHaLozOmbnxzewCIvzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
	b=m3m9AIY9xijpOQF2b+MMPrssJZvfiY6hckfYao4gGvIq8zs/bfU/+Ol5oGKN5AAdk3wo
	 S4914/9K3/d8XLPinFMzKTRICp6fHr7fuPdDU7Qx9uKjc8A8FunW+ky/l5+G53SsoCcgb
	 mqTwTT7bqfEiuUuhSg08zvzio90uKfrK50xjMFGZsZPyjYEeGfmg/lj93DAPyXrtkKE0H
	 8cU/vAkQB2aIwpU9/nbGD3lHl6mjY0vtw5MDwSQvHHhruxbkDI2umbJZkHx8oPaEAA+u8
	 JcTTQAluXzbtqPRP413T/9ZIYR9vzrc/eUflPU2ZzJFvAxbXJtcrpmSUb5H5vZwWfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fNSznjC8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D89D606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D89D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fNSznjC8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1581827f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919969; x=1797524769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=fNSznjC83d/ysv4pw2XfZh/myke3hqshEW2jRcHJy9Q39Xd0pJ/hlZMuYHWJcT93Qo
         XhB5HbRHA5hrKZYy6byOpkJ1wefYf0RV1EKzjA5KbxZiHVbZn8prHRgZdZGv9YSxJ2F+
         HW1xonoG3Cie29SjFo2AD35kO7qsb6MbBeG+yl/V9kgcJfHPoyVgQ1g49h2QAI55JtSf
         rF5XdGnh78xBLWkqFL1ZRywexhnLCdal/l2Y8vH2TZ7tAYIi79ma5Hl3V/I6gXn4MjOs
         ECtQ1wBStdEPvg/XZk/BuizjWXysCuC3QOUSZYKfOM/PbaMrOHsvc544ADWvyo0Xb8uI
         byWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919969; x=1797524769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=TNmwwAuTrtf1K0OZKE7dx2QAGNMfeaUYF8EzH6Nq8cZ7C21diYgol1SXE5nY+5pQ0S
         FJVZMfVvf7dI3a/vue2U3X6jE0H01K2qoIjcgXcrq6UZCKdGOSYEUzXG1oF4MbuV3hRn
         /TcLGnPSvGBz3HfdO3Rx6rr31Z3nHvm/ejYoG76qjAKQZgRfcnGZHlaTyJyz177Vp5vS
         CB8pNXT9PDG5J+oouSRmUrd3f91I5hk2LIq9EONrJdiQDay3KsmFeE+VV7YqIjgeS7dD
         B09GkjOafsK3eoDG1Bp0lt1dMRpbiRO8/Zukfv4A+USANIMGhYhbEXhv1YRTjLXj+FED
         93wQ==
X-Gm-Message-State: AB4q+uEldDLDN0pbyEGH3EdYfK4e3IRjLqP2yfoV5FoH2NhwsItGf/rD
	+XyRhYYf9fT1VbjTxazsNT3yBWVFna0K718NW1jF7YZ8SK1Lj9Rjjqr6yHuZ1LIL980=
X-Gm-Gg: AZFdTZfgiaeax0vPXur5wj0Z14bba9w/2PxpJy+aOvfb22zwpF/f3YS293j/Oeyq8Ny
	RAzQVEb0siTKBzh7j4p6rETKkAyvsSJYcNCwPJUzar7/mhT6I+TmCyF8szZ6G7X9gn1TuSsPCMu
	AEmx+rXe/0ZY03KVKs/shWUIf969tX8uWNO6vGoEDwoJyi+I2ZBaynJH0QgRKy0ln8gu/w6+pdZ
	ujqX2DB2a8bg82fb+rGDwnc6YuGth/G/kCsgsr/fLAM3V69rCybAQ47z0UCYiwnPmj+biGO9tCm
	Vx3KzMzdS3C5yejVHozdWoKb90rmsZnHRmU6X424lyd/Gc9sLzJfyPma6pEa+RhvxhzKlouNmv5
	qtILvE5squ/de0ccdbovkobt8HUOi4CFgEEoEvjHmKVzj1f9I7BL9kKJCKi9fBzPb1MrI0E/6D2
	CHp1vJ6qLaFYHX4e0XRx+wxncEXg2llXDwMFTJoBdUuf63CPIgNG/2P2hXGbrKgUiqFSTvwrUYJ
	ZWkeaTPX37fI1N65T1yBnxqGVQ2poFKXLR5SGwxzF2DRIgtDUKDXgfW09FrPNzuHQFRgFADLSFd
	mIPEMqyhV71Lku85UL2bNZoE12dh2DF+qwWDayYJIxBeJCa95lEbcQ==
X-Received: by 2002:a5d:5f51:0:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4e04d345d7bmr11444762f8f.45.1796919968660;
        Thu, 10 Dec 2026 08:26:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:31 +0000
Subject: [PATCH v2 11/35] perf cs-etm: Remove old pipe mode support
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
Message-Id: <20261210-james-coresight-jit-v2-11-981dc795deb0@linaro.org>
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

Pipe mode hasn't been supported since we added several peeks to
cs_etm__process_auxtrace_info_full() that require random access. Even if
it was supported, we would have to buffer the whole file anyway to make
fully ordered decoding work. You don't know if one core stopped tracing
for good or whether to wait till very end of the file for its next
buffer. IntelPT has the same issue, see 'perf-intel-pt.txt#Pipe mode'.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 38 +++-----------------------------------
 1 file changed, 3 insertions(+), 35 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 0cc525e88b06..a2df3801b280 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -66,7 +66,6 @@ struct cs_etm_auxtrace {
 	 */
 	bool per_thread_decoding;
 	bool snapshot_mode;
-	bool data_queued;
 	bool has_virtual_ts; /* Virtual/Kernel timestamps in the trace. */
 	bool use_thread_stack;
 	bool use_callchain;
@@ -3145,33 +3144,7 @@ static int cs_etm__process_auxtrace_event(struct perf_session *session,
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
 						   struct cs_etm_auxtrace,
 						   auxtrace);
-	if (!etm->data_queued) {
-		struct auxtrace_buffer *buffer;
-		off_t  data_offset;
-		int fd = perf_data__fd(session->data);
-		bool is_pipe = perf_data__is_pipe(session->data);
-		int err;
-		int idx = event->auxtrace.idx;
-
-		if (is_pipe)
-			data_offset = 0;
-		else {
-			data_offset = lseek(fd, 0, SEEK_CUR);
-			if (data_offset == -1)
-				return -errno;
-		}
-
-		err = auxtrace_queues__add_event(&etm->queues, session,
-						 event, data_offset, &buffer);
-		if (err)
-			return err;
-
-		if (dump_trace)
-			if (auxtrace_buffer__get_data(buffer, fd)) {
-				cs_etm__dump_event(etm->queues.queue_array[idx].priv, buffer);
-				auxtrace_buffer__put_data(buffer);
-			}
-	} else if (dump_trace)
+	if (dump_trace)
 		dump_queued_data(etm, &event->auxtrace);
 
 	return 0;
@@ -3473,12 +3446,8 @@ static int cs_etm__queue_aux_records(struct perf_session *session)
 						 cs_etm__queue_aux_records_cb, NULL);
 
 	/*
-	 * We would get here if there are no entries in the index (either no auxtrace
-	 * buffers or no index at all). Fail silently as there is the possibility of
-	 * queueing them in cs_etm__process_auxtrace_event() if etm->data_queued is still
-	 * false.
-	 *
-	 * In that scenario, buffers will not be split by AUX records.
+	 * No entries in the index (either no auxtrace buffers or no index at
+	 * all).
 	 */
 	return 0;
 }
@@ -3886,7 +3855,6 @@ int cs_etm__process_auxtrace_info_full(union perf_event *event,
 	if (err)
 		goto err_free_queues;
 
-	etm->data_queued = etm->queues.populated;
 	return 0;
 
 err_free_queues:

-- 
2.43.0

