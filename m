Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919960;
	b=eIDGRFA2W3WccAryFvHPwBzfkNDeI9iJrorvryACHW9agxg6eOKpdW3Jje146G+vdyIl
	 UrdVoeZsn6nvw6b8NSroEpH89k0tF0PyCs7ETlZKN1z8tBKnQlyrwaBRXHnLr4t0UFwOO
	 WSgXBm47LGw+c1ClS32+6CzJFF4bZFCtQc1oaN1yyl0Nq5OgtBYNk/sED6BDhPW/rrw4G
	 DqSjei7uc3pHemeFg28ccpAYX8hqou+Xc8h1GQZzkXPzPZIXxog58CaLKk47tJC8/0iqH
	 /zObT92ogRmwl2dnNI2O/AZfHm0p8LqGBLtrhBSMdTSbYnfMVmEAnjunYsajimgZmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
	b=VTvReNL2wvv1ZWAzBvApqM74YUyk8Izfr6+swDz/EOTAtAQbNveMQWk72Xw9emZRSFay
	 v9OCR5D890IUl6inmEohGpr8VDfpjuQZzCEvSHfXM4s0xsvbavtx6M+M94vyLsVsCfEuZ
	 lMUKTibpe0w5yffIuAk2uxEWLW4JlY9xAJF93eGFSPHTnWB05xcz7NXJRfnrqs1YkNQjk
	 RXQOpiMbrwtL7DfReEFt78PxJ5Yr+0pmVnMah6KgUdJ60bx+32cVyZq2aDNrMmbjceReJ
	 m0zOd7n2Gz+n2d6Dsa6YopSlfaPAt9imceDyKqgTwsa3pFwBXd9pWcaozHnuqKtII+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kDkr3ELa;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E159606A33C
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E159606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kDkr3ELa
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso571044f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919958; x=1797524758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=kDkr3ELageBRTgUoagrEoT1DEO6wNVbk20tE2UbIGLekV5JxwUyeGNuPCvWh8OnDzQ
         jBc3d27efr1OmSKHZKia1UVm+EZ83O69dkkk8pfKuyqJgvu6VliKru9UgoJ3XA3faqFT
         osQf65sKbY01YettHThBlL1EBmgl0/Yq7jbaTcyZO+8vuZ8DSTl1u6NRFRRgyZ8/0Q2y
         Ish9kxbsN5wm+qfMhBpW+zweiSq7oQNzf0oWy7GPTFtZdIgWDT/+HG+uqSZtiOzTHcqI
         /W2XR8ZASlRzcdRyfWRVltpkMEqHb+8LTNOU5AAEO+CH9Fq2UiZ0dncevOem1hSrj9S5
         zyQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919958; x=1797524758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7HY3Xyy42ADU9ACuHgExJQX2qZxHihPnkeqAIQZiRGg=;
        b=fjGHOB+qkA0YpWTo9wlAVTPT122WjIb5hVLM4J3cNfFqSe2wHKiq1iH3CTda43jMdR
         +DqViOtyI/nPIwBWPSv829D0f/h92XVgLtH1af/SMpBeg3tjcwEjYhdRFtFHV6MEA2kg
         vTLpMWBL9Ri1NYMbSP+In8mCFjri+FgJagujnc3w7pY2Srbtrth1nMsdoiCxNoCxDfo6
         gKOY4MWsTb1LsABD91xLFRsTLccqChNYsm8uF9nF5JoW5KiZ7lkRKXcUcNJYSoItXYn6
         ocBWbxO3LPx3mgOyG4HL+NaF6SGZfoImc+w7T8UEajHsrkGaOERqelWfJhhlKHLVw5N2
         4/CA==
X-Gm-Message-State: AB4q+uH9S6tNe1VwtwmCzw/X+nq94hZn4N5MngBqEab8DLnFb56aJG5f
	UuHG4s0B3lGRbBm3Yl3vhzqyXaSBvjQ2FHwJZP/SQrhy4uoZFDtMEYzT0hATpn/Ocag=
X-Gm-Gg: AZFdTZfPAFJ70Ax+B45D+pHmAjCN6GViuhmCrQu/Bo8MIhUZFye5CyxmzT91o861ydc
	YWwhwrZucY/ttirQtCvvXoCO0ipAp+VxxlRFxOQK7cQW5Pirdp5PLi/cm3Se4iU1dbaLTwc6OxV
	7ndEBHSQQ/uVeFQ3Q/l07+mL/pSfy7pr4EKcijkIe0tAlkmeX1uT/+gvQuBblWPb8h0gVcE0UyC
	y8jEezUCrVZhn89pQHrFypbCRjFHzEG3Iw1r7aQFIvPx6roNq0GeooB/GasmLgnCXUTYklYsFVQ
	7IJBxHHogO/awwtP6LyPO8V+LFaed/OBu/TN8XotTarynqAw4WU4iXZ/5yfczf+8uhYOLpjg3uK
	/76TuKn4N9xbRqiG6fir62PY9WXwHsAQ5OHdFatwd6coIrNHRnXp63kBA7So2Mq+FgqDucVysNU
	OXptm+f8ZV8Ift92+yN76tH53O5Kbsrwc7g4HVnGrh84bMh94lPzKw9t7+59o06xn4L6eDc2z+y
	GckDV+p165rnO/6N8zkYkEToA3QWa7MdSs2eqNlv+ELNBzFZg62nfGUv3gFL2s2yql4rJiJ8SUt
	RR5+p4XDftXMOekcEiLhTchAU7J9GAzb
X-Received: by 2002:a05:6000:4817:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e2b9590d8amr2344412f8f.29.1796919958055;
        Thu, 10 Dec 2026 08:25:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:25:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:22 +0000
Subject: [PATCH v2 02/35] perf libdw: Don't look up the module by ELF
 address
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
Message-Id: <20261210-james-coresight-jit-v2-2-981dc795deb0@linaro.org>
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

libdw__addr2line() finds the module with dwfl_addrmodule() using the ELF
address. However, libdw reports modules loaded from disk at a fixed bias
of 0x10000, so any ELF address below that isn't considered to be in the
module. This means that source lines for very small binaries and JIT
files can't be found by libdw.

This used to be hidden by falling back to the next addr2line style, but
now missing information stops the fallback since commit (62d7cdc8d587
"perf libdw: Optimize fallback logic for missing DWARF"). So perf script
fails to show source line for these addresses.

Perf creates a separate Dwfl session for each DSO and only loads that
DSO's file into it, so take the session's only module instead of looking
it up by address to fix the issue.

Fixes: 88c51002d06f ("perf addr2line: Add a libdw implementation")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/libdw.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/libdw.c b/tools/perf/util/libdw.c
index 90767361f485..4f472ff9f1bf 100644
--- a/tools/perf/util/libdw.c
+++ b/tools/perf/util/libdw.c
@@ -164,6 +164,14 @@ static int libdw_a2l_cb(Dwarf_Die *die, void *_args)
 	return DWARF_CB_ABORT;
 }
 
+static int libdw__get_module(Dwfl_Module *mod, void **userdata __maybe_unused,
+			     const char *name __maybe_unused,
+			     Dwarf_Addr base __maybe_unused, void *arg)
+{
+	*(Dwfl_Module **)arg = mod;
+	return DWARF_CB_ABORT;
+}
+
 int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		     struct dso *dso, bool unwind_inlines,
 		     struct inline_node *node, struct symbol *sym)
@@ -188,7 +196,13 @@ int libdw__addr2line(u64 addr, char **file, unsigned int *line_nr,
 		goto out;
 	}
 
-	mod = dwfl_addrmodule(dwfl, addr);
+	/*
+	 * The session only contains this DSO, but libdw places offline modules
+	 * away from address 0. Take the module directly rather than looking it
+	 * up by an ELF address, which isn't a module address.
+	 */
+	mod = NULL;
+	dwfl_getmodules(dwfl, libdw__get_module, &mod, 0);
 	if (!mod) {
 		ret = 0;
 		goto out;

-- 
2.43.0

