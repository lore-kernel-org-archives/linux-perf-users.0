Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074199;
	b=aCLnoGPZrF1Dv+UZ7OTjLZ+t/eFXVJLZyQIzfco99jBV9RB3MOIJuMNTsHucmhJOTKp+
	 o0Kylk48e36aoJfzd6C/PqXiuSStIbGN+3tjHu6sqwZJEfQa/Dwk7jbx8og7x6urnyhx5
	 El3UogilTkbDXiOuVuMAen7tcG0gJfODHYvDahxL0ScWT1DY3XnN9XDn/fnMpNXyLvGaJ
	 AbgY4oHUXOGnF4kNHC+0pTrrv2BkVuviZd+vRlQcAVWlzwApawVnVPx3glYPNcXZuuXYz
	 sNb9xjchjo0mTmXPoLF3Le9yH2LuAzPHSjbJtMiRZjRTmpBvdgKaF9Aurkej145wpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
	b=KG+vbqO7f+4WDUNmIzJcrRvEm0QiLxc+oV0sPbedH4993ib011u7STj5NCKWXr0oEeo1
	 QjymzP/MgkAKcdXvpNEX+sRyA7lou2XgFUTi2bDgHkmfI2GMNsXVMVt+bye9MxHriMNv8
	 OKdfJHGZZOZv1qHWJCaQLujgxK0V8i7SD6nXjckjgontGOFhcxnM7uAf3udCf1UxsuUyJ
	 ltg8AE6BRhnhoOPB9D1SMUqKcSezTdi7Ol7gi8Y8n0Pv9KjAgzoWOpc2iJJxsZW4hthO1
	 9+AiZcmJDEtBuKv9Z8L3ih1jpVvnHTID27eIyrn+JZnMgT1d+O/Jm3WijMP66xi8JRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpHpFBJt;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF63606A333
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 01:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF63606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpHpFBJt
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-586bb7835deso1053576b6e.3
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 17:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074198; x=1798678998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
        b=bpHpFBJtFycmpEf6ZTWJsGG8ZUacHjTCS062LjT6zgP+NeIIHcARKfZulKrUbi9ZNs
         vrjLRMF29l8sSszRhQufOY25aacrkEeqO+proBk8VodnRQRO0/mBmVpG7af5u74P8UJj
         /O7JMjMH0P3mYHfQSrGMddxX4wxhAIidTSJS4ElAJDGrxdBgpNjtdRNozEfLwYFNp054
         2tR69Lbh01aVIc4g6HZIIzwKs3nHQSAc8cJWkP65n0LDmdMan7Z7RLLjiPdEMCuzG87+
         5i774YZ5b2QlNkjQTvFiYVpq36O+3j+HZrvoY7K4syGpxTmB/1827YCoythR1SsFYEZ2
         cATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074198; x=1798678998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVM/jZJ/+oHMVGSczHAW8mexJ4T4qKpbx87yhDCZ1a8=;
        b=nM1irSJt+MO+fPTGEoIirToW/Jg0bC5Sm+IL/dmtHi80UrtQ4pnohTik9+bjD++XfO
         EF+BvHBvJWZn2JDn6VAad4IPdg/N0N69LB3zI+AcfDcNM2/qA4jG1L5ZlfC1mgYo6xIM
         CXvk4Pni4ccB0Tn28fshwm5p4QAMvEYVMtIHx5GZEPlPhEiN5WlrAfs5KfKdfiZYHftY
         sYdeQWBtU9RGUFcvHEX15s4VIpwnIlmhcI9q1Usi2HaBhAseC3KdOvlo9+M1QH0wd5aK
         py3ISLZJYbFYUgDFu4o64Iqd92/UK9QNBDE7znP4FifbsqlRdgF737YMVb+EdPjWYP4+
         f7pw==
X-Forwarded-Encrypted: i=1; AL+hErEj7DaOslEJdtUGHd6o1cgRuIyNRnWoOZ675rMRVtseps9NzSTFXyoeOIk1Dx5JwPmZtPqmuCnJzwqIgJlCWCkO@vger.kernel.org
X-Gm-Message-State: AB4q+uEsbwA6p+HhbJmwwgjT8u/RA5w9JFnIHE8NqxARnQE3DxTEYT4X
	x6MORv1loScMZ+3WpUpB8ggxyz6cMNR8fdv3nXipRgl2NKiuuMxGOhlA
X-Gm-Gg: AZFdTZe4eumbLffqPX97JdWAV5fBHUwa/tia1+llncR0fPU/zadka3K0LpCyeLgZXdw
	T8Y+jcap64y7PpJBDSBtGB8mKeGOy7dNWEQo8L5RFaBddXej+rImCVzUQXlkpYFcPKg+Hps9MQY
	+MzUvIKz6XaqtrEwWghOSfMM/e/aYe+zdBHxifBXQ1OjAIfFw+ewifqNH58Z1QtIYCZC8oJIYa0
	xp0/dr44JeEbfU0hU48vqOqGDSu13xsd8lqGyJNTHzvNjHz02MkPPKzD3PHdwJvAjoFOsTUwojI
	Uq+PGFwYPTiLL/39GmercqG7bsjun6MWsXjmiWbyaPgPlmVJLO76zb3GSwI0uv7M/MgT23imi71
	rymZClmJBggoTShH4CcOz+wiqI4E6R4ljQcvdv27rbtizIn4c6jOInV6zXa97+PkYgUKTX03XDo
	Iu7rYdezPhearTnCkQQq/4Wt4UXbgHzu1pDVTEKXyGShrycDnI+Mb6CXNw0n7Klo2oLW6oETDFI
	bPqamp7A579aqR7ErEdcqoeoaRpIBKSlsgefBwHBRQT1b3955uIYbG9jKQXOc4NcS3EU7YCk7Jl
	p183EZuv2n9TKweRI6sXlxlZHpANCbtZoilcni3X4Y5FJfWDwpaBiuChgLHIt30sYZgmLc1EI1p
	c7Ogm2FdZQXZIQ8tsyqKsz3AfERSSf5o=
X-Received: by 2002:a05:6808:c2cc:b0:588:9171:c765 with SMTP id 5614622812f47-5899eacb070mr6055093b6e.58.1798074197986;
        Wed, 23 Dec 2026 17:03:17 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm10955150b6e.8.2026.12.23.17.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:03:17 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Swapnil Sapkal <swapnil.sapkal@amd.com>,
	Thomas Falcon <thomas.falcon@intel.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf header: Free CPU topology on all write_cpu_topology() errors
Date: Wed, 23 Dec 2026 20:03:00 -0500
Message-Id: <20261224010300.3592671-1-sgd1818520@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

write_cpu_topology() allocates the CPU topology with cpu_topology__new()
and frees it at the "done" label. When do_write() fails for a core_id,
socket_id or die_id, the function returns directly and the topology is
leaked.

This can happen when perf hits a file size limit or fills the file
system. The callers skip the feature and go on with the next one.

Jump to "done" for these three errors too.

A static analysis script flagged the leak. An AI assistant helped
review the finding and draft the fix, test program and commit message.

With perf built with AddressSanitizer, limiting the output file size
forced writes in the CPU_TOPOLOGY section to fail during "perf record".
LeakSanitizer reported a leak from cpu_topology__new() at 40 of 77
tested offsets before the fix and at none of them after it.

Fixes: 2bb00d2f9519 ("perf tools: Store the cpu socket and core ids in the perf.data header")
Fixes: acae8b36cded ("perf header: Add die information in CPU topology")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 tools/perf/util/header.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

The file size limit test covered regular files only. A separate issue
remains in the core_cpus_list loop, where perf_env__read_cpu_topology_map()
overwrites the error after a failed string write.

diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 9eec6deee190..4574519148a0 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -732,11 +732,11 @@ static int write_cpu_topology(struct feat_fd *ff,
 		ret = do_write(ff, &env->cpu[j].core_id,
 			       sizeof(env->cpu[j].core_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 		ret = do_write(ff, &env->cpu[j].socket_id,
 			       sizeof(env->cpu[j].socket_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 	}
 
 	if (!tp->die_cpus_lists)
@@ -756,7 +756,7 @@ static int write_cpu_topology(struct feat_fd *ff,
 		ret = do_write(ff, &env->cpu[j].die_id,
 			       sizeof(env->cpu[j].die_id));
 		if (ret < 0)
-			return ret;
+			goto done;
 	}
 
 done:

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

