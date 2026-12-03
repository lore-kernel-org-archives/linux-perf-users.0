Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334755;
	b=BOjavThch2MpVAjqyfYyddsYUpy2Wpk62+amADjY9C1cqThkNtgD3dSKyLSaHoW8ZeNX
	 hH+mPerXPCH6FKsuEtPONznrwi2VI2Kpx6hnhqBV+eyvYTISQGiL99JJSavZCTfzm3Nyz
	 SkT6bjCk3mU5PK8oIUG76ldkVeJWrZwXmJNuLYv5RnMTvtXnEQ8kU2JWNnGGRQDusoVgT
	 hpBAk6GTF2u3oqCWBbTMj2L2dd+rUrj3LxQPicEWxMsZhheJu6ZZcpmkVxMlwRkh1x41d
	 iZUGZSyD4tncz46hqFAsAVngYgT0MLQxTlUY7+1npmA0mJcq+7c1kugNQmLBB+a63Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PpEfHScA6HL4AjcTvy+NgjWUqmpnuU1rIeMEIjscWyk=;
	b=BRjKV+36y1NNAwK5KSr/WEE18938i/PxpZhUF1HVZAGWcfMG31id9Xh2hE2Z00pDKTho
	 yVhB3dz381IRZT5R9bZU3eb+NkgzcGw9ox40HSMFSQYLS4sGnTywDqx1vqOVpLNS6b459
	 2zljwa4k7An7D3Ekt4pRMu7cAL5gPcd1LPNQJUK1bMW2J3CV/hgEYmX0d5kQFLH59oW1h
	 YzTdpm0J/ozvWPr6KKcrMMc1ES5XqqMrRxzccb/GFg0czHWfelN+nRnun+YxFyS30ybAg
	 TcEzVDoxPuNg33xL7/hLcduUmyXkxvu1kj+QzmvQMkckJl3t3ZROB+Pve3aQJIcrH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RPMTkFnb;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D4606A691
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54D4606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RPMTkFnb
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86287b38a31so443631a34.3
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334753; x=1796939553; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpEfHScA6HL4AjcTvy+NgjWUqmpnuU1rIeMEIjscWyk=;
        b=RPMTkFnbXpSBg7Rx1gy3m5QgC/g+K9Zdk/bKywByCUo1b10BGGUv6tRORK3nSU/riu
         6VwzJmGqcVM5gDCcpO57XZTFyKxnQ+JSqQRvYXkfAHKjmPgTVVSopfCAG2wn/lgpz/mU
         tZRm0A6w9x8L5HP7x/qChNZYQua2D856vFqru4O2Q1pm2oeskplg0kMyTVLD3SLwp9w0
         zxJ+LlCa69+ISlVmsHws+kUVfPRPt+JawCrp+Aspo8ICQFTl7d6sTziqFEpVliETwlue
         c+2i7+94n/UxSlcVlV5ea4T9MYgrmJRFaizgnE0yErIA+wnKYbSeBbyNlYRmSzm0WSne
         g/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334753; x=1796939553;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpEfHScA6HL4AjcTvy+NgjWUqmpnuU1rIeMEIjscWyk=;
        b=T69XYksn2BCZlZOFAdynbl8GFwnvLYFsY8/VJ4qLPWBdOfaUgxoZ9SmK8ZIFudsj4g
         4NTGOcPosYZUNCItJWbH4FCpytifcp3OX1c4UDMV6u6eJlIHs2XMf0RXJEwTi8YNpjsR
         R5157wF/gQA6Z0tmjCaCtNTwkaXNF3g0IrQMhiiejMIPPBug4wRYZxYW6peI6iejFOmp
         kdqpqw1sd6/MCAhGUlwFFDfZwtlCn9AXfPwdcyEp6UPkNIvtCy4exS1LWUnQurLsOHgy
         w6zYazhEs7+/72s43WPAHM+fJtX+UpSnUFwhY9Favr4YoBn52pxUXDcnedcws+IWLvvm
         iNOQ==
X-Forwarded-Encrypted: i=1; AL+hErHhLExPdJQPwLYzhqSc653etUcWvZrTG/UdP1pENLWvCOdePaaJXPq5TYaGRvADp1XlL77X1pzwWXqkK21urYVl@vger.kernel.org
X-Gm-Message-State: APuU4Z/WkAImxy3gaIBU/50v7VIKg4Jht9BWPe9D2+5ArXaDE775ekjn
	UiXA7VAEG8rF4XCx3Lb+FCb5M08fSvaVPUlic66n1B2WGDKRbkFBegYRfgUi3Qd8GmlTUWsPnhC
	d4zI43EgPRw==
X-Received: from oojq5.prod.google.com ([2002:a4a:ec45:0:b0:71b:1b35:a5a8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:a00a:b0:71a:fa06:4dd7
 with SMTP id 006d021491bc7-71b39448c4emr29937798eaf.28.1796334753234; Thu, 03
 Dec 2026 13:52:33 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:11 -0800
In-Reply-To: <20261203215222.1392035-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203215222.1392035-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-3-irogers@google.com>
Subject: [PATCH v2 02/13] perf off-cpu: Fix swapped PID and TID in direct
 off_cpu_dump() samples
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__set_offcpu_sample() unpacks the first u64 of an off-cpu raw sample as
p32[0] = data->pid (process TGID) and p32[1] = data->tid (thread PID),
matching off_cpu_write() which packs (u64)key.pid << 32 | key.tgid on
little-endian hosts (and kernel BPF matches host endianness). However,
off_cpu_dump() packed (u64)key->tgid << 32 | key->pid, swapping PID and
TID for multi-threaded direct off-cpu samples exceeding the threshold.
Pack (u64)key->pid << 32 | key->tgid to match off_cpu_write() and
__set_offcpu_sample().

Fixes: d6948f2af24e ("perf record --off-cpu: Dump off-cpu samples in BPF")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_skel/off_cpu.bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/bpf_skel/off_cpu.bpf.c b/tools/perf/util/bpf_skel/off_cpu.bpf.c
index 72763bb8d1de..eeb2cb8ac0d8 100644
--- a/tools/perf/util/bpf_skel/off_cpu.bpf.c
+++ b/tools/perf/util/bpf_skel/off_cpu.bpf.c
@@ -236,7 +236,7 @@ static int off_cpu_dump(void *ctx, struct offcpu_data *data, struct offcpu_key *
 {
 	int n = 0, len = 0;
 
-	data->array[n++] = (u64)key->tgid << 32 | key->pid;
+	data->array[n++] = (u64)key->pid << 32 | key->tgid;
 	data->array[n++] = delta;
 
 	/* data->array[n] is callchain->nr (updated later) */
-- 
2.56.1.915.g69d5ec7298-goog

