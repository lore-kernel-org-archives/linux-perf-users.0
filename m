Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618205;
	b=cl/QLXOSi8X6x1QQ+OiqOSuARMSoBI6cGjgjOa3i61OFqfexEyMJcvHKBzveqMyrNujC
	 nRPPXqsekwu7vcoY2X5UrFNHttTsCmJcj16QPad0SCZ6dQ2OVG992nHk23+bMfjmAvfxg
	 yNWY/5QNQ7o3HqOXf0UMeA1QSZaDurKWW51l61MYy18/5nGBacfUFu32Oo+dQi4Xgse9r
	 jrzXWZY6uf9hiwNckxyznrnTpaXat+qao4aPbwbm/LOlicJKyhj7cCRr1PPlqZMl9bbDD
	 Y10BIf0ZbndWbD2aDM9UhT3uVHvak44fZ67fTdEOkYJjlbqf6NrVV1eFWw9D50xA35w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=F8jW+QpTyQ0jM8rihTS8YbqCBWZjIohdGi4WJCxN8IY=;
	b=rDLSN3OW2VHQ5/RtZ/0s2MHJ/eJxTceaqUk8piozla5SDtp+6aLvTI1iPKUyCX+17D/A
	 XClSoM/bCehIfCwyD3ma0eTxSQEtDgC/R3a6Ic57i1446R6jgUXmVVuRhcHtg922ZZsY1
	 jVNbuq0IWZGsWtLf3Md7bjMiOqqRRLszpdt2ffQbXN8IvtFh66a3DWs4RpiWkcqqpzNez
	 j5JK5qzY8nOwWZCP0/BNEkomh8FrSk0/uch5g3U2/wOnqE2UcRUj+9Gz48AvCmRHel9Jl
	 ac71097vjzXOv7J6q3t9u0kmVPjEHoe6WX2/5ZWWB8dQ2grmiOLUQFVMCWRgN6u2g/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R6kJVoLF;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8E7606A6A4
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8E7606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R6kJVoLF
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ade585746so2498998eaf.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618204; x=1797223004; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F8jW+QpTyQ0jM8rihTS8YbqCBWZjIohdGi4WJCxN8IY=;
        b=R6kJVoLFyZRIXXnSF2jRyITCRTlNn4ajlWOaBhOIhj3sQb3BlM7/dQgUC4z6VwBDjV
         5wz1FfEt87KHSy9otqjMER/W06TzX0IZyuM+hvvxoUPI3UQLhxWTJLIcYziWK50YmIcj
         HnuKpXyruuYT8ytOQWnywdQjI/OU1Xdh0mR6sMMghEDz65vMSaIRWBKs1ZyumO8WZMsY
         Kw72AHGsCgFZyXN/R70QKXkKZdrYF3wMTsMZgCiCqrVd90rJJR80+H/jjxkm7m3qG2Zp
         xwLmTNlPjFWYIYtPIi+Zutn5fZeOBYeZJ9ggCEa09OPfxt0THm7WvVwzPg+2fXV118vc
         Sw3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618204; x=1797223004;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F8jW+QpTyQ0jM8rihTS8YbqCBWZjIohdGi4WJCxN8IY=;
        b=Jo0D/TWtGKTiGGSc8pKy8dH0MzhsP0uB7t5sse8Cq1oA1k5n8HrRNopdLLopQC3JOV
         aQxnsxnfVNd3hGYuGlRa+kduqEW0vshfCLSHruQlE9HBRokN3mAg5vsvqjzruV2TaMIX
         ua6vaBw7fjq/mZZYv8LcgoX0aCgzN7371cO18zlzsgNnkQc/xJs/g0flWzAQvnYGW3Rr
         fCzW07zLX2gAUMdmdIgF3o7meU7vthLVJdM9pIDacpOcOsw7a6FEK7nOHZWchXfWTZ/V
         Ik3D4cVFdB3Q59i/BEpiRncd+Q+TwJBm8/QWPfbZcIAJuAyqyadknP1Px24GKXnm98qB
         GVcA==
X-Gm-Message-State: APuU4Z8Tsyi/ghKEjSSYtouQvc1LtWdB2lvOIVMu6JFGe1DabLRpbzAV
	tuhTFjb5+f1yf4106uAt8gyVYKjD73UgmX3Eea8DoWITCo6/HDyIRBdMy7p+mGxxQOMCXAq7zFc
	F4EKeGAjCyA==
X-Received: from oatm8-n1.prod.google.com ([2002:a05:687c:4488:10b0:4ad:6635:a7a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:625:b0:71a:f167:1cc5
 with SMTP id 006d021491bc7-71bf205c91cmr8132371eaf.38.1796618203750; Sun, 06
 Dec 2026 20:36:43 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:34 -0800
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
Message-ID: <20261207043534.1163844-17-irogers@google.com>
Subject: [PATCH v4 16/16] perf test: Add perf sysinfo shell test
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a shell test exercising default 'perf sysinfo' summary output,
'--pmus' per-PMU output, '-j' JSON validation, PMU glob filtering, and
'-i perf.data' inspection.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/sysinfo.sh | 88 +++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100755 tools/perf/tests/shell/sysinfo.sh

diff --git a/tools/perf/tests/shell/sysinfo.sh b/tools/perf/tests/shell/sysinfo.sh
new file mode 100755
index 000000000000..c8619b2463f2
--- /dev/null
+++ b/tools/perf/tests/shell/sysinfo.sh
@@ -0,0 +1,88 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf sysinfo tests (exclusive)
+
+set -e
+
+shelldir=$(dirname "$0")
+. "${shelldir}"/lib/setup_python.sh
+
+sysinfo_output=""
+perf_data=""
+
+cleanup() {
+  rm -f "${sysinfo_output}" "${perf_data}" ${perf_data:+"${perf_data}.old"}
+  trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+  cleanup
+  exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+sysinfo_output=$(mktemp /tmp/__perf_test.sysinfo_output.XXXXX)
+perf_data=$(mktemp /tmp/__perf_test.sysinfo.perf.data.XXXXX)
+
+test_sysinfo_default() {
+  echo "Default perf sysinfo output test"
+  perf sysinfo -o "${sysinfo_output}"
+  grep -q "^Summary:" "${sysinfo_output}"
+  grep -q "System rating:" "${sysinfo_output}"
+  perf sysinfo --pmus -o "${sysinfo_output}"
+  grep -q "^software (" "${sysinfo_output}"
+  grep -q "^Summary:" "${sysinfo_output}"
+  echo "Default perf sysinfo output test [Success]"
+}
+
+test_sysinfo_json() {
+  echo "Json perf sysinfo output test"
+  perf sysinfo -j -o "${sysinfo_output}"
+  $PYTHON -m json.tool "${sysinfo_output}" /dev/null
+  echo "Json perf sysinfo output test [Success]"
+}
+
+test_sysinfo_filter() {
+  echo "Filtered perf sysinfo output test"
+  perf sysinfo -o "${sysinfo_output}" software
+  grep -q "^software (" "${sysinfo_output}"
+  if grep -q "Modes:.*sampling" "${sysinfo_output}"; then
+    grep -q "Sample types:.*ip" "${sysinfo_output}"
+    # Register names are only known on some architectures.
+    case "$(uname -m)" in
+    x86_64|aarch64)
+      if grep -q "Sample types:.*regs_user" "${sysinfo_output}"; then
+        grep -q "User registers:" "${sysinfo_output}"
+      fi
+      if grep -q "Sample types:.*regs_intr" "${sysinfo_output}"; then
+        grep -q "Intr registers:" "${sysinfo_output}"
+      fi
+      ;;
+    esac
+    grep -q "Features:.*leader_sampling" "${sysinfo_output}"
+    grep -q "Features:.*sw_grouping" "${sysinfo_output}"
+  fi
+  echo "Filtered perf sysinfo output test [Success]"
+}
+
+test_sysinfo_perf_data() {
+  echo "perf.data perf sysinfo test"
+  if ! perf record -e software/cpu-clock/u -o "${perf_data}" -- true 2>/dev/null; then
+    echo "perf.data perf sysinfo test [Skipped: perf record failed]"
+    return
+  fi
+  perf sysinfo -i "${perf_data}" -o "${sysinfo_output}"
+  grep -q "^Summary:" "${sysinfo_output}"
+  perf sysinfo --pmus -i "${perf_data}" -o "${sysinfo_output}"
+  grep -q "software" "${sysinfo_output}"
+  perf sysinfo -i "${perf_data}" -j -o "${sysinfo_output}"
+  $PYTHON -m json.tool "${sysinfo_output}" /dev/null
+  echo "perf.data perf sysinfo test [Success]"
+}
+
+test_sysinfo_default
+test_sysinfo_json
+test_sysinfo_filter
+test_sysinfo_perf_data
+cleanup
+exit 0
-- 
2.56.1.915.g69d5ec7298-goog

