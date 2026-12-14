Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260531;
	b=vTZ3oAMKAURKU5Rqzr1MFqRyZmAtffqdsqFKE8bx9XmX6TIlPXNtKlNjsM5LA6cy7M0t
	 YjQ7PPJ5ClfW0byMpQSR8huTJ90c9KbwF5on6S/5kEOC+a3OghcAPrq4Jsz3hwabQmosQ
	 rbL8Wo98JzI+oDA+90XG/twivMu1N72myukEW7/n2/UMd6XVdpez2USVvT6yTvexM6q9Q
	 Srz57RDdBGH7lir2Fm5qLu9zqr3106h4E26V53B/dB5uI5uZF3takjUpvL1X+3wJKNJ7l
	 wOth+vAhkRCE8RzRa47ypZHo3hfugjEkmz+akGfjbqOTTWyYJgJcNlEtXXAAdQwizjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
	b=nGhHbsLadMH+MFrs/+dlaEeNK7/nyMiSHFYy0GGRP7pYcF43CGO+Yb4pp3iLPMDhULfk
	 zP6Gm9b8juM+XASUbHKdoO8oHYLsz/bUupJ9AaY7YLXgbmyBeRpRp24zq01YhK6nByogD
	 4859P1ZilIcOdnX/lTUPJvl673cZUnCqMIiQM45i1ALo19Qj4KY3/nEcniHyOWwd+KS3k
	 2CldU2Bhq1/uMu52UE8fag2YS7O6kt45qw/BtQm8qhMHB4pGtLstN3jprxS923czMfKku
	 2G3Kuf+78fI/O5VtIG28zu7MMX2SYmE6zK00IVmNvKrv6v7KpO7JjiXnxSpCr0XRnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMMFvITZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A910B606A6BD
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A910B606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMMFvITZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so33737485e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260529; x=1797865329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
        b=AMMFvITZ//7AYvj3xbnqmWCDIqV+6k2LIY2HaQLwSzbStDd7UfnLtd2fsQoXxN6Vz3
         lcViy31jZwVQ+bm5BfMrDiuujgg1RLIrf15ZbkkUC2TXgEvgtnGq1wZD+fqxxqZY1Z6c
         IrvZawmqVn9KWhBBz3LN6ntVdOMmUYQRe1v6eKW8x+E+8vc2moCpwIcdT9GDwrHFcze3
         joyYp0JaY4qYQXhVJn6HYBVoMT01pQ06Ey0uObWIHQNb/8Q2gxwf7cQm+BZSWKKGfhEY
         Cu6Qn92gBL14EYBtZTKI5RqzBvyh3tg6/Hqym9GuYciSB05ghf5eurfc8nUQDXkL4wKa
         iv6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260529; x=1797865329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
        b=VtpI23I/tutcA06Zay0Gz5gXVgCCPSih+9quKvKBwE2+g8AxR00q4fA8SALctPpD0W
         APRAvEN8L6EmgU/3yzHRWWLzAczqX1xsvLCVOqMVz9vkVypVjD/XjS22wHmX/Z7+eAmG
         KcrjzzNjJbYtwxX4OyrsT7V7RotcIvlbMfUhj7pbjwYDTbO+xhvXyuYGZiEQaDFd2dzq
         ZuXg1WZs0Reui/tZSPWX729wJ797r6V4XObcuKYWAHGH2AWE5zElkLgVFC77N9eNpO6B
         132YKSPBKrfAqOKTsCQuSWrE63dxtBFNx8BSe95oZYu0wj1PvFRvSSpGyIlCNU2YtzDt
         otAQ==
X-Gm-Message-State: APuU4Z8CLH0B0tuja8uAs+phGsxxTkCkPwQLS2ghAQc69SuOutN2XveB
	2qu28ZbIQmiPS3UsyzmkgoL9mgDodWnKw2itfNpiYbNMpUwTwNRLrzwj0wueI9b42bkbOYB4EOq
	lXBLL
X-Gm-Gg: AZFdTZeR2YV09mVOfFVR7CEpBGXSL0wCAuIBAjtyMi1R8Bx+egxPWXQdbgzGpoD35Z0
	1nArsOo1HbMZV5X8zamNMZ7CuWeAez3eP2mznTQTxiOUI5EUHxo1GaJ7lTY929OzDJKj2DMjvYR
	NFbA19hN+F6KiNPNtzWQBa6HqEclZUlEOQOivM2RcqPY8Z89dTUqA3RJKXmUaw3RlXJLFlqt1vV
	zRl2l/0fb8BCcQNj29CoZAxKDRHslLGS4FU/bBuOF8IFzoOnpTyexLk3Z1emB8DSc9+Ol8EAetp
	SJMgpRCfZXQOzTK5/kCNIRYGqFlJ+Y4DmRy4hmkfvx7myo6bIl6D+36ahTaZKa83RP22mBCvWWA
	ddzQgponRQcCXIYUAnuHtVAduEDhoS3h0f3xzzQQv7rX/9yvN+N9JUJuPaZLIxdj9lHnjLS6MOu
	bkxXGnOr2sjJ97+ZeLhLf2MeYk0qnuueoVwJ+gDaMQr4hnMWPK9a36T2w+OL4PIfGtUuUZA5Pwi
	UlSXXwNiNdSdgMKnXafTxIDTUY3vJiAf39ok4nTaHV4qci4Wq+j41OoKq4ArIthjH53Mxzx8z/V
	odyJDC2NEkfUEVxu3A00GrCw8830cbHF1n9RbrJOSLe1a2eTeCllTw==
X-Received: by 2002:a05:600c:8b76:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc34d4f2a8mr132481495e9.13.1797260528981;
        Mon, 14 Dec 2026 07:02:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:10 +0000
Subject: [PATCH v3 05/36] perf cs-etm: Use the exception level to tell
 kernel from user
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
Message-Id: <20261214-james-coresight-jit-v3-5-ded477841da5@linaro.org>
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

cs_etm__cpu_mode() decides whether an address is in the kernel by
comparing it with the kernel start address. On arm64, modules are loaded
below that, so module code is looked up in the thread's user maps which
results in a decode failure.

The exception level of the trace is known for ETMv4 and ETE, so use that
instead and only fall back to the address when it's unknown. This
enables the ability to decode trace from kernel modules.

Fixes: 20d9c478b01a ("pert tools: Add queue management functionality")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  6 ++++--
 tools/perf/util/cs-etm.c                        | 12 +++++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index b9397151748b..f133e11ccc7b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -462,7 +462,8 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	packet->last_instr_type = elem->last_i_type;
 	packet->last_instr_subtype = elem->last_i_subtype;
 	packet->last_instr_cond = elem->last_instr_cond;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	if (elem->last_i_type == OCSD_INSTR_BR || elem->last_i_type == OCSD_INSTR_BR_INDIRECT)
 		packet->last_instr_taken_branch = elem->last_instr_exec;
@@ -607,7 +608,8 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 
 	packet = &packet_queue->packet_buffer[packet_queue->tail];
 	packet->tid = tid;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	/*
 	 * A timestamp is generated after a PE_CONTEXT element so make sure
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f1267..0bc54c281ad4 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1134,8 +1134,18 @@ static u8 cs_etm__cpu_mode(struct cs_etm_queue *etmq, u64 address,
 			   ocsd_ex_level el)
 {
 	struct machine *machine = cs_etm__get_machine(etmq, el);
+	bool kernel;
 
-	if (address >= machine__kernel_start(machine)) {
+	/*
+	 * Prefer the exception level when it's known, because arm64 modules are
+	 * below the kernel start address.
+	 */
+	if (el == ocsd_EL_unknown)
+		kernel = address >= machine__kernel_start(machine);
+	else
+		kernel = el != ocsd_EL0;
+
+	if (kernel) {
 		if (machine__is_host(machine))
 			return PERF_RECORD_MISC_KERNEL;
 		else

-- 
2.43.0

