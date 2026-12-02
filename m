Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213715;
	b=eiGKfgUP/OT46aeDB8cT0n11ckKkWeslK78sOaiNWZjg+ci3uwRl64NE7o4PN7rlbvWc
	 HGm+YTQddAZ1uiY49ecbi2mGVGD4BuDifWNplXvXH0Sxunx/6cf6AquqClddmyWChitmQ
	 vugvalecaRzLfcVZU80ZqG66rTiQKxd0AIk2Lj1Q4A7LrcOuEFGUcoosLKBJDGVsUtZ4k
	 le8PtwKd9i+AFZhyY+gnNmtIIdbGywCH/G5cdm25qXv/FE5XBty1AYr8VISroCTJPagIv
	 lNB1HL4lRztw/DcYu2T5MFNJw/X7jne+LB0tXJo//NtNLUOjua3zdodyQcJS+6W1UEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vSb+VAIO4BUsTQj9wtwcz/cy3bGJLqXM6HotBfzHWCc=;
	b=zVsJ+WpUtO1VYH5arCHgUdjkNacYDQdF0WyPfNTsPJCCz98zX4kYzo9G1HAiorBvy3as
	 FPV3f/+/HtR9vctjc3ygIrv+XnHJ/ZnrSPPPwChXy3HyQKfpXvK2qzRA7fUfbSi5NXJIN
	 /Gx0eKMs/XeYZ4EMYch8pYA8SjIgMuefXRj4r1IMaO1/Do7xhMltX9ESH0draLMdSim2K
	 /pMLIP41p9LSL/42QkWhLHevKcxb0afa+O9VeTOZz9yxdWkhBop28oFvqYK5gjcPZoT1v
	 4aPbO13VYREOOFfpzSfT1VYE57MmLhw2q1BM7h20OwyL7JXWIiqqaxr/cc7ELQOPz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOYY2teO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0806B606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOYY2teO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5F31F000C1;
	Wed,  2 Dec 2026 12:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213714;
	bh=vSb+VAIO4BUsTQj9wtwcz/cy3bGJLqXM6HotBfzHWCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GOYY2teOg1mSClslgrTcE/pjQh5w753RJ4t5NEk0OG9TSuXlRKN4BoPd5haGmF6Cc
	 FB+2agKVlkQfGbX+RnVjO4xbrzqj+ew7F+bdZrKaLgbpq/LhjwKiG/QRto1rRPxEQF
	 MYa4ysOs4WpxC1Lzxm7ix4PGdrLBYZvzB9/zylCyoiIHA9YP16deEHQWV2ga0d3XD+
	 VMGcyuTTHX9SJyd6JxisTMpy1+EZYX9jVlD5QXcpOJCWJ5er7VH4AKZSyh3h7tSIt/
	 CZ00snDdO2z/ukpBzYxv/cWVOmGdJxGsj0hYAFsilyxB2YfDsLfFN8vL2gCBaGgHYy
	 JSLYNBIytrlgw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v3 07/18] perf tests sort: Exercise the report and diff sort keys
Date: Wed,  2 Dec 2026 09:14:23 -0300
Message-ID: <20261202121434.2224-8-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202121434.2224-1-acme@kernel.org>
References: <20261202121434.2224-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Record a workload and report it sorted by the common keys, then diff
the file against itself with the same keys, checking that the workload
symbol still shows up.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/sort.sh | 77 ++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100755 tools/perf/tests/shell/sort.sh

diff --git a/tools/perf/tests/shell/sort.sh b/tools/perf/tests/shell/sort.sh
new file mode 100755
index 0000000000000000..12dbdbc1edfd0045
--- /dev/null
+++ b/tools/perf/tests/shell/sort.sh
@@ -0,0 +1,77 @@
+#!/bin/bash
+# perf report and diff sort key tests
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+
+shelldir=$(dirname "$0")
+# shellcheck source=lib/perf_has_symbol.sh
+. "${shelldir}"/lib/perf_has_symbol.sh
+
+testprog="perf test -w thloop"
+testsym="test_loop"
+sort_keys="pid,comm,dso,symbol,cpu,srcline,period,time,socket,weight,transaction,srcfile,cgroup"
+# The "type" sort key turns on data type profiling, which perf rejects
+# outright when built without DWARF support.
+if perf check feature -q dwarf; then
+	sort_keys="${sort_keys},type"
+fi
+
+skip_test_missing_symbol "${testsym}"
+
+perfdata=$(mktemp /tmp/__perf_test_sort.perf.data.XXXXX)
+out=$(mktemp /tmp/__perf_test_sort.out.XXXXX)
+err=0
+
+cleanup() {
+	rm -f "${perfdata}" "${perfdata}".old
+	rm -f "${out}"
+
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	echo "Unexpected signal in ${FUNCNAME[1]}"
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+test_report_sort() {
+	echo "perf report sort keys test"
+	perf record -o "${perfdata}" --sample-cpu ${testprog}
+	if ! perf report -i "${perfdata}" --stdio -q -s "${sort_keys}" > "${out}" 2>&1; then
+		echo "perf report sort keys test [Failed: perf report failed]"
+		cat "${out}"
+		err=1
+		return
+	fi
+	if ! grep -q "${testsym}" "${out}"; then
+		echo "perf report sort keys test [Failed missing ${testsym}]"
+		err=1
+		return
+	fi
+	echo "perf report sort keys test [Success]"
+}
+
+test_diff_sort() {
+	echo "perf diff sort keys test"
+	if ! perf diff -s "${sort_keys}" "${perfdata}" "${perfdata}" > "${out}" 2>&1; then
+		echo "perf diff sort keys test [Failed: perf diff failed]"
+		cat "${out}"
+		err=1
+		return
+	fi
+	if ! grep -q "${testsym}" "${out}"; then
+		echo "perf diff sort keys test [Failed missing ${testsym}]"
+		err=1
+		return
+	fi
+	echo "perf diff sort keys test [Success]"
+}
+
+test_report_sort
+test_diff_sort
+
+cleanup
+exit $err
-- 
2.56.0

