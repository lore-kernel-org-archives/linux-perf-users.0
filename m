Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680297;
	b=FHXtwd4G2/raH16pohHbhQLYK3u+qYuLS62S3GRNueYdAu40JFfn+SI1GiMsJCvf+Fhz
	 f1Xkb6plx69xtNLdz2fck+gmvte43i6oT3NaXMqvO9sCfx8BTTD9IiLwNJUjZ3BwGjm8g
	 9zjf0ApwrGTNjMhW+GckYFN3FfColYny2ebDLjFHrVBIkFr163UXaDSjiLr3h4rPaEMPA
	 oRVStWEZUVpECrwX4vSnedMW7WlknLvTz+JgQr1cFn/hgellv4oiOXdFj+a/OT4vZAmbb
	 448lf/J3rVkZWAMof2GtuLwWR1/f4eX07BYCCPSpPFcvCsdBznvt59/tclCe/9XAF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+YqvvfKBSWSoI++gO6eyPw5/K97dsI4H3442tB4aWZY=;
	b=b3z4cTcBGU4b1w/h2befT45BWvQNYM/Nu922ksjembdeDs2Z4T+6Lv977qYuebwbCD6r
	 YGhdTKYvToH4pXaHlkwc97W7F1n79kyLhhgA3w/o+54l6QkcLZi7ZyaS15Jf1iBDEKYQK
	 SAnsK7Wy8j6cSBznuDxh/ojbRi/Sv80LWpw2X2eYKPu1kE7hMKuyjtiSC/lODjU0EFZID
	 QZ+boqgBRNkrOzq1t3WRum/2J2/I4iYeOFzx41My9T9Oy+Sj1A4HROEJncYJ4oQTShZQp
	 qva+vciD17Ec2Z26yJNuBxm6TZV9rZKamJx9sZ921dP2/NzpRuZx+sFGwPfteUb46OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TNlq5daO;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AE5606A31C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AE5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TNlq5daO
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4cf8e45c10fso4205985fac.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680296; x=1797285096; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YqvvfKBSWSoI++gO6eyPw5/K97dsI4H3442tB4aWZY=;
        b=TNlq5daO84snxa7Mwj+db1C3pBDPRylQ5Ll2RJwHWBxMd4px08ujADvLce8w427rqJ
         FjD3zXaJ/62J1Z/7RYUFNE+7L684zAn5o2YsPPscY8fOteXthoZoYJ6bLGo9dPhEQFF5
         Ptp+tL9JrL/KzwtAU4I35ayJjEbo71h+FJTw1osLdpIAKz/JGTb029kn0iLx/W3gZPuq
         4QOg8H5k7a0k3dRkzz73Xjkb5/NrKvQ1Ov60F0PSCPSPSjBPgQmOtFIUf+RVLKtjM84u
         NSl2Zr9wxo3BcUQQpX45/yQr0fXfezbtH1V37NjBMfdZiOG5I9Gy2vZ+Pr5Z5Hzxq3P1
         mhEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680296; x=1797285096;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YqvvfKBSWSoI++gO6eyPw5/K97dsI4H3442tB4aWZY=;
        b=0YRmJPhSW3G9Jk9wdSjI9wdjAYO4EnIWXuWvA/drqA7tUlq9+ZZg9Gp4CMYrj6Nnd2
         uOtya65GMrN2zNmh2XFSsNr555aYp36VAfTBRkOdTZ94//oZazZGZ+LLO8yrchmwDf/M
         s3rtYqOVZZQPDip6NDZkBZGOXfF8vZYnS9AVGE1dOgs7eRK2G3NEiHZLC5TF7J/QdYQV
         wR2HcWIwiFYvy4WjNGgYKGY0rrIrX70Hy2XQqR8Qy1skzvrLDFOiChHTS8N89Um3mzEj
         F1izOIwVhMQ96k1GTvPNlLHoxeV4aZ9RkPMzX4tURqL+kqNkwZPiND6TTLk6AVfpdzFp
         oelw==
X-Forwarded-Encrypted: i=1; AL+hErFwYtM3nyLovcSC4o5BpNOZTrkR/W7G3XpMIyeCrM4uSVN6bkAkjeVFBMtFNW/rKD+QmRo/ICbhfTfTbUWpx1/i@vger.kernel.org
X-Gm-Message-State: APuU4Z8eMUJdOdsf5mmgdnZfJBwKi9mvvwPqzVREB8YopDeN3rwy6H4G
	KhIYX+x+voIRm9Z953wYgEtAAnbfktYbIIz70cAiIDiBx2SNXAC+faFY6St2cPUa/jyP5X79uKh
	tQrQ+yXoejA==
X-Received: from oacqn18-n2.prod.google.com ([2002:a05:6871:ecd2:20b0:4a2:551a:38b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:7d1c:b0:475:e235:8fc
 with SMTP id 586e51a60fabf-4e3d6614cb3mr9399369fac.26.1796680295642; Mon, 07
 Dec 2026 13:51:35 -0800 (PST)
Date: Mon,  7 Dec 2026 13:51:30 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215132.1626163-1-irogers@google.com>
Subject: [PATCH 0/2] perf test: Fix missing lib JSON install and undefined
 header metadata
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Two small follow-up fixes for pre-existing bugs in the perf shell test
infrastructure uncovered while reviewing the perftool-testsuite
structuring series:

  Prerequisite series (needed for patch 2's base_report/test_header.sh):
  https://lore.kernel.org/linux-perf-users/20261207025812.925633-1-irogers@google.com/

1. Install tests/shell/lib/*.json (perf_metric_validation_rules.json) with
   mode 644 in Makefile.perf's install-tests target so
   stat_metrics_values.sh works when running from an installed perf tree.
   This patch is independent and also applies directly to perf-tools-next.
2. Define and export MY_HOSTNAME, MY_KERNEL_VERSION, MY_CPUS_ONLINE, and
   MY_CPUS_AVAILABLE in common/settings.sh (matching tools/perf/util/header.c)
   and escape/anchor the header regexes in base_report/test_header.sh so
   the header checks actually validate the recorded metadata instead of
   matching field labels alone on empty variable expansions.

AI Coding Assistant Disclosure
------------------------------
Per Documentation/process/coding-assistants.rst and
Documentation/process/generated-content.rst:
- Tools used: Sashiko automated patch review (which surfaced both
  pre-existing bugs), Gemini-based AI coding assistant (Jetski),
  scripts/checkpatch.pl, and shellcheck.
- Summary of prompts and assistance: The assistant was prompted to
  investigate both Sashiko-reported pre-existing bugs against
  Makefile.perf, tools/perf/util/header.c, tools/perf/util/cpumap.c,
  common/settings.sh, and base_report/test_header.sh, draft the fixes and
  commit messages, and prepare this cover letter.
- Affected content: Both patches and this cover letter were drafted with
  AI assistance and reviewed and signed off by Ian Rogers.
- Testing: Verified with make -C tools/perf install-bin (including
  shellcheck-tests), confirming tests/shell/lib/perf_metric_validation_rules.json
  installs at mode 0644 with identical installed vs source-tree
  'perf test list' output, live positive/negative header regex validation
  against real 'perf report --stdio --header-only' output, shellcheck -x,
  and scripts/checkpatch.pl (0 errors, 0 warnings).

Ian Rogers (2):
  perf test: Install tests/shell/lib/*.json in install-tests
  perf test: Define host metadata variables in common/settings.sh

 tools/perf/Makefile.perf                      |  1 +
 .../tests/shell/base_report/test_header.sh    | 19 ++++++++++++-------
 tools/perf/tests/shell/common/settings.sh     | 17 +++++++++++++++++
 3 files changed, 30 insertions(+), 7 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

