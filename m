Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882397;
	b=Frv4WtJk1PjsoacU6CguhgwobU2qFt98ylYRM4LxzeOImEpDK67+8fheDaJp2BOSBkfB
	 cMjg3RYoZGV7LmqCO02eHhwCO3atgCK1QSy1Pcf9Hhzyje/3YgDLn9MfrPlWHIgEF9tZi
	 Qr0ABkJwWZk6O++Hnqz8W/reUNnJmakMglHscJQf6+F6w9b/bpnjdTrsbukgy1f8WsgEv
	 5VUYmKUJDisUyqPEUKiPegm+C6OLQkINb5/WxnX4pBduvB3CEZbmBSM1HIkqyv+7NWm1m
	 EMg/Fg7jLOvkgh+uD1P67uQRaHBv9cIByJM/FdCG56XwlMAnyp8pfWlkMJza89/Txjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
	b=KmGfXogU2b8j0Ooj6oau1qMZU2xqKJshYOgAm3FmHSrKphtnPVkA3TESIOG/e3cQlh2x
	 J4joszyzBxgL+hg1+yj0veYFxjUvsdLxwDStKkXtm/pYjifQws0POFcX067Yn6rHv72T7
	 ccE0lwl5AeYvC0Y7u4kgODbFfPlajtuw+06IrhpgW+YMi+GvjFYNy8Boz6lxSxRFX5AMr
	 YPeIndqjN5vr3T88sVycmsoUO2+DpJWqBkevEUu7kZHtmIZbv4OQ8Q2q2DnmgglgiF7F8
	 cMGEkeFHsMGYwbZAacbiTvOO3x5d3AQV1z8qyb/hImSN5B6O+ZW95/xeM/IOSdnRUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+fY4xSO;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F86606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+fY4xSO
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1690cc91fso620549a12.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 21:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882396; x=1797487196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
        b=C+fY4xSOxYSVewBmb55dWjFgvlVciOgNQei32o6OakV//01DC4RDo3Gq+AuDmhwpj+
         KoR1PBAvv0Eqga2KwTrVUHA5OGw0Kpln2u+89H2yLy4qtiGTOpALkahoINHFZGt/Hyht
         PQ4VNqYmZCZ9UaYpmdfCzT8L9iRuN2HCcsOEmMStF+ysJKfBhZvzSJCNwBIMTfXzzC0+
         Uq+g3WrSCW34Xca5S4791VQ6qGpZAVrgxnDCmSqFJI6/4tonLqInuUIbf+rmbzrpIzoW
         2IRCEYvcnP/cH0AIoK4xWqrugouOUar/5y38T2SvTnqtgHEP+ccrXxhe+Uz9JoNsdoC8
         tg8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882396; x=1797487196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
        b=0A9MESZkmZ/ixrvMAxZe7tWXHfAY8GFuiw8OTEB7zXgRo3ARtb1jrzrBzMopB7Sla9
         t0hH7zcoiNt/Bp8wO/Igtv7j7DDcziU+k+SxN+35t+EnAXP/RyCwSoWop8yRjOWlQ/bo
         83ROZRL9RGC22RelgNac2q/EgDP8wA0O0jmaxdaz0986ia40gtaqmVj3p9gFcSEEXh7V
         C1EwlthXVN3PFpwAWMG94L2E73syzv6nVY7vYmrD98hv266/tbzdd6JeQYLZQ/F2eTwR
         AJFKxGM/dzsHT4a/g5yXCXbYNlxv9v+WEPWTXOO76JcizK5nt6H6vX3yL+aOtJw1kfmA
         Ue8A==
X-Forwarded-Encrypted: i=1; AL+hErHinrhSFamg+NdwKGd43kZCOHKFiCTpthh3pI0ud5x/qkb1T5iVwvGQb73ydJLEjV1RviRE5UDigW33dje0escR@vger.kernel.org
X-Gm-Message-State: AB4q+uFjwZdbtymFMZ6JFY/QPMWk3rpsvtuH52df1L4BpLqvBCLe+ZdF
	iEMWXFP4WqezcrKr/af8VeT6Iw+POx/3qexIJvILnfT6NdGz1mmUIVMt
X-Gm-Gg: AZFdTZf0W+frQXaG7o3UaP8YnvsYCZpueAmBJTZaajiRHz1cK+3mWqy+bKk8oliznB8
	IHN+cGGWO50KscoQJUhoh7Vb/q3XB+I5Itfr45FMCCXSUlD2R2AweinYmVjiWeDezMNAeS5wk9E
	0KYpflxI+28fUix8FQKkE39RnzS9fskpwURG0maPFNNm3OUrlXt2JrEZ/pXCCpNSfYyJ3TmGh0J
	RuXGq5BmgokL09vWONM2mQ5yAl32miRDlFWqfvMhdBNwf0/pLYYKMfKXNMru+wQFdkfCzb+PqL/
	Gy2bq6MPi0fLlrb4fHem01DGBBsIcsH8pcR5OI4xr49GtWzj9iCH86JdotD5AYbE3OkZJoxKR6d
	/lsaFDaou6GtLGfEMHuQsM3RDlDB2u/xDCb+2eO0pV44ikyCWaCJCvaaBvvt9I6Jbahxylg0/Ud
	NgywWbtjlelYqDaBEIDpq9i/nhm3GBMESM1pzVvaam3BwjDc1HM+5k9KWTV2XcJ9aYvOO/5VIel
	2oMloYoIRVdJwJ3KRVGnS3IUrzzCjxj+jgVZ94VQNQIoWMJWyBcCYPUTRivtc6LRK1BbepNdmTr
	tsHlMvNO8Ni+O0F86TTKBcYOa3BKeSGhUYMT9NcrdxwAkxCYGf4Y7zfq
X-Received: by 2002:a05:6a00:1d15:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8e4fb5c23dbmr5399018b3a.6.1796882396099;
        Wed, 09 Dec 2026 21:59:56 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc865aeesm3034743b3a.47.2026.12.09.21.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:59:55 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	wangqing7171@gmail.com
Subject: [PATCH v2] perf/core: Preserve parent lost counts in inherited group reads
Date: Thu, 10 Dec 2026 13:59:44 +0800
Message-Id: <20261210055944.3521579-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
References: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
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

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

__perf_output_begin() only increments the parent lost_samples count,
and all the child lost_samples count should be 0. So fix it by the
easier code '+='.

Selftest result, by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
`+=`        496         496     496

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Suggestions-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
v2: Use '+=' to preserve the parent lost counts in inherited group reads.

 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..ef35cdb7548d 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6173,14 +6173,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
-- 
2.34.1

