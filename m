Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260541;
	b=YWwSsJMdsCtniw83BBZS32Y3pNwfiNKxieYeLBTw9+RlLzMUta/xnoXZ5r5Pc8JVGfDW
	 e5E5lfFaHf1C6mLaeZcxjqZRVV6Qf7MxiUt9YSN0Q5PnEKoiuBWEFhWHZbUVnm9LK4lKR
	 B/QIiFGeF8ud8+93+4tb8rara2JbBwaL3yraKUgGcDxzx75FIi4nZWOGPa0nWcpc38tZp
	 MgVg3TbU9SwsArtUTRWh5NOl3DSuX4IDO6lGRXp32PFZ08jgWuI54GY0nVursYhDvKuQV
	 /E7mv9L7zjD2DSaTuQIWrurzrppHybCYz2hT7ei7to23XlG2SM185Wq/MId6vwu3kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
	b=lPeM750i1iWCM4MQqHs8qFvMi3zIe6ZhWbD/P8TYCHrfdm7WjHEENQ6KP4PbWo3VA7+t
	 TO8ClKdOxgNypHyWFwkaFMmby+8APlBEH2WvauU9zbzs9aOxd5JISTh5jwJ2aOPxpTRg7
	 /agHaGbWhPrW08WXk3tyiJLeCSWj/sJb0pUmUGYVQvr3hz+b0G3Vym6xfubH4CKQYDVZ5
	 ivRWJc8AXWKJwdCAwD0AsogVulQcf7pDuPzYVhnpTHHvTW7abbOerV1V1aiH9q+2YdQ/W
	 OjP+/zd36IdzsJqzwu/Ibj/bb35cxifVp5n4ARyB3Icjrkh0BM30HZ2p2+KOOz1TGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LlgZsxBw;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F6360A5BCC
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F6360A5BCC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LlgZsxBw
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so8307195e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260538; x=1797865338; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
        b=LlgZsxBwrvBT42Ah1r8NirwywwaRT2EDk/AMn7NtBM6MsZTKmShI4eyHZpXkfrryBs
         5xDEuo1zqV8o1l6ttsIomoOAHbW8ClXUUgxPGpWFO4dKceq0b86u1DfYDaOuLsHhed/i
         qdxJc8oZKUEvhsjCXd/5+O9Zyfzfd3hyQ3aLF2D02FAldi3r7WNtmiHqzfXE9lxx9oDH
         dxukSgq0eCBEBv+TdSRse+lamSyjKKS8p9j7dajQIUhq8mVImFqPX8twlLAGK4flqvOa
         MVYWVtL1TNF3sFupxFua0LrlTnBP8Ma7n6HuSn31Uw4x23ZrYWoopXsA87PERZdWUqFc
         91hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260538; x=1797865338;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FiHO5m4TaEpbj+rMBYDuvpQTMb+7dvm5iOL/ATpphyA=;
        b=Jtk2hi8H4d7zFVyLULguFuG5mBDlqk5y74oVwKtLGTSI82+pIAOMKwtBHlukDzC0Ru
         yjkbxY80xKQok4y+Hfi3pugVqtJs9MbGwBcNaiMwDe001y0V91rNlD9SvpZREIONNHpM
         W+Ipr5B0D7cbUEgjGI1RI5Jzw0nkH7TzSF3QdtZ+mQSevM7iT6OrMElzUq0zzR80os3Z
         lAcmqyLEQdj6Mb+FrQ4LgpcLLCMv/NnKfJljSBwqZ6wxpCYzCYp9z/e2PEnHsWtCFhxh
         Fgi+eX6CeiYIC6gp+Uaxkal6kQ1tQq8kjDuFJrf4iYfOor18eLw3TMitvNSnyjkYQmiI
         6lFQ==
X-Gm-Message-State: APuU4Z95oDtlCPDRRl/n+on5yvi/bhlGW+fE5zLoIEf3FxE5NoogCEyp
	yaqiwd2QOiYxcBoz6usPJNktFSAAp38p3EUzWG06KY7Qif4/mA67eDNOMqQes3/U1L9qejjRs5U
	ENfCu
X-Gm-Gg: AZFdTZcm5702yfu5H6WAX9NKkNp/lduKhkWkVOLutZAd4O2YMvJNThDBmiKsMv8IRfy
	IaHnoihvtew7BfpUscZIaQrXXicLBHPYWSnsYhZ3MGetREnbTmosrcO52nyoqlmPY4APFZq231a
	5QHDG38Ow3nPnnAF7oZjQswWjma/bo28kSP1XbZj2+4d+g5ZzfSP6g6EfjjBU4p3rtK0ExPktjJ
	Qno04neVqokkSYsVZgvSizJphkAcfGOhj/LJyLD30z/YCWPiU8hDB/1kLJGbTKtpFm4holDmwoN
	QAoPvV4YmCY+W3Lc6MqY8a619gbeCtE8staykrzceg1LkiXSlMznzhbvouWWQr14RxSv686feRF
	X++Y5o5rtaIq3KizZgxRZWS7o6k1KfxQfM8Zturizyenq9s64zNDaS2b46FrF3BGlhAC2VKZQ6z
	7hwbJb90JSAjEE0WJb1WPeTSMSkqznNO8Ea7CjZnAWvimrpbB1bYrGP9Q99HRIx07tyl3Qh38dJ
	RDgsGhH2bgODYlaK2HLwSAHBaQqOHz63ZpKPcFp3i1YEka696Ke8etBGT7wPhqYFE7JCa+ZUk0/
	l5B6ZtJiYbMoG3oI3aAS6oHtksOeZLXV
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr115941485e9.35.1797260538384;
        Mon, 14 Dec 2026 07:02:18 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:19 +0000
Subject: [PATCH v3 14/36] perf cs-etm: Handle PERF_RECORD_SWITCH events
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
Message-Id: <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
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

Task bound events use PERF_RECORD_SWITCH events instead so handle these
too. Furthermore associate the current PID and TID on
PERF_RECORD_SWITCH_CPU_WIDE events as this is just as useful as the next
PID and TID.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a604b1a5d3ab..32a2f4a32e85 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3038,12 +3038,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 }
 
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
-					   union perf_event *event)
+					   union perf_event *event,
+					   struct perf_sample *sample)
 {
+	int ret;
+
+	ret = cs_etm__associate_tid(etm, sample->pid, sample->tid);
+	if (ret)
+		return ret;
+
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }
 
+static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
+				  struct perf_sample *sample)
+{
+	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
+}
+
 static int cs_etm__process_event(struct perf_session *session,
 				 union perf_event *event,
 				 struct perf_sample *sample,
@@ -3080,7 +3093,10 @@ static int cs_etm__process_event(struct perf_session *session,
 		return cs_etm__process_itrace_start(etm, event);
 
 	case PERF_RECORD_SWITCH_CPU_WIDE:
-		return cs_etm__process_switch_cpu_wide(etm, event);
+		return cs_etm__process_switch_cpu_wide(etm, event, sample);
+
+	case PERF_RECORD_SWITCH:
+		return cs_etm__process_switch(etm, sample);
 
 	case PERF_RECORD_AUX:
 		/*

-- 
2.43.0

