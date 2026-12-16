Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385656;
	b=OWZtJgAKZQM3i0AecvxeHE952E+G0dEM7EvAcG9nsLVvzhzMAHBtLkAdkBCDeL1MmsSe
	 4nQiOliZbadG3oswfMsdsrrNJxEdVSZCWOLwt9cCD2SpvCXKq/X1hqPrQqquTLlLlOcJm
	 I8qt2hm2zCjFTF/fbmk/0kd8fiKT7Vi9dBeKitQSia46gcZFDBndWdCNLe+o2yHdbkPwV
	 euf9KJbd375I+8mqDU23/kNGNB4QHsPG4+Gqhr3ua/9Xtlerv6FRFUca5Yfs7oZZt1L7R
	 K6t5q/D+tuZdWdOiGsxzmfl0mP37JXl/JPrmCzvC67uM6ai4mZwws68uEOPi+fO6nwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/0Soi3sdp/QdropHWo9v3QTxwUPvG9/orcKU6UC1QGM=;
	b=3WgnqsmLcd2oy1AtiWmJZddCsfBYi4EdfcuqCCoucdF/okY2GIcY/O/Rl8wGaz5AfB30
	 jFOPIMu4EFDu/nXF1q6K+YETcQWBmhXILE3zGBtXQsazUiRXnO3em4RDlxqJxmhQUoN2R
	 d3pXdImCw1MmzrAMXzVKjsqYwveyB34jwUwLdKcv1srkiqI+FGhxFiWsw4sSdd6znRW2T
	 wrbKRhypgSeu7z5rsGBa9RALk6NeElQQLwi6rXAlEhA3268MQFcsR1L0o2++GJRAGoDPN
	 s5DKVqY27m7H8IgMWKTmnB60DcNaYhyoB1U1v4MpMPP9PBH7ZayqTLuBlc3eXX5qAaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3+16EjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70921606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3+16EjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EE11F01565;
	Wed, 16 Dec 2026 01:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385655;
	bh=/0Soi3sdp/QdropHWo9v3QTxwUPvG9/orcKU6UC1QGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3+16EjIiNM0EZrR/ohavHpQAVSLaVeMMuVGagTFwXyAtYroINpp+Xoh31ZYpLuj3
	 WHiqZnj9ura8oroQHvxWu2DTesMLUOKd1CZ0zPBdYc5A+ZhgJTNzx5ALL6lTXED93L
	 +NLFEdRtN2hyX+oDXekhkasOQ9N6kTKZe/ROF/fYnl96mrAoTrc9XOJAgF9LSkYd9+
	 Qwy+RNSZgfePcmv1WfZdLceqA1A2TjsLgUxYbfPZ78fxuMc4lQGIejbdWMoKKe11q9
	 GV/owUjlvaP+dWZNobG9jgYOHgMXPCjJrRVRXjvM4Dt1dusHoBk2Uk2b03udbOHWT4
	 0mltBvXVBuzlw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 6/6] perf test: Skip the data symbol test when recording is not permitted
Date: Tue, 15 Dec 2026 22:46:55 -0300
Message-ID: <20261216014655.26066-7-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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

The AMD branch records with '-C 0', which needs CPU event access denied
to unprivileged users with kernel.perf_event_paranoid >= 1, and neither
branch checked the record's exit status: check_result() then ran 'perf
mem report' on an empty file and the test reported FAILED for an
environment that simply cannot record.

Probe with a trivial record using the same flags first, and exit 2
(skip) only if it fails with a permission refusal, matched under
LC_ALL=C so a localized strerror cannot hide it; other probe failures
fall through so the real record below reports them.

The probe runs with -v, so the record fallback message
(kernel.perf_event_paranoid=<n>, trying to fall back...) is matched
too: on AMD IBS without swfilt the fallback retry fails with EINVAL,
and the final error alone has no permission text. A bare
perf_event_paranoid match is not used: the kptr_restrict warning
contains it even when recording is permitted.

Fixes: 60abedb8aa902b06 ("perf test: Introduce script for data symbol testing")
Cc: Leo Yan <leo.yan@linux.dev>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/test_data_symbol.sh | 31 +++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/tests/shell/test_data_symbol.sh
index 8d47f14a8802728f..0f868a17ac8ee9a4 100755
--- a/tools/perf/tests/shell/test_data_symbol.sh
+++ b/tools/perf/tests/shell/test_data_symbol.sh
@@ -46,11 +46,28 @@ check_result() {
 cleanup_files()
 {
 	echo "Cleaning up files..."
-	rm -f ${PERF_DATA}
+	rm -f ${PERF_DATA} ${ERR_FILE}
 }
 
 trap cleanup_files exit term int
 
+# Probe with a trivial workload using the real record's flags: only a
+# permission refusal skips (LC_ALL=C, -v so the paranoid fallback
+# message shows on AMD IBS without swfilt, whose retry fails EINVAL
+# with no permission text in the final error).
+probe_record_skip()
+{
+	if ! probe_out=$(LC_ALL=C perf mem record -v "$@" -o /dev/null -- true \
+		2>&1 >/dev/null); then
+		case "$probe_out" in
+		*ermission*|*"Access to performance monitoring"*|*"kernel.perf_event_paranoid="*)
+			echo "Skip: cannot record memory events on this system"
+			exit 2
+			;;
+		esac
+	fi
+}
+
 echo "Recording workload..."
 
 is_amd=$(grep -E -c 'vendor_id.*AuthenticAMD' /proc/cpuinfo)
@@ -80,12 +97,20 @@ if (($is_amd >= 1)); then
 		fi
 	fi
 
+	# '-C 0' needs CPU event access, denied to unprivileged users
+	# with kernel.perf_event_paranoid >= 1.
+	probe_record_skip -C 0
+
 	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
 	# support user/kernel filtering and per-process monitoring on older
 	# kernels, spin program on specific CPU and test in per-CPU mode.
-	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM 2>"${ERR_FILE}"
+	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 else
-	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${ERR_FILE}"
+	probe_record_skip --all-user
+
+	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 fi
 
 check_result
-- 
2.56.1


