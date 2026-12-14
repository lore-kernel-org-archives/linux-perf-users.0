Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260537;
	b=qqpFtbc6yo7Rbzm+fB7wA2yauk+rrPHHLrxxrammIkJuG+eBTD2DaiHI+s/NJq1ru+AA
	 y6cKmD0crAdk3MKltxkN/ypiSaycB3HjCf+MsQyWG7xRgqaV6d77HSUfEEwznPVyJVGDH
	 Gexkwq7BSPRGDVmUvUqYkmmroqWUilwYGm/mXdCS+yPhadHGaYKfySIPEVF7LdMbPG7OY
	 hr2EwlVEsUyVPkzmAdMBeSJChcRbtlSMYOzdZyyd5RYrPv+v3Q5lbjjQXY0WeIXx3vUXK
	 Dwv8AgpSzgqLE45A7m+0Rsql2m4B2Tr0n2gjUDuM8Dn+XROwtQKuqPy8/AG6r/SZ+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
	b=5VPwZA+dclpJDrz5szO44a0tn5cP4QMrOARKKH+sdWSWtWy5Jgx8xwNNr+t4PACkA3av
	 8BSYrCwgdjgpzgNBz6xicRguPZ85Lo1Xug2/c2YI1521yi3NwDZIEv0T4gaQ5I/QzQ4+2
	 S7x+mYZdq4p6L3rsWftVdgzRl8+PEEnaiCQG0AyXUv9jnDNQkbVAcAfJnigeKdZK+JyPX
	 LGZT1kMEZNJLOO+P5lLBAHeBlFOfYMJRTw+EOhnDNjuRGQm5lq5Jt5N4fioFcz8eW5SO5
	 zX5d3Wef01cKbdIl0rcOLm2RIXKhRMBnyXox4JvzPu6fEy5qB9chEEK4zs2fYLp1A3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DNUp5wM6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F8360A3825
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F8360A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DNUp5wM6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2650112f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260535; x=1797865335; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=DNUp5wM6IdSyttSWdozXVC+vPaZ6xU0Qhvs4O5eOiZhqn16zot73UCXQgF1qf0tHfB
         k2QPiJwKEntbjW3mdrSfDK6AkwdMyWtZCEWOwit1C/+8yC0NLyg+rbVXxtJZnt4RLUYQ
         elNxuRHhO7V1UhjellT/6r8oW7imreu5X5zqWR6uk5CpjQRg0eHbbYtAhvdLFq3nJrmn
         6+0gswoWe4dYCin4ObsPEpRCI+DEMBTh4Oc5eG34UwvCWKHtdyQkjU/Z+MMFVicHzG3M
         Mk5nc/3Jo5Llzwhvxxlm/65ef87laeModg3ZvUti4KxdK+3ZnrPXc2zLXZOH4n9KDeck
         1XuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260535; x=1797865335;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRQFE3aLG2vOYAv/DebZLXBcmMcQfJOm2mDN6CGtfCc=;
        b=w3YfYbawxgPosS+8HQnaATkf+fWc8Y04dpy4W+oTWP6GT1jC3ewwSThxoP++hvjq6e
         hYXHfz/o9Ytp902S4cUnw+x0rOXaOXLuKwjHdUe7U93Tz6wfyaTejGjnSMkOw9Jd28uZ
         Vh48YIZuINjDdKFKMuyNjAR34pKxMxTMNRVWF4i+igOu00b9t+/JRa1lxAkJO7YSmSem
         hyu+ScHm1TG2etgFtM9/cckWOMubyCLBWIpvgvCru/igEBggm+NxzK5jhuB3FV+H8fL3
         1DrCde8KvKkohOr2SJGaH5WWQ2i1XDx0Hd2m2lzckuViZrZJSf0NBG5oE4OxPB/XBpnB
         T/ZQ==
X-Gm-Message-State: APuU4Z9wpBMTE7rdz/jHzuo0JoBsSkPAcCUOHSdYkaB9i5JQq0111UWl
	8ey51HqATsKPLAEdIFl4+afFIXrlr7o3kuiWPDHUPuRly5XiWPR/5HoievH7PAIa7rJWhZm48nZ
	2/9Pp
X-Gm-Gg: AZFdTZd7IJ8rQYER7bmAjypizM6U6A8kSv2UB8OyChBrXJDBP2zbrb4vIeDcd7qSo9P
	ySCrAlS+V2KISmrIPso5wC9D287doEBUv1r8DdoisChAShUVlZVHboZiP5U4VVeRsi4BzTCNOXG
	979BtiOWm5za6zN07Iuo3lNqIKMPqTIpLxk4b7mqmOhFd6tJOmfb1Qm4krPGD/KODRfGtNhnExy
	qwqoB5gjMzvJ+Hs0q6ucIsti4LfGAG2ILJPcgrGiJiZJYflUO2AWUwfcrGxu9sXw5U2nd4QOn5n
	oDO72S4dFG7MqxM44IJrtm5bxCzj5pDIIgcECGOOmN84LKOfzhHsWJ36xDTZDNRYAmeyycKbz5k
	e6E9LNaMuHzdN1oKA4xoaCd13y8p2/1CaLzuKm5AYAl6ppnK6zdbFwRefh5lMovQQBdC/lx0B/d
	LOxyGB1qdqcXrslZSiSahy6GpDuz3ZD8FlmBNAEqYENCLPcAAcZbX28UvG8NP6SFuYYxqQRr03C
	yTi404HHiGkfW0bd9C9k1RJWgrA94MhfnGtvSa7ZH8GCPegiM8heCd4CD3px9Ngw2AANuw05zSe
	GEpq6//WIzJqeYYZ4AiQ3Co+mWlFRrKc
X-Received: by 2002:a05:600c:8012:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bc36817ed3mr118340315e9.3.1797260535264;
        Mon, 14 Dec 2026 07:02:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:16 +0000
Subject: [PATCH v3 11/36] perf cs-etm: Remove old pipe mode support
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
Message-Id: <20261214-james-coresight-jit-v3-11-ded477841da5@linaro.org>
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

