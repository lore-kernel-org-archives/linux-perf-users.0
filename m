Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710376;
	b=Qz1m37S46W9pF+L92bgidCCjgANusJTNw28WtvWGGGzwVsZS4GJK/gggqRXO2oysguD7
	 IkmPR6XktRRG3x7gOb+jDbhbbpoLfiScAXkwsfF1ObIOqs4AUsg4YqMWouuoGMFKlAGUL
	 SEW4MoUEBJ2LU0r6znc1Q4kHEOcM2YNqfwToLyt70oS17qm3+D0TtJF0febdw3gy+csPT
	 f1I+ezUqesEWCe+J7H3qv68iNkk1S7rRAgPlnvpl/Wlve8C5XqxxTKLB5rPofm9Ibb1pj
	 QQsoCXSh9GPjvnNDtuz6kSN/5vgtrvsxjlHnZIeNs8/G2+n73JMFGVgobRh3xUJOetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
	b=SpVeLbjl8u4msh/d6XQNMppcK+MgMiVmZ00O8tL63FLlik/ziqpgzxHzRd8J93yMO4KV
	 OV0pp7kOSuMKzAHLfHHEFYDUjdj+BgvhX9LT7vePVuvuQrjX+ttIzeGyHvd1j2cEnCWhe
	 K/qzJgNlvF8Gcy5WczVeHBPQ2kvC6V7g0IvmXwBZW/yvnXcU0LgZ9jeZ6ouN0zZzPem2p
	 pPxPKym7mGCb1bQMc4bdo4U8tFB3gDwf8CeLKw1FoAMhjU3EcHE7pS+9E5CiC15z4l1qF
	 uq4bbb0ssk/98gN5Scj8nh5ppiD0FZCkE5nmle6P0pLrWhwejxvS8yG7ivCB2Cal6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cK362huQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF57A606A686
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF57A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cK362huQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503478eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 01:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710375; x=1799315175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=cK362huQzcOK5ymweGoFspZDOHftT9w7qX3eM7dx5PnmS3/cQBHcJluV2fkT8erWjN
         +JWgC6VNinsEDDPCXQAjiDd8xNBwSIaremcpyc40GNMqWXYlaw+Zieu72lzPZhYdRvDb
         gTqAUXc0CTFd5Z8+S2q4WYzq6ttulP3sRgknLDZwNSjpD9NlrnTD7H0q/UE7o8LvSZFy
         q36oTcIin/nm9w63jqc8J0KRDfjOqgOwNveEVDGb+BbUDt84hcwQhAzVcXLTtcrCDjUx
         lCKD/MOa5XabP84sq4YVx404pQAx32EjFNJmf2sYHbOFymA88j3HYbBko/SqFgLxt//y
         gW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710375; x=1799315175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=cf4jF/DjWVf+T4N4tuiYUgY45ASnuX8jGZblZXC09MfEMaL9XWikGptvQiYfYT8RCV
         xrVuRbI48/Ogsot2eilq0/8AGAqoWMKvVD0g3plyw/oy2FOgmraTxY7qB10AzESe3Ntf
         vBkZCI3joLT0uYZwQG4Am/maR2sifdlUlmU7mhVwPll8u3G7ICPCUbbu6+7fQERbLQgl
         bOZ4drZsfDWBTBaugSsgbHb4pWmZ6yUqGiJaIbGJ4FiuRSIlbbVwPboYHj+KUmATQ15F
         4suS6we+NHlZ8OOoWBOXRXuqcEcKD2SI+gswQ6hca+n+q2pm8jqghTJtTBe2imbzwh4t
         R11A==
X-Forwarded-Encrypted: i=1; AL+hErFKfkZKc0mGcBRt2EmEUx9MDkCp8/EnEWhPmzXVAm6OGIMOIvqQ5n0GZG01jqVLAIS4L9u9RHUcwNTmYG2Bn0md@vger.kernel.org
X-Gm-Message-State: AB4q+uEhyh4Uatjywx6lcSdFYGBchZDsGuLaO7VmwOzSe2l9SrUX+B22
	6Eb7woo23QBljOMcc4F3tw0DhL16umMSTxEpSoYBD9rnty95MrslYzXnuI4GsvVgag8=
X-Gm-Gg: AZFdTZcl1Eb2X45o/afte+VN0sa4PZENcjIHy9VrizQAJ1YHkkrLeb4/4qeRJ4KdCbN
	RqgZ3KdSNWh5NimnBiPjzJDiv5DH1ZKhOV6w1+vWnyyzMkZjJ5RGri9brGJQYkPipM7ZIO7ERbp
	WqVF4eWFhe/J7IWOBO+CpeXxrjA86CeMcmMbUHYumU4Stf9rlKB1OsbV2uGGNQHmkH3zs7vTNYu
	O6GwdaxiDBVUdW0AZY6fpoQEY2idvKq7B76eqPfhBbUvC77EQZDgq9BHrTo9CwHBcvUwGHPW8Kt
	Cg957V24Dqed0qLg1+guhwx3UYsy7fIwfHPMUYGOqS/uDHo+Eb2Fyppo5Kk5rLxKf1wf6ZDRB2E
	8i3mxdgI2U5sGNqqFqNnZyHe9pP42P9cxd6LmPxhMYAyu5dPibzBSHPVN9jrdiA9E1FpCc5YJpP
	HitUCr+D9xZqcPCsG5T13FpkGrrP3eOhobLPtoZw0JTEa+kOW/qQ2t+9c2EdUVkom5yHFtaL2DO
	stiu7sQdCLLWpCL6jeSZQSfwr43W0yIchJp3Zic2c8Gtf2ewjXzayJYaxJTQhd3S9mU2+7RKQzS
	4z9Ag4ZZQfx+kFQQx4vetAK0nSosARCp03PrmqZ139bkuP/EsDn/Cdd1oOm1oPSK3Gzpuca75gW
	w9w4EGmom9lifgRlJXzGhXBnFRLoM
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr40278555eec.11.1798710374693;
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/7] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Thu, 31 Dec 2026 17:45:41 +0800
Message-ID: <20261231094534.8784-15-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Fixes: e9a023f2b73a ("drivers/perf: riscv_pmu: Add riscv pmu pm notifier")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 18127dbc1f..b358424ae5 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2086,20 +2086,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
 		switch (cmd) {
 		case CPU_PM_ENTER:
+			if (event->hw.state & PERF_HES_STOPPED)
+				break;
+
 			/*
-			 * Stop and update the counter
+			 * Mark only events stopped by CPU PM so throttled events
+			 * stay stopped on resume. riscv_pmu_start() clears the bit.
 			 */
+			event->hw.state |= PERF_HES_ARCH;
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
 			break;
 		case CPU_PM_EXIT:
 		case CPU_PM_ENTER_FAILED:
-			/*
-			 * Restore and enable the counter.
-			 */
+			/* Restore the configuration even for throttled events. */
 			if (rvpmu_is_deleg_event(event))
 				write_deleg_hpmevent(idx, event->hw.config,
 						     get_deleg_priv_filter_bits(event));
-			riscv_pmu_start(event, PERF_EF_RELOAD);
+
+			if (event->hw.state & PERF_HES_ARCH)
+				riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:
 			break;
