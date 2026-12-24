Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149469;
	b=iZuHF69aC2fsL9NMYIEgGjP4wZ+MrzfZnc8RqKSPs3Jq6scSS1/RexoTM2RP/R8f/d8O
	 V7HUOKZF77wln6N/GtiiVSGqxm1jFAV4e+zgD2WXJkVMCc8vdnnVdX2+tXurwBYqDoGP4
	 361sMzZZLLShkyitutzD2T4niNmIwpq4Cx02K4UMyxKP2JU1Pfcg7HqZNEvl9QYfDmNoY
	 48F4oKSQjDVZc1/C+kr4RXHuRd7SB5rnZv1l8K3gznkEKSHmKHrl5pDRLYpYGb1FjqZim
	 aBzBqD/ocMww79m/RqN6xMxUI6Ji0UPyiMJ8/6KlkKNB6SI2ebj9D7llv9+ixrr9cbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
	b=jxAQE2KpSmVMENt6qvnqBAc5mRUP6Np5vWiin4f6FmprNEk5yZEHZy3VU3Uqe76tsI+a
	 d05O9LuTO4N/YU5wHXdFqEpRI+BQ5Ip7rxHZa4W3/DCiOtCbs8S6blm8EX8L8ZP0FdQ2S
	 ZCsURl2TA84XqTiHQZitioplVev/9wxxEC3NihaVttfXvFkHfD0iyoTep4KL9DvWWf5Jp
	 RV+neZb6eaLrf7GQDZPz+2RpywFLTUnnW80KpPVmGaGN35Gs7/XNs1XsfobSeByHse1I5
	 iN5PsgndflMYJGetPjmNG4cOEGHe0FZgQ3N/vlrq7mGOMmZ05EQfTuG8eUKBWZdp8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E90606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 21:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNadEsEd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so18849045e9.3
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 13:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149467; x=1798754267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=mNadEsEdcSzRE0pHvga20nabbYyw7wXDzNsG0mtyUA2rGPcPHj+/wyVvf9ahEf6Utw
         QD4tOp0pRYPAF/0RKsjdvPFC+sRtblAcM20Uf35wMqs/9VxPVng1x+N0JID6d3RHOYYk
         tzSSqc5dqk6ZCJsqwBOCW/3c14Aor8C8YHjnNrYnfj7d9FGFeMiFeGBS/YkQbztlPum7
         uv905j4R1aVcFMEvSeGFs837H2l61GqwVfudE2ayflqh4e3nm+wL0JlvsSo16SjhA3QF
         TgLPOF1LYkuRTrl5/T5jYvtqrKXQFR4aq9xBLmsfCiVJ7RABVK0AfSqOejQKHIZQiHf3
         PCEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149467; x=1798754267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yswavoemGcswV3Em2ZwMDHycBN5RoJoz/k9vZ0HnYg0=;
        b=C6ZHyLtZu+dA/YLdg8z3MqSzsyTYWqpK7Ng9AY5DtczxdzXUneZicZGbg68UR5p3AH
         04mUBGzg6NSC0f8zg3dXZIZxPpKhRECw70/zjnC6mL3zCCH+K3zidd88RPU5us3IKk+b
         okI90Ixpo93JEsYdm+GcTRWR4u0yunxvcjVBDLxPZKog+qiDZbkcbR0XE3yzbwR1SHKb
         lmbOxROjRUpt8WDnsO3fuLlITsswGXwEbSN0YZRAclaQfOup6flnahnxSWwVhKtmxJg5
         JslVMNSZbTKiHc2Lmb0775FVAigFb7SvN1v6nLWDf/bifQym9FFT2eh1TPRjOFveNNtT
         4avQ==
X-Forwarded-Encrypted: i=1; AL+hErGTZU9Cs57ktNdLw8oefLezExlI5oPEs6lS7EkGYt9YrpvtAU84J3cOP6V9XF2JZaXo41y3OOOJiFqDgjVznLL5@vger.kernel.org
X-Gm-Message-State: AB4q+uEpRU+qsgAvIvfA323boUR4dtHHRBIBGJMBUCo9pCTeQjPzbNvd
	a9JMYnQsZTZbDNJPDqFw/iIu1RsOBUQvgWfcovli2gDIBAwD23KeJtm7u1ck
X-Gm-Gg: AZFdTZcXiayzXYyGP0sF+1WMqYgO9LUhsc/IeFAzy27jO9dNAovsqYrE0l6KAb9/zuR
	aKkp2Zs/dAcc4uZwlzJw3vZieeWnAiAKNrJWU1/uxbKVNMdu1d7t3lKBuB2F3WdoQk1hdmvhVIb
	sGmIJJKNB/wcIerERZf6+U89CZcZDqyIJOiMGzrEKUoRx82MGzEL9gACEspGsapfbMxGueNYdB7
	WiXNlaOi5jkMkzGk/kBGsR3ZwV7ybtH8xZMgabfbASCjy9pVRTSB4R/SPTUC2uCSfyHocm0peZq
	mQ3IqF/fwXF4LxKodgAd+6lyB3jaW1jsA+hDBkvxU27a7UVj+DW/YbPx6jSWviS9V3JFJ+G7r/h
	ZX/J6RxnthIT9OnBz8TWwqtnRFIUknYZvFAzEeAlzU4qAswHibFMbKTN0UaAVqzUmPsKVh1NwYL
	oZLxzn3QVh1LJmFrnIn2WRqdSKI6wSMNQ3oUkmFx7norPFWen5M+sfpHwwunXfboQ/sFMGXxv9v
	MrGDxqW0weoJ1AmRMfgRJWeEHg4KJ01racU9Sx9caeGlteoA/gzpuw5D4C/qYB49W1g0n5ZK2yX
	r+TfXIXJkWny8ph5Zfsn8EEzxf3PRKS3RTlI
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr170455565e9.20.1798149467252;
        Thu, 24 Dec 2026 13:57:47 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm420444395e9.4.2026.12.24.13.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:57:46 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 21:57:36 +0000
Message-ID: <20261224215738.418632-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_install_in_context() and perf_event_addr_filters_apply() both
read ctx->task without holding a reference.  The clone-context-swap
race fixed by commit 6f85bca6e8f03 for event_function_call() affects
these two sites as well.

Patch 1 fixes perf_install_in_context().
Patch 2 fixes perf_event_addr_filters_apply(), including a guard for
CPU-wide events where ctx->task is NULL.

Changes since v2:
  - Patch 1: Corrected Fixes tag from 0017960f38a2 (which removed
    the loop) to 63cae12bce98 (which reintroduced the
    task_function_call() retry loop).  Reworked commit message and
    code comment to acknowledge that pin_count currently prevents
    the clone-context swap via context_equiv(), framing the fix as
    matching the established safety pattern from 6f85bca6e8f03
    rather than claiming an active race.
  - Patch 2: unchanged.

Changes since v1:
  - Patch 1: Added note about pin_count being a performance
    optimization, not a lifetime guarantee
  - Patch 2: Added NULL task guard for CPU-wide events where
    ctx->task == NULL (not TASK_TOMBSTONE).  Without this, the
    unconditional get_task_struct() would oops on CPU-wide events.

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 53 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

-- 
2.47.3
