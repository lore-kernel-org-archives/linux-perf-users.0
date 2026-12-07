Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618156;
	b=e89uUkKXwM7c92yYGsNrimFgdn9gXaAQOQXOmkQkClYcZT1dATTfnLUgPbd07O+CDI4Q
	 pWZoDq2za7+5ToS/oH/0MEsjgNOjwEyhvYyH7n+LgxDdz5m4jjuRuBCUmRUZL6JJ0gWq3
	 DZHF3a+RkV08G9tkRgyrbVmBi8+dqTG4oo/75u1tD4ZdHhIFgwOE5yegWo6wyBCvT45QV
	 nyFMmgNMcVwVrrFsPLyY0RPAvKnbRN6gK917TEBxpTVQ7G9orbHLUwlMIhjTm8NVz7j6B
	 bOjWkoJ/BcWeFm4RAfO94dFYgKSBE83/KP4cQpxFznWggOCQ1uRT9mijJE29FA26VFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tg2VRU6MhCLnOlflA9ph/NkE4xBFXbtXL6eAZNqfGi4=;
	b=JL1iokJo+NAbjk2ZXrnKXJHaSRgqjiDDFW7MYaD2HDJWS51JrBXw+vWl9rSeL8oJAwyn
	 kNDn/Em6l/IUyOkoV85WwfCo6DBGBsr/VHQ/jcXEOZiF09DT22pmT+VND1+HjMc4u0o0o
	 37C9WjCyxWHPfcUtu1v5DgHo2RBnJgsV86PGH88Pl3lmqVyOWgHjtxUzafR49mypK0oez
	 jPAhZZ2wiVDw+WFp4jb6ias7qUEXa887bh33Z6FlMNQozoPQD/VI0fPyzI5feXxUS6dBJ
	 1ksAG0uYmlHfv/oSUNbc4ym69A31lbVK3IPrhHosLChwvnWA9lf+fjLxGcBn5dqN7zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ny7RNdpV;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF515606A681
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF515606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ny7RNdpV
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso3353511a91.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618155; x=1797222955; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tg2VRU6MhCLnOlflA9ph/NkE4xBFXbtXL6eAZNqfGi4=;
        b=ny7RNdpV3nQfMVR8Z583CAbN6HFdx9n14GDOosfAc3Y7rLvRPtyvJCVbFfWTwYWdx7
         AwMkZJs9nSdDZWJrnMHCdQeIqgcrLspsbhPeWeA86JfK/axMnmkpFL/uTOri/KGbJi/b
         d08SZUMjRTvGeJ1j9buVwBewUoVevHyFpGOCmCcBJrRkHH8ZCSTTLkv5aK5ou0zkDW/H
         qkadQFs5psvovYycU4PMLnZAWCCmX+xxL2G5hef6cX6ytNodh6/twGHUzyPIUOv+DmKb
         /T9UIJI6AdMEm+GTVmEBBXfWzzK8KVFKC+8Gdd627/UPQ4+rv17AZQ64BJzwpTrvBhSi
         Az7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618155; x=1797222955;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tg2VRU6MhCLnOlflA9ph/NkE4xBFXbtXL6eAZNqfGi4=;
        b=GLCekXX55k/ySgDCmeiB4km0dVLrv7krxoaiId3/Q1BzWuUuGNDV9zKZwaF5VcyJfh
         l1ewxqtacapdvhjc2L34FFSesWRyWMJlUAp9Lc5d/Hmf7JLoSmjiB8caLrjr95BQvLl1
         POYxI+Q9aoTx3cb/uFGBFJ4SccmCICMsFJbsCkJnK9jJ7VI4LjK8aeFkcrw8uXmFLPZn
         fzeCKTA8iIf+gUWBOZLs4/GOZlKTyOYfjR4tsGFT5tL+gfWR/q2EJeyO8yaD6j80xFnu
         uyIhiZaHQu3X0km87yJeXQJEEn7PlCKSipmoyE3hxVpg6PTTPh/I4HpEzhL3T3Lv8Bwf
         1ADA==
X-Gm-Message-State: AB4q+uFLFYMOryNtSaYZs3gS6wD57QEgLyD0ltoYULJJr2iKki18DCXj
	qiYVpil+IzfcBW9CqkDBbSwDcKHdC+BWK/IonHflZYYxuwqbec73N3YhZaMJrV0xnXlOFBrzzAo
	jvHIW3ZBRUw==
X-Received: from pgin24-n1.prod.google.com ([2002:a05:6a02:8798:10b0:cdb:915a:35b3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:586e:b0:3b4:323f:bdce
 with SMTP id 98e67ed59e1d1-3b5cbcbc9afmr9694742a91.35.1796618154967; Sun, 06
 Dec 2026 20:35:54 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:24 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-7-irogers@google.com>
Subject: [PATCH v4 06/16] perf pmu: Probe privilege exclusion modifiers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with test_exclude_flag() to probe whether
exclude_user, exclude_kernel, exclude_hv, exclude_idle, exclude_host,
and exclude_guest are accepted by perf_event_open() on the PMU, storing
the results in struct perf_pmu::probed.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 73 +++++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/pmu.h | 12 +++++++
 2 files changed, 85 insertions(+)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 215a65223bdb..58bc9d055146 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3233,6 +3233,65 @@ static bool try_open_attr_variants(struct perf_event_attr *attr,
 	return false;
 }
 
+enum probe_exclude_flag {
+	PROBE_EXCLUDE_USER,
+	PROBE_EXCLUDE_KERNEL,
+	PROBE_EXCLUDE_HV,
+	PROBE_EXCLUDE_IDLE,
+	PROBE_EXCLUDE_HOST,
+	PROBE_EXCLUDE_GUEST,
+};
+
+/* Test whether @which privilege exclusion modifier is accepted by perf_event_open(). */
+static bool test_exclude_flag(const struct perf_event_attr *base_attr,
+			      pid_t pid, int cpu, unsigned long flags,
+			      enum probe_exclude_flag which)
+{
+	struct perf_event_attr attr = *base_attr;
+	int fd;
+
+	switch (which) {
+	case PROBE_EXCLUDE_USER:
+		attr.exclude_user = 1;
+		break;
+	case PROBE_EXCLUDE_KERNEL:
+		attr.exclude_kernel = 1;
+		attr.exclude_user = 0;
+		break;
+	case PROBE_EXCLUDE_HV:
+		attr.exclude_hv = 1;
+		break;
+	case PROBE_EXCLUDE_IDLE:
+		attr.exclude_idle = 1;
+		break;
+	case PROBE_EXCLUDE_HOST:
+		attr.exclude_host = 1;
+		attr.exclude_guest = 0;
+		break;
+	case PROBE_EXCLUDE_GUEST:
+		attr.exclude_guest = 1;
+		attr.exclude_host = 0;
+		break;
+	default:
+		return false;
+	}
+
+	fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+	if (fd >= 0) {
+		close(fd);
+		return true;
+	}
+	if (which == PROBE_EXCLUDE_USER && attr.exclude_kernel == 1) {
+		attr.exclude_kernel = 0;
+		fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+		if (fd >= 0) {
+			close(fd);
+			return true;
+		}
+	}
+	return false;
+}
+
 static void init_sample_type_attr(struct perf_event_attr *attr,
 				  const struct perf_event_attr *base_attr,
 				  u64 sample_type, u64 user_reg_bit,
@@ -3730,6 +3789,20 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 		}
 	}
 
+	/* 4. Privilege / exclusion modifiers */
+	pmu->probed.exclude_user =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_USER);
+	pmu->probed.exclude_kernel =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_KERNEL);
+	pmu->probed.exclude_hv =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_HV);
+	pmu->probed.exclude_idle =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_IDLE);
+	pmu->probed.exclude_host =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_HOST);
+	pmu->probed.exclude_guest =
+		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_GUEST);
+
 	if (keepalive_fd >= 0)
 		close(keepalive_fd);
 	pmu->probed.checked = true;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index e877c3d5adcb..924a2dcc109a 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -234,6 +234,18 @@ struct perf_pmu {
 		bool can_data_src;
 		/** @probed.can_weight: Supports PERF_SAMPLE_WEIGHT. */
 		bool can_weight;
+		/** @probed.exclude_user: Supports perf_event_attr::exclude_user. */
+		bool exclude_user;
+		/** @probed.exclude_kernel: Supports perf_event_attr::exclude_kernel. */
+		bool exclude_kernel;
+		/** @probed.exclude_hv: Supports perf_event_attr::exclude_hv. */
+		bool exclude_hv;
+		/** @probed.exclude_idle: Supports perf_event_attr::exclude_idle. */
+		bool exclude_idle;
+		/** @probed.exclude_host: Supports perf_event_attr::exclude_host. */
+		bool exclude_host;
+		/** @probed.exclude_guest: Supports perf_event_attr::exclude_guest. */
+		bool exclude_guest;
 		/** @probed.probe_event: Name of the event used to probe the PMU. */
 		char *probe_event;
 		/** @probed.open_err: errno if open_supported is false. */
-- 
2.56.1.915.g69d5ec7298-goog

