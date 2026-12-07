Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680299;
	b=1oaatBcwCmHQbN3+eV+ISERyPIUap1yfbJ1SGrjsp8w9AaemJs8MrN95HVOA2MPBp/Y6
	 Twam7DjdeCikFWcCSlYWe7n5OBINf3j5bPR/AY3/lFyp2Cd5y0YqtN2rJD/t4ixSvePDN
	 akdx73LXaq1lDEVLLVNgsd1RXhoa910ewayzp234xeuOAh+e3+TaIaM0oD68rt4ovTjOU
	 SfSEftLX7CzKljqmmQa4HW3oyWXcheomFhqrhrAFid8IaS6AOJ2pLqv0zSCK+BJ2c8CQn
	 NdOPR5X8ED0rL7Jyn/kUmbEoeothzMFI+6DHo5IXrn17j7340QFzWy0cpK/lAuClzvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
	b=eTJgDSlB5au3g7sDNVvSLR98hsTUxQjQHcEpBPyO8Lw+IsVzcFrBV2YXAl4aa+sfp7vR
	 o6Bnaewumsk2mb9D5iHlCQ/g3sQ5ivSYpxv1JAOf9UboxD5ZET2EzwbbMGj+2Sq2NHn7O
	 IKFBXhL9ZajJD8ihZsfR1OZ0C7VYsAxdVWUiGED54w2nPC1le/pNXzL+n+uEzb5L+kCvS
	 LcB4R4ZjOccDP12MkSiB2KaeOU7i1i/vocK6lLlslw3BSokIeM7wAkPSVM5jHa8XQaKKm
	 yYZpBMHpMZRYjHYYlfI0JrAmzjsSagr6fJ37E77OdE8K5DcDXSb2fN7HLH/ZU9L0JOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6XUNBnP;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D179606A33C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D179606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6XUNBnP
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso242351eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 13:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680297; x=1797285097; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
        b=Q6XUNBnPFmobhzWY7CEr+1YgMWHxj9dO6GEGOHv/L7VjXnGlTw/P0TbsHA8d/RcKON
         EIiD5D6qeuNi8VfB4Nc5GxOhTvGME3N1gT2AWt21FUaQC3k81ZnjgZyKqclW7X/liVZb
         5V/NmTtxB7jqSdQwJciblpxNq8WLk614oYwl4vKseL008PXJOxaRdVDKDVwIAfuasVda
         s+0hIrYXYo0cWaCvhEvxU7ACHoCIZZ+pEqEhiq3XkmncEraFWTCNxjJnNod8qWLUQqGt
         b9Is1Arx74x7+TOkbK0HBYMkp5Skc3YdsRiflrO4Po/q+nb6OzEMS5l+aG1Fmg7x8+5Y
         JNyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680297; x=1797285097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyhf6TScoq3kowAOHo1c8YGgpCXa1WOg28wvpQSP6kE=;
        b=PVJCU84VtMazoIlw80R6FjByWtZI51aiZEe+cwQPWqJcvcYQ/UugJS9ISyM1/4cjus
         AMxl8+DxIxxXBY4YZgR0Mj+oW0TURp9tvFpDpfrXWK3GkSyR/3+TLbJ1PCPDh9XaeJo1
         Y4927SpQ/nh0xoLHWcE1yGmFxDHXWH1hv4nqV30ANioX+PemT2JILZ4hgybySYaINjB6
         ETiVPBEVbuigBUVwAhCjw5ml1tSKs/tkL76+DLjY//XvFr1P2lstMeG3rKsBHzphLGfr
         DFUoTT7gYdS2u9ibhOXvQXUuZlJe1g2pwdPaVPEOF/Gm8t2T/VgTSJiIDNVc8vQrxG9b
         vyBA==
X-Forwarded-Encrypted: i=1; AL+hErEEhat2sLs6L3C+jmq6y35YJWiXvauG/of/YZOvr9tzAwkvfRmsTwkCqIc5udyZ+g7wILum/EtjC7eDofs+j3u2@vger.kernel.org
X-Gm-Message-State: APuU4Z/dSWjj2WWPrOkwyRHc3Y7Wa1uRJBC+qJNzeAu99gMStl3GSt2C
	MnN0ushsFolubBJOuKVOotc+wDxSnRPBIn6Vi71b1oXPLMLcf0bWD/wUZyDaYzmRA7IBc0tp288
	KYwoEh3AxaQ==
X-Received: from dlgp4-n2.prod.google.com ([2002:a05:7022:b144:20b0:1a7:58c6:c957])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:296:10b0:1b4:facd:5311
 with SMTP id a92af1059eb24-1b5f37ff8e1mr672761c88.8.1796680297283; Mon, 07
 Dec 2026 13:51:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:51:31 -0800
In-Reply-To: <20261207215132.1626163-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215132.1626163-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215132.1626163-2-irogers@google.com>
Subject: [PATCH 1/2] perf test: Install tests/shell/lib/*.json in install-tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

The install-tests target in Makefile.perf installs tests/shell/lib/*.sh
and tests/shell/lib/*.py, but omits
tests/shell/lib/perf_metric_validation_rules.json.

When running stat_metrics_values.sh via 'perf test' from an installed
perf tree on an Intel system, perf_metric_validation.py tries to open
lib/perf_metric_validation_rules.json and fails with exit status 1.

Install tests/shell/lib/*.json with mode 644 alongside the other helper
files in tests/shell/lib/.

Fixes: 3ad7092f5145 ("perf test: Add metric value validation test")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 1b2592e7f880..c8acaefb0c16 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1000,6 +1000,7 @@ install-tests: all install-gtk
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.sh -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.py -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
+		$(INSTALL) -m 644 tests/shell/lib/*.json '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) -m 644 tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) tests/shell/common/*.pl '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
-- 
2.56.1.987.g2ec0ab4260-goog

