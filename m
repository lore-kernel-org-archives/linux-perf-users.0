Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584906;
	b=J8N/ax7L0UTQO5yN+Pcn1zkazYuE2JNtWAxSaTKfWg0QChTEML823VtDeibEAJPVXL5O
	 Gp0kIusglS5hfq3H917FeNNOYaVP5L4E389z46/HfXbs12wEDN8/volhl5JgqSnZMQA3/
	 hYRmCTHLeh1dFn87p8YfqKAR1cksPwlTBtzQ2pFEAVdSIfWupgeEyTCmiJFlonvujWY0N
	 9ez5GjQKpbz1zoSqp36cXrJevSLBTJd0h0KOkum7PguFhzzdrnrCEwTSVrRKR4HPYtQDw
	 so6KMmXpx6C6yAYT442cZTP0xPFnXmr6z5jWe5V+dWuh3zhCEsroNTnxUoWY2pkAK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
	b=wOstbd8cR17OSsGXP8SeidX38Zu3rjWemIDsyaDr5HD60RJb+0YduXtPXAlUlwgEsyf+
	 WuzVn4Vk2hVC9xGSaTSdADTlC41C6aV5K9/hd8jmPEf8W9G6pCkisgEc564vjPZJsW/X3
	 dTNrXichQGpUQUO8GssFPMJFE65WSnva1sHsGUhITO0uzL66if8QsCMTkqrRphcdeXqom
	 XLqk7SXbxolcZ3KAzRtNkmpmgqiAznMux/gPSC+F2XWQDj39L430z1je54AzQyTlR0+ZZ
	 LGTW0Z9dI1e7UM10rOoMH03WL95MVZVhZKukCrmQ7FS+HAaqfRy7q+eCc1tX87gWYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnLy0ZOo;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226AA606A334
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226AA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnLy0ZOo
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3337252eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584905; x=1797189705; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=SnLy0ZOoR4rUrBOu5hPUMN1+yit66h8SdVnv51OBtfsD2nVCsdmy1tUFiRayxpfy+b
         6cs4oxnWYk1mfwQmShTaxxoNp4NmLlJWPkgHCBxLirDUB7MjNVwqgC8B3xulpnqyk40C
         3S4tVpmqXvfkvum30P9bGzoOoawcktDDKDIXDd6lyp04qj8GuFXq3aoMduoCXwBLEZp9
         OYbAQUfgGw8Ge2I2nbceWAdZq+P5y3rzp7zmATw0DrXSY80E51YzxqZwxqWcG8rD5eCg
         76u7bwvKeBLG+chbE0zMhLgqsn67KHi6B2vuoPv9T7L9CvuxMLkE7JLPVBMA/yj3R9th
         K3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584905; x=1797189705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=x9ijQKa3BF3QuwqSOox1EEJkhFYwjntZIRK4SM+Uz+oKBF8TGnCOreSezo5czpskxk
         Q8w/eXD6R1hzgr0uoH5L1AEJMSx8jrmAJL5VlYAU1LEiaq75q6nvM8WrVH9VpPvUZzRt
         J9dEMC+VFJljKIepmXwsDeJuUQGhJaWkl8iS7LvhZHNWOCfA+iZvhFxlR7C5O9jl1Rqj
         6cWq27po9FR1rwAnRJ9Ud5JQBoSAdfeVEOZ1Ig/wPKK7RrTm7W/IgxoUXbXbwbeddYpk
         0WjNck+WhHHETK3WRxgyW7R/rct7c4Ho/EQGoP9L7ubtJm0kijUHu9lkpCEL93X7aVlU
         pyCQ==
X-Forwarded-Encrypted: i=1; AL+hErEzHFWOpPSppDqA4xI0RSLEKopuvxRKGyhyNIe+Vmp0Gc77O+eHF1gykGy5bPUcP5mtbkbBT5q7qPxFy8RZc0GW@vger.kernel.org
X-Gm-Message-State: AB4q+uHXGShcyYWkEk77C+QFZMr5+NxN6p5pETS1e44R081PIg35kDdL
	oIPvgpv/iXCoZ5/QLoTbD9zvehYbzXB4amVTpA5IMKIxgI2k8Uh5FociaEM4W4YpCQmhd9fZQIf
	xrHLL+EP3Sw==
X-Received: from dyw22.prod.google.com ([2002:a05:7300:8816:b0:36a:16ac:9308])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d406:b0:386:b006:c8
 with SMTP id 5a478bee46e88-387521ca799mr8681034eec.35.1796584904868; Sun, 06
 Dec 2026 11:21:44 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:08 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-7-irogers@google.com>
Subject: [PATCH 06/13] perf test: Install shell/common/*.sh and
 base_report/*.txt non-executable
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In tools/perf/Makefile.perf, install-tests installs tests/shell/common/*.sh
and tests/shell/base_report/*.txt without -m 644 (unlike
tests/shell/lib/*.sh and tests/shell/attr/*), giving them install's default
0755 mode even though they are 0644 in git.

Because shell test discovery in tests-scripts.c treats any executable .sh
file with a non-SPDX comment line as a runnable test, running perf test
from an installed tree discovers the sourced helper libraries in
tests/shell/common/ (init.sh, patterns.sh, settings.sh) as test cases:

Before (installed perf test list):
  $ perf test list
  ...
   89: build id cache operations
   90: perf c2c tests
   91: init.sh
   92: Number
   93: settings.sh
   94: perf config tests
   95: daemon operations
  ...

After (installed perf test list):
  $ perf test list
  ...
   89: build id cache operations
   90: perf c2c tests
   91: perf config tests
   92: daemon operations
  ...

Install tests/shell/common/*.sh and tests/shell/base_report/*.txt with
-m 644 so installed permissions match the source tree while keeping the
directly invoked tests/shell/common/*.pl scripts executable.

Fixes: f512e08fd094 ("perf testsuite: Install kprobe tests and common files")
Fixes: 4bfe27140edf ("perf tests: Fix 'perf report' tests installation")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 4fc1932b5eeb..1b2592e7f880 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1001,13 +1001,13 @@ install-tests: all install-gtk
 		$(INSTALL) tests/shell/lib/*.sh -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.py -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
-		$(INSTALL) tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
+		$(INSTALL) -m 644 tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) tests/shell/common/*.pl '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_probe'; \
 		$(INSTALL) tests/shell/base_probe/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_probe'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
-		$(INSTALL) tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
+		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
 		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
 
-- 
2.56.1.915.g69d5ec7298-goog

