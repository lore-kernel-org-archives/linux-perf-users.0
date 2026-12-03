Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334752;
	b=wwI5gF3G/QAx0iUmfjMJ+r4mAC+VHAWQLSvPXaJCVsbL3b9WvtNYuLj2c0JaI8jUNRa/
	 7ViukeCKKLk3EBsVi04MswWB6PgXbGpj5l3Hb60Ouv4xcwdU9Qdps+LzN2x9glS/Wy9i3
	 R4KcaiTQ4dPa+FF/ivsY3hF9K40Rp7v1mn7OU00AP9sQVM2gn8cQ4MhHf9l5M/L3UXIcq
	 uF0yWs8tUrLKZrm/FCj51llhu/9PJsuk0Jbsz5CDtmhzhk/fi/T/YjPS1/bUoQwxFCbjX
	 AE9XJCKqTR4jrglk7+gvGCeiw/oJ1PykVY4TG9qbLJIzoafs52l4kRrZCzYZBwfDRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Fjva0B+Vk3Xdl2GDtdnLyGLyWqWCwRnX4mPINhoyRnk=;
	b=gjtAMNnrEV1wWF3YXozgLiZ/U7K2AXj7V2AxDd+q8fdWj5ag8wV9dxR91sYFvmO8Pwhs
	 Qlwo3sIWHjwV+mnfurYkKSxxpBIG/3/dJDKV1jjNnAXFpnU89f6UEkzcQ43yqhs7GokFW
	 3f2+0MieT9w7vYmwcWnrq4fS1fgM2u4O8WKb/QW+p6i3vKWNXIunCdjoP6yYj/mDOyA+Q
	 kqRwfhFkCnp43YOw6iqSgWRAcGOYlQnA5hMS8VziF4CVt7RL5vYc5fggwnsXdFv0XNTuS
	 RTZqqzAkTvkoDHazc+gUQb4PFyG+dnzwHZsB/JbRmJrohw1BQhEynrkJgH5IJi0a6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O50lNgqJ;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60780606A33B
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60780606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O50lNgqJ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso439958c88.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334751; x=1796939551; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fjva0B+Vk3Xdl2GDtdnLyGLyWqWCwRnX4mPINhoyRnk=;
        b=O50lNgqJr7pQGVfU4811uYA+bdfq5LaNG2Ce31uWpQHbf31jt5BPWYZJf3jMKo2q5u
         7G3UAykfqy8n+tBWMmGpnM4ZAc8JLdh8Ay4RqHYTkq30wLxWy8wn8lGsWUjvr7L/lVgP
         by2du8FvBb0vY2HMUPUXxwmhdPd8C2+o2mFAlIEB3SUcaDYQzjlGVeaXOaIqBZmM8P+m
         aV3TkUMQw9j0e9Uw/taum9DlvyzjZWY/73zw5UxGbZpv7c/96mH5UG9Ew+eJdalvhJbO
         uVKYyoMuYGFeQm3VRD2WICcXMxvd36HrbYdN5ykk7WG23jwl9Dj+4uNPCvEnNAf3cLXd
         Uo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334751; x=1796939551;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fjva0B+Vk3Xdl2GDtdnLyGLyWqWCwRnX4mPINhoyRnk=;
        b=YT0CI80mAUQM44hNAQDxGN4u48MP36x8y6/+8AG5p2WwC/d3zbh9a5mTXAXnGPb9Ss
         wDSpd3Y0VMRd04D4QldC/IylbYl7hWL3rKEtHmJex/HuwTDoViu2FVUfUawTqK6ZpRtI
         8WvW79sZF7GYKEJiFPWDW/LX09zHK0S8xT765Q0gTaG7BJpob7E9HTHeTvdWxAoO5SdK
         0oofEQQOMtlgQykJF9bpSxmaAHa0F61R+Zlgg04/MC1Zbfd4MOLnXnn40LwAqB2UgQ0H
         t49VtqlBGE+fVY8B1oXor/cWKM7OZ1NPC5ksn9QjE9NsYh7Fj4xfCqSxGiPzzn/hcv8a
         mT3Q==
X-Forwarded-Encrypted: i=1; AL+hErExPjQXhCsRjNiswjZYecFzDr3QGHeqVfmYL0F5NAdFtDE1ZDbNNAJ4kSu/MenhBBI3FsAkG6lc4yinoys9kmmb@vger.kernel.org
X-Gm-Message-State: APuU4Z9f3LPZSvtGe6HdTydTeMAZSnx20gUEQzkZYeDgnOvV3XaBPWPC
	4sEEBkvo//zX7n7jTCm3Y9nfX7bnz4fdXAa2gFHmYrPQ55jUUUJgn7yn8ZPSpb5RKD5UpJYPOfp
	tpQSVs80RhQ==
X-Received: from dlgn24-n1.prod.google.com ([2002:a05:7022:b198:10b0:1b5:d170:5e1c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e51:10b0:1b5:10cf:c402
 with SMTP id a92af1059eb24-1b5d70cef24mr172083c88.10.1796334751196; Thu, 03
 Dec 2026 13:52:31 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:10 -0800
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
Message-ID: <20261203215222.1392035-2-irogers@google.com>
Subject: [PATCH v2 01/13] perf off-cpu: Bound callchain length in off_cpu_write()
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

off_cpu_raw has MAX_STACKS + 5 entries and bpf_map_lookup_elem() copies
up to MAX_STACKS frames into &off_cpu_raw[i + 2] (with i == 2, occupying
indices 4..35). When a stack trace fills all MAX_STACKS frames, the
unbounded while (off_cpu_raw[i + 2 + len]) loop reads off_cpu_raw[36]
(which holds the previous sample's cgroup_id) and then reads and writes
past the end of off_cpu_raw. Zero the stack buffer before lookup in case
bpf_map_lookup_elem() fails and bound len by MAX_STACKS.

Fixes: 74069a01609e ("perf record --off-cpu: Dump the remaining PERF_SAMPLE_ in sample_type from BPF's stack trace map")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_off_cpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/bpf_off_cpu.c b/tools/perf/util/bpf_off_cpu.c
index 71933a71c8d1..a3fdbc3c907f 100644
--- a/tools/perf/util/bpf_off_cpu.c
+++ b/tools/perf/util/bpf_off_cpu.c
@@ -399,10 +399,10 @@ int off_cpu_write(struct perf_session *session)
 
 			/* off_cpu_raw[i] is callchain->nr (updated later) */
 			off_cpu_raw[i + 1] = PERF_CONTEXT_USER;
-			off_cpu_raw[i + 2] = 0;
+			memset(&off_cpu_raw[i + 2], 0, MAX_STACKS * sizeof(u64));
 
 			bpf_map_lookup_elem(stack, &key.stack_id, &off_cpu_raw[i + 2]);
-			while (off_cpu_raw[i + 2 + len])
+			while (len < MAX_STACKS && off_cpu_raw[i + 2 + len])
 				len++;
 
 			off_cpu_raw[i] = len + 1;
-- 
2.56.1.915.g69d5ec7298-goog

