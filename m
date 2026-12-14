Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260566;
	b=TvExaPPUim/UiVXHhuenHv1zC+rwZ9BFBf3R/B6nXXle9c7zKTt2iJe+cBGJnxENwcPH
	 bFBnjeb3/UC2w87f9OLXeKb45CVMLIncgOG96se0ICn71vIMKuXoXGyNMBiPClLbn8KVb
	 BRfsVwniFmeZEnNF67QjomcNw6spspVU/1gFrOLIS4mqz+Kkn3x8/dGchs0cvrnYXoXGa
	 fXUUCM6s8Hd+9RUiPBjjGVt7w6b/dV5sTOG2YnO6GB/qRufWLzMnri+NHs9UovLgyX1GV
	 f6HzzpmVvuOcWpgToRXs71K8ihQTowv+o/71QW0DAmxv7DCBvC37cR+cgcuOws5nXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
	b=wBR+A6d3pOJUFeAo0EU159GFsQWQ13zUy8XYZvW09dFpGe4vxHRWoZ1mwSndEZ1QGbYB
	 q0tmuFJy6Za97DNbzbZHVsjAADxrAY65rMjO8QOFSFpNmOJgFS4Nw9jIN+/f/K7AGCpk3
	 qgUZxWoGwC3HEdd40zVugYSIgGgB4wIYfDBIGZpjc+gOdop7jv9/SNmNr9lVACsmD6vgy
	 ShcVfff8xbtqCyElaVEeIVVHyJ7evdKFUWO590pHsvwnBUqkI7jD0PilH+WstjMG+mrjJ
	 GGctN/cxvRmEVULeH2zBIsuF7L0UkYqm8d5cSlsNlJ+e7AXRktodAp1eCUEjPXjLH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUU+PthM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA4960A381A
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA4960A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUU+PthM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so21062695e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260564; x=1797865364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
        b=xUU+PthMl1dQ0kn5xk62N1wiFkcCq++h9yaTA0Sm6+6zHAT/zZwDD/WtMgeShe2aHy
         78GW1sDjBhJFIxZdgjXEitGyj3vC3mR/U7Z3KqR6g9b/JJ4uavznYny0gwYnCxJjQa2m
         t2vVeCa8gCL632q49RdUCSHKDPUytiELkvx0MeKqy1R7pE1GjIhYxmjZ02yG9BGkCBPL
         KlxSeOzAVGusxbV+KPGQI+rgD5ltEVkrF8/6NplTjOvoRGbNZWiE/DPwEsAHbfftrxQC
         ziw4TFBUwZa2FYtUfEnzGuu924k25t3Qj/BMBgJcSFwuQ9nlUmTbp4kF1CVwy/vcp4XB
         Bn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260564; x=1797865364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
        b=BKgEesZPk9nwAFL7IzQGh76XLtM2qvItFoupE2YN4yLr9yKclI4i+oSHgqPc3SjCLC
         EBYh0BsMw5+UDFih4OgIk1sLD4PIA3aLM3HKHB1zeBV48UtfaSnoelHlC1T015wqH6go
         ZT5hEbEQwPC+Os9tNaiyh1lWmZowTtYCH1S67b3VhAjNmSfCLsDog1WTR3ByXdOJUBSe
         Z2ilYKEO5m3R6mhnB209b9QvK1z0CBzG+iVWjN6SZVXLJMtWYji9l2FdXRQuyKH01Guu
         t2l2NnjLj42bmFY19bU9ZOOglkxqkZ7y6pkt0CEpg190U5QPyIkjvbl/S0R4NUwXv2BZ
         NAjw==
X-Gm-Message-State: APuU4Z8GAdOFW4tYnSLkMfUGJ/D48/58gvr4PQXljIg9HMO5N7MhTtRr
	O4O8fwTjPOo3/ul5kLGR6HgJrN/bfUMYQBII1I4tEZ4UzzFTQC/lMogEzlxqnxlIUzi91/YdI4j
	9lfdl
X-Gm-Gg: AZFdTZdamBwTurfVUeezNQuS41rjanUGa0B4kMi4FIaJP7HTHo1DhzXSRziQsc9KFjc
	5JFwgigievsE0yslNs3lQ/lLFl8Q+xWGNQmBYOScDPOMfvTtX9ehAwtA85AIc5HLCfizajLlaez
	GO0nbXcNaAu+2n35JL/gWZotLHcoWLkBQ6V1eXJYT4z5DuIAqDZjIAYkDKAiLpSdW0inicfHGPs
	+DvFayQTDrmZ31M7FVaYPKT+LSALWXxOh/aRmeZz7WUmW/O5T0ZiDsyNqPNls7j7zkomM65FnQf
	sKlDxWfHRGkkL9A7fdGdYXMQzbRSGmBlSmL0jXphUD3JqbeTwY4ObZIvgJkZmzZnC5mY3TcJmJh
	iLScR4Az2kfIQWExAUjwsQw+oeKHdKZ5+XQAbLYYHJ50rqPU57ofqJWez4fXdhktHsc1OGphqsh
	O6azJogc5nrRUBT+DKFrZplePVMBSQWHjfwMvNngw1yl1ZncqLURjmQNgdXztO4U5MOuieA6yev
	l0jhGQ1iExHjNnclOwAp8EUTJlXDc7BWb+n9DMEKQMvyROPhRnj4cfv9M+rH+R9o5ax2F5QkSCo
	di4xw+gfNAPcF+PPZMxOaIBi/3TxXOh1
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr83182685e9.5.1797260564523;
        Mon, 14 Dec 2026 07:02:44 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:44 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:39 +0000
Subject: [PATCH v3 34/36] perf test cs-etm: Test decoding of kernel modules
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
Message-Id: <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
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

If kernel symbols are available, test that recording the kernel results
in etm4_enable* and etm4_disable* symbols. Use these symbols because
they will always be present when using trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/kernel_module.sh | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
new file mode 100755
index 000000000000..e1de96a06e7a
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/kernel_module.sh
@@ -0,0 +1,59 @@
+#!/bin/bash -e
+# CoreSight kernel module decode (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if [ "$(id -u)" != 0 ]; then
+	# Requires root for kernel trace and symbols
+	echo "[Skip] No root permission"
+	exit 2
+fi
+
+if [ ! -r /proc/kcore ]; then
+	echo "[Skip] /proc/kcore is not available"
+	exit 2
+fi
+
+if ! perf probe --dry-run --module coresight_etm4x \
+	--add etm4_enable > /dev/null 2>&1 &&
+   ! perf probe --dry-run --add etm4_enable > /dev/null 2>&1; then
+	echo "[Skip] Kernel debug symbols for Coresight aren't available"
+	exit 2
+fi
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_kernel_module.XXXXX)
+
+cleanup() {
+	rm -rf "${tmpdir}"
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+if ! perf record --kcore -o "$tmpdir/data" -e cs_etm//k -- true > /dev/null 2>&1; then
+	echo "[Fail] Failed to record kernel ETM trace"
+	cleanup
+	exit 1
+fi
+
+perf script -i "$tmpdir/data" --itrace=b -F ip,sym \
+	> "$tmpdir/script" 2>/dev/null
+
+# enable_* and disable_* functions always run so check they were decoded
+for symbol in etm4_enable etm4_disable; do
+	if ! grep -q "$symbol" "$tmpdir/script"; then
+		echo "No branches decoded in $symbol"
+		cleanup
+		exit 1
+	fi
+done
+
+cleanup
+exit 0

-- 
2.43.0

