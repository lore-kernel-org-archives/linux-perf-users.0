Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043361;
	b=FoYGOyJpI2EQ/pEYc0kt2cdGWb4ELfhZHydCtY3MB9KcjI3pB4zAh6pXk+hPzynOF0a1
	 T8L1EMVdOMUPEvOctuFB7iQBMhJOqyYejUb9JFuWKvrpeFpHqqeL3dpl8s8TshMna3urS
	 Khg01QQJXwoFAg7qd8uUmovarbVXTxsjHh2YVaI/JOYO3q7gPUrOEZZIn2wP8LFs4VEUw
	 XVpxTeT9yya5x4CLTgJQfYgMuftfwam91zYzs31oiWEoJ0ZELDJjJx+X/NBUpMimYJAfR
	 4OqHU01KK18pB7fDJK+xC3hh752102NnOe2s62pcSPYpmQu3PDw7gqTq4GeF8i+/1Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
	b=1VVPsZys7Cmmpz1hQgDZs0Af/mkdXn8zYw68gFTr6lzaaZhovW39ZhfwOVWJvmqvVN2M
	 t+CyFrXAkH1a+o0PXFVzbAgMLJRKPcXgEnozHJIO6bAF0CTFRYBVV3PZGNcQ7Fx8p/s2M
	 GIIilFACgS9odIfBLliZ+z+USiZWI3oZHrcTn3mAAbsxTGxOC7DaiEhf3ucb4NKKZMIWG
	 9/fkCjx9kj2lRwUXBqchcg65XUFkRQPznGRVM2xpdNniUIUuUKxLbliAzcd2mwrkv/Iq5
	 M/4p4CgunHmipSTeFlK3TqIQjEqTBtV0/cHNU0G6cjqcxieKw4Bgcy2vB4nUe0QpQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8989D606A33B
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8989D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so81746335e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043359; x=1796648159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=U7GxRsD37Y4q87nzeoiHcfPpbFDoP4YLn62d4w9xGDX5d4gJc9Jc+MqquJPoRgBw/h
         CrUKUM1StONv99ObtVFqeXjKQBW2N0mjxhWicd9y4FE77/C/1SCylP+cDCKcHDBRLZjO
         oUfg3PgIc7ohR/ONHszfrThPk2QaGUzad5P4ThsmTUA0blfzSCX/19hq6HBE1v2WAE+u
         +mJbKC124cAv84ChggNTlAxYSadBXkQtkyVk+tNAzrunoRMuBPiGhgQjsK+RudmjjWrY
         7ti7PXs/UseEMTuLG13VtWYX5ZKsf97Ehub0J2d4wmvSxtLb+s8aPIJ37Fdi1AriYa1b
         19NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043359; x=1796648159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=YYvTNf3iKlRNqHuYKDPTaJoj7aUnH4QBVK8npc2Wr67nB26vxWfQ+BI1hF0eCToRyv
         8ZGW8eB0k+TWbOh4V3V/XbwcoIBG9IvgCF71zGgHMIuWWXWQbHMEKMQZxXZu/APoOER9
         Qyo4aKxsKYZNHPiOJLecSUTqPrM7lh31Xx2eZiRqlBLMPn7xnRswO1bxq9tzVPcTFgEA
         m6I0w8rZBRhYII/Nie+SoTGnnaTysAjUmBZOboHMBawb8Rd6MFOQE4Md8Kcwui+L1+dO
         q0kgbU2I6bajlitb38Juf+f/NaVmdescUJQWs470DWHNURGnUNbzRvR4Kni/jId8ydBG
         Rytg==
X-Forwarded-Encrypted: i=1; AL+hErHhDHvfGHBCaNZ7WxHPafIuJ+LUSXJYRJMZz8o9B0P5cQsuRF2JF3/9jlUk8xBYNxbi9QzfGg/4qRkoZ2d4InBU@vger.kernel.org
X-Gm-Message-State: APuU4Z/voCYYK2wmdME7tGVt2tKwj3IWRrkdgHpqI/5UFWMbYozIHBBH
	gvP7ilU74dFbmgTaaYEd+WyN+ESIDTo/3Np7XEMcXAueHljRMI0AZ8fgMef9Js0JrW0=
X-Gm-Gg: AZFdTZdoVH3g162WNiOWUbHpLHxWI/vUqHIJ5xgXsy7ovZISeHvBwbgte6LoudP4dRX
	cwxspIMpthAGuMpZkLTfhWusnAC7nCgdBtYbSgo8U/T/w9QAxMkVYEo12UgZ3qNDDFKaVJO9RRI
	QhUkm5OHFQ0xZjg3MGlyD9OaD7KZjperEkL0JEddFJpZmOxAprY/wd5rTzdYF+7Gert59iIqQmA
	mtx4AE0prD5JMvvoxlqNn/3B5n3qjGR4OC0su/j/ry4MITWql2bp8BUT4SvLpr1rJhWopfIX1Gn
	YnVrQo2+vtMPGkfBFGNERWTlY2qP0HRh09uL8pbLwvxPjueIIRKcheAQWiBCmb4uvKgsyknBQiz
	Gq77glb+FUL905BMotVrViHM0JafSIfGxdUuNZG+JaFBjJUiNAUY5S4uLBO6rHPyMX5W+4tHKBl
	lpGPHjRzryTZx4PX6mzdGAP8CWz1Uu1laK4K7m+AbbTZ5c7NTmzLuryC6hLoV7sW9pksocnCDM2
	mM7VsxTFs+2nTXwFRTP1KGd5lbcaQedtOxJpAnFCK9fXRaC835C5VjD7kG6fcOiwMQZvof0rRn1
	bXxf9VIfGb26tUgivxKn0/gXxl700Qdv
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr681726105e9.20.1796043358993;
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:13 +0000
Subject: [PATCH v5 01/19] perf cs-etm: Fix nVHE per-thread decoding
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-1-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

pid_fmt is unset in per-thread mode because we don't need PIDs, so we
can't use it as a hint to determine which EL the host is running at.
That results in falling though to the next part where EL1 is treated as
guest, which is wrong for nVHE.

Fix it by only returning a guest machine when run from perf kvm where a
guest image would be provided, which matches existing behavior in other
parts of Perf. The exception is when pid_fmt shows that the host is
running at EL2 (VHE). Then EL1 is always a guest, so keep using the guest
machine rather than decoding guest trace with the host kernel maps.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 303e16a54445..6f981ea53ca2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1102,6 +1102,20 @@ static struct machine *cs_etm__get_machine(struct cs_etm_queue *etmq,
 	if (pid_fmt == CS_ETM_PIDFMT_CTXTID)
 		return &etmq->etm->session->machines.host;
 
+	/*
+	 * If guest processing hasn't been enabled, also assume everything is
+	 * the host, unless the host is known to be running at EL2 (VHE).
+	 *
+	 * This matches Perf's guest handling in machines__find_for_cpumode()
+	 * etc where guest machines are only created and used when perf_guest is
+	 * set. This also guards against accidentally using guest machines when
+	 * pid_fmt can't be used as a hint (per-thread mode). With VHE, EL1 is
+	 * always a guest so keep using the guest machine to avoid decoding guest
+	 * trace with the host kernel maps.
+	 */
+	if (!perf_guest && pid_fmt != CS_ETM_PIDFMT_CTXTID2)
+		return &etmq->etm->session->machines.host;
+
 	/*
 	 * Not perfect, but otherwise assume anything in EL1 is the default
 	 * guest, and everything else is the host. Distinguishing between guest

-- 
2.43.0

