Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272969;
	b=nQTXeCEng769K0lv8JeNrV2mmw/Pa+JgPTllYwZHftqkJyaigqQGDCqVcCgN2ULGs2Rh
	 1S6+AlrrI6LH6ki/SfYZPujeyNdQZ5kRNTsdNToM0FUHBI05GAue8sY/l4xjsKYEGGCRR
	 gKFXmPalHvd+KJnRhEJeZy1at8rO3tVRjiBtt5PXEXuw1ciLhjOy5dXiM076thOTeClpI
	 RIn3XeEJ6LpE+Alf9APzq5wjMyFSToLgYYNXx40XA/WyoODWvPu/8mq4Ul3pZHU+7/xY+
	 OwGC4mOzvezPy1dFjJs4GZyCyNLoymh20/S8cZRPPshS7q0PJtRE1ts0NRmCfLH7gDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3bBbJ5KuDKtZoCnUoM3PnMfXTXVrevVDr95H5vssiiA=;
	b=evJHb8tXbXvdOipZFpQMQD2jlMgmRCjL8ESDNyKd0BstNJNod0Ba4+OSUDxYU0RqGhG9
	 dlgrXezseC6j5M7zueQs3kghwdfN/sZKUN8DX1sYN2tzqafFdy8iuC29WixP9geV5toZy
	 GWkdyQT4ACUnpsJw693NHiGyHeJXU1P9P53cnxNmOpyPWmYWHw9nLW59IbYYgPghsVcVB
	 kQ3ToiqnbH5xD1VjiIBRqjIKqBY7lD2lqsn4ok3g8ncQHCHptFgZM/hYYXWHnV4AC4pEw
	 vvKV9nCYo83fSoncEjpq1Up/CfeK3khH33U4IpuVPJQCKNBkekkUX+J2JVemlnrIM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLMY+HFB;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4FC606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4FC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLMY+HFB
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso5241366eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272968; x=1797877768; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bBbJ5KuDKtZoCnUoM3PnMfXTXVrevVDr95H5vssiiA=;
        b=XLMY+HFBi67b8mUpUUCVE54WvBr/GTwXPBOzgacTpejtEXoj8VsIbu+zIM+wLDeTHF
         bkB1NP7yqkqUQypYaYU+BIoXhPfB4UwbEZ7cZYesqppsSQM8yQhnJMKSQfPE4ZKC6nxo
         0WMPPXyLjJylp/G0M6dPIcrwpgNyLc0RgUViFsEAxqHS+QzZMmU31D9HMb80bHnbxuIU
         p/P3p2NASNHL7hCBygsJKeyauZ1gziYTRe0ns8SjkCL+WoQiACNF8kbrVdZYzV1QpCH8
         ykgOK2ngJzz6nHK9NArHYvzTA/LhxHa2cJk+ux+naKDxZpMFryK23HlyeiXpr6ah3EXl
         igHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272968; x=1797877768;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bBbJ5KuDKtZoCnUoM3PnMfXTXVrevVDr95H5vssiiA=;
        b=ibbMuBgb1ATYyK+LJnTGupPbKkuieIax5MqMA0WScw/UGQy6+TAv58B7+L5pQYjhhv
         7adr1V9tsQhIRz2jxWK74ARViTsM/5i1OJhdzonrC/cVZASsCZBA8Ns9xWNcCRUOlv+w
         s4Ta6PQLUdpofyrQLH/JH0hjHLRAT+K2GkRoEqU0AuYNAFYO2vjFkQnTg/X4l6Lvxbvm
         OeVSyac0cVS9ffMeZKSBabGBEbFjzhoO1q4krbTdHGxHtoqziSAgm5lnlfcVVGAejIbn
         sbf4C5lM+DomCMhhypOH0QIwMUUjeMbnPorRcgVC2YxlgNrXKcpM7rBU1TdEJjNPhIkg
         pczg==
X-Gm-Message-State: AB4q+uFmaHWTPmPIb0vDnqZsjKURk8VuCqVbdYVx1uIobwAQEdKWaUZ5
	VqTKA4gWt6eDJnVVHHVVf2p4wVR1N5GhVRkRnfF2AUpPmgJcDQLer2W1wLnUk3DPo9pAoYKOoxj
	4PSpaaABiGg==
X-Received: from dycng20.prod.google.com ([2002:a05:7300:ce14:b0:389:abb2:79e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:688a:b0:372:32a1:b384
 with SMTP id 5a478bee46e88-389f642580bmr10157652eec.33.1797272967942; Mon, 14
 Dec 2026 10:29:27 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:05 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-2-irogers@google.com>
Subject: [PATCH v13 01/15] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dso__next_symbol_by_name() still fetched dso__symbols(dso) directly
instead of dso__named_symbols(dso). Today its only caller
(map__for_each_symbol_by_name()) calls map__find_symbol_by_name_idx()
first, which resolves lazy names via dso__find_symbol_by_name().

Switch dso__next_symbol_by_name() to dso__named_symbols(dso) for
consistency with dso__find_symbol_by_name() and dso__sort_by_name(),
so it does not rely on callers having materialized lazy symbol names
beforehand.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/symbol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 6979d611c246..c5f4b6ef0af0 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1176,7 +1176,7 @@ struct symbol *dso__next_symbol_by_name(struct dso *dso, size_t *idx)
 	if (!dso)
 		return NULL;
 
-	symbols = dso__symbols(dso);
+	symbols = dso__named_symbols(dso);
 	if (!symbols__sort_by_name_read_lock(symbols) &&
 	    *idx + 1 < symbols->cnt) {
 		++*idx;
-- 
2.56.1.987.g2ec0ab4260-goog

