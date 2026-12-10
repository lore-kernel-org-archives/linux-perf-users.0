Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919974;
	b=4Vef+xV2h/kT0u5kAEiKZ0223Nik48S1D1okBbC9oxes7AchQ27zqXMzuQDeGQJ9yte7
	 3PHpGuclxw1ua2DThz0Fvh8S/RYAKuRebz/XJ6ioFGoCPGA7Inm1Rzfxo0296E3s36FWm
	 Saz9mNY8DhW0khUWxJrvrafUwneh6m3O5D+ff3FA3RTciFObRvM8o1zrOlndh0mZcb6V4
	 j0eA3mNAJB4o28UkyV6I9oFLnKSfH5VXBc3L5jdkHmM4n4hi+1NvzwNgZB/m5q2ObAwJG
	 j0qwlNRjawsurcWnGzIvmlAZML2eJyd3QdS2uMgy9ipxYwCb8YAfkklOfuXn4MDLT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
	b=43y6hTJh/yFZnI90DCEhqdmf8wpva3Oqzh/+IpL7nfuI7+sogT72iAxRGLI6kKnPFjh2
	 HzXFSaC/+S+BkZiJbrSl6EijNh+PRncDHrVmi7BRDEPQCX6l14972s1XcZP56Uje0BKOu
	 CbTBrYsmOcQpdiA6KMUAyGoMhgBhKU9jdHsLTKliCasN1Bawq/rLmNucqks1z103FFZ3r
	 aXjQHA1KTMgdimDHYu6MBLVWfqRsAYRZuYaWRrKWFqbxePrmZ1KvPDZT7Vatvj61KvpIQ
	 tLI3FyCcqlmgS3pGnMi8YceJ7uIYKShJQlUuPsKGbXqZ694yRAnLV+0wv89A0immjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u7ouaa8g;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A11606A6A7
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A11606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u7ouaa8g
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so95235e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919972; x=1797524772; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
        b=u7ouaa8gtiV9zVzAcZgr/PIcqx4qLfNLGWHTZQZqVpgtYTrSFppvWCLuxf3llap4lr
         tPYc+7mMPRuNJ8VVAj6PnNU14D4NJThMe0Gsvthb9L+kjZ8jbAt//ICicm09M/hgMbQN
         Dp7wSZg7JhRDX4rSXgK5xId2TW9SQYxzovorUUJgmvbWAvdhvmApPMpUck7UySEICDYn
         NZzuTZYl5R1W1G35Ph+q7tm6UdCSfTq1Q0bo5USpIcmY9H8fMIDSiSkxmrfuxoapN4B8
         p3dreGwdOW+6USSVEjVAq4i6CcTzMrOlah4Gi9qjUm6SpX3elRDMRAVHGKWFo1ZL/HJi
         vfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919972; x=1797524772;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
        b=u2b4wngdBh6Gd+xRSL0JXjv41wpweGCnCh1T39lTOZaTBSIbA1rW5+bEkKSGxBBlYs
         NTTdThVWW0La39zRMGyYBnAfbJr/3T+PO3vclo+m7YoML34HK2w8rzswXDB7Fur/fTdB
         INaEP+KvYqT2vk3Irxtha6gTaRGiifiFvadHxdlRLUCSIPbScuoM1CZpu45IGf6F0GM+
         y23c1oGWj5CeTjgZgBPglP++DlWa7XUkvRq3O9C8kcWv0F6oP+RHtqY57v8zeBXk5Kw7
         ZcZ6VeEPvRewarKe+GSgQv+PaQr6ZcZwj2Qb62qH/zvCTvI77sa7DQaNQ4HmbbGMy6vI
         M49Q==
X-Gm-Message-State: APuU4Z+OZiBQ9QHdvyKLMKs5+KhqJ7VwF4XEnTSZ5M2hk8j0G5fILAtX
	INU9IOjNDbggjZzlpPkD8atrETVrZakHucM8F/VCb3eLk2Nla/frBAjrDp/R4eUPD6o=
X-Gm-Gg: AZFdTZdy3k6WYvPM0cQzxCh/p99yD8OkZB0QtdCrLJtX/wyzinIQVlKluIVfeYH+whQ
	4CtftYVSEZzWe/AJLm3Fk6JGyDEel0NLtDmv1x5nGAjpG248/G2errQCtxVYj4ezaq9UPa42PHb
	FMVRPDzppD2XFSaUZmws6THRP4CuwCVbTpT8qwEQ/K2VswJvieqIj29Y1l38hTwkgi6tuhqtxHh
	oH0hrwzkvAdriTjmvNYfCqM9Se6vE4lDUP3QHHq39ZbBZzfTAyXTY1RYp4WwWdP1cspeau10eB7
	YBhE9LhND8KctEJjf27QS5/70YXYwxIN9f9+qnhax4MTjOq8EuVAvALgl1Kz+MNgsuEWh1bpb8K
	Ojf2MrbGMRzEqZKUjbShpStFt8SzngyYil/nR5tYxk4rGUIcDU6SZcORezd5qtp5f0VmRa3HrY/
	8vBHz+WQScXCr01aTadVMLlL6snfvoONjZkChVJKMkZKPTAAAYnc+mvGm2BjJVfBAu2LnG+GPxa
	g8A80Cp4wX4HSirJ3jl7u9u5IUv2+aDCEmKfux5ycRG/MIUlJyppcxvcTB0+NjKvbTx5SRM00Lb
	2YcMMpNweWHxPwFTYqL5vkEIsZBEMaxg
X-Received: by 2002:a05:600c:3e0b:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc26167200mr8317155e9.25.1796919972134;
        Thu, 10 Dec 2026 08:26:12 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:11 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:34 +0000
Subject: [PATCH v2 14/35] perf cs-etm: Handle PERF_RECORD_SWITCH events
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
Message-Id: <20261210-james-coresight-jit-v2-14-981dc795deb0@linaro.org>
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

Task bound events use PERF_RECORD_SWITCH events instead so handle these
too. Furthermore associate the current PID and TID on
PERF_RECORD_SWITCH_CPU_WIDE events as this is just as useful as the next
PID and TID.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index ff6239949066..18e6b8748d08 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3035,12 +3035,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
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
@@ -3077,7 +3090,10 @@ static int cs_etm__process_event(struct perf_session *session,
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

