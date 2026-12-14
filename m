Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208424;
	b=ttRB1vjdxblYv6ilvrhsFa91GvBduZa0yBlFhL9JQxinCaO71VdY4xv3K91Cpp5DlRRf
	 m7CUDwzQg/HUyn3GBHmA+KCD0C48gVtfIFQPdKwpzYjsrqfO6EwSgQA0xURoskbxEtkOO
	 HAA298IBsEIivMw6Sz5KG0OkKA1mwb4kFwTO4CUw2dfpULAMGq8jg8cxs3HM3CcJyfXAy
	 UIdio2Fsw3dsYOfhztTUkCWgCNn7JYQMFlksW3SqIuhuLQ3EpAGrFh1BiVsJL3WtFBydG
	 wE6blhzfBNYS3Vjf7JYPXCrgxLovhIeTg+xUCJe+3LqTHi8il03NQlreBggQf2q5APw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nzysRBb/8IWn6MnTOBPb3rZ/fw0aJOlH8e1MjNTuFLA=;
	b=KroR4Z/AnXFGRUkmeMd+x/s1dcAfItUtXfa/GSiCeuBNu6vxdMv+GmBPY2BpJMyi47Jf
	 Tgz73AICGLl2JrpDI90IDNBVvzuwToAf5N18hLQEdKSDm9quEWq1wzTTjT6UbACVA+WJS
	 GKEHoJYK+5QUYkKvXcVofPN3W0fZ7mor0Iz2ZuCXqf4NIxDG8ibHyWblDBxyQnrTm+OO0
	 esEXwKfByaoZo7uqkFO8DIiiyLKBpU6K74tWPg+lmBG1d7d8lvBI6r8LUA1poxh/QHAth
	 PkTxnemmxFou+1ag7iUDsFk/NkI8HBmlOX1PpwcIO3lG661EmZKPHvjErlxECotziQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGioxSV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF204606A330;
	Mon, 14 Dec 2026 00:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGioxSV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683521F00936;
	Mon, 14 Dec 2026 00:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208424;
	bh=nzysRBb/8IWn6MnTOBPb3rZ/fw0aJOlH8e1MjNTuFLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PGioxSV1qsT2PXJPTceEsqrBCkXWOY2vnSAKSns9TXO1i+Pno9+xlLpqhs+fwZNma
	 gCskKsHY2tVHqffDP2fJY7Pqcr7f5dUSHd+G3+0UKsTvx19aqy0Hj2yBLAay2gY3EO
	 I3yirOgdNHVp1/kuWTRRkkaBb3j7kqxRzg85zDK/BOXJoQZvvFi77Ti5cwR2riadvo
	 xg0evkDqp6eZHr4NvVL09idqQ17lUlb6ruVmmxsYWLFcfPCZBx7sf2G3sLqJKhDmpf
	 tfsiaQNJONvVb5X6czLsOZezyG4OKDo2nKTsoOZib2/gShQ9Ngftj/39KV8n5qv1i1
	 oLqFOuPnTGqlQ==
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
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v2 5/5] perf test: Skip the data symbol test when recording is not permitted
Date: Sun, 13 Dec 2026 21:33:05 -0300
Message-ID: <20261214003305.17578-6-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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

The AMD branch records with '-C 0', which needs CPU event access
denied to unprivileged users with kernel.perf_event_paranoid >= 1,
and neither branch checked the record's exit status: check_result()
then ran 'perf mem report' on an empty file and the test reported
FAILED for an environment that simply cannot record.

Probe with a trivial record using the same flags first, like
data_type_profiling.sh, and exit 2 (skip) if it fails. If recording
the workload itself fails, print the record's stderr and fail:
perf record propagates the workload's exit status, so skipping on
any record failure would mask a crashing workload. Also remove
ERR_FILE in cleanup_files; it was created with mktemp on every run
and never removed.

Fixes: 60abedb8aa902b06 ("perf test: Introduce script for data symbol testing")
Cc: Leo Yan <leo.yan@linaro.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/test_data_symbol.sh | 26 +++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/tests/shell/test_data_symbol.sh
index 8d47f14a8802728f..f26a1ec864a1d76f 100755
--- a/tools/perf/tests/shell/test_data_symbol.sh
+++ b/tools/perf/tests/shell/test_data_symbol.sh
@@ -46,7 +46,7 @@ check_result() {
 cleanup_files()
 {
 	echo "Cleaning up files..."
-	rm -f ${PERF_DATA}
+	rm -f ${PERF_DATA} ${ERR_FILE}
 }
 
 trap cleanup_files exit term int
@@ -80,12 +80,32 @@ if (($is_amd >= 1)); then
 		fi
 	fi
 
+	# Probe with a trivial workload, with the same flags as the real
+	# record below: '-C 0' needs CPU event access, denied to
+	# unprivileged users with kernel.perf_event_paranoid >= 1. An
+	# environment that cannot record at all is a skip, not a failure
+	# of the symbol resolution; failing to record the workload
+	# itself, checked below, is a failure.
+	if ! perf mem record -o /dev/null -C 0 -- true 2>/dev/null
+	then
+		echo "Skip: cannot record memory events on this system"
+		exit 2
+	fi
+
 	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
 	# support user/kernel filtering and per-process monitoring on older
 	# kernels, spin program on specific CPU and test in per-CPU mode.
-	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM 2>"${ERR_FILE}"
+	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 else
-	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${ERR_FILE}"
+	if ! perf mem record --all-user -o /dev/null -- true 2>/dev/null
+	then
+		echo "Skip: cannot record memory events on this system"
+		exit 2
+	fi
+
+	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
+		2>"${ERR_FILE}" || { cat "${ERR_FILE}" >&2; exit 1; }
 fi
 
 check_result
-- 
2.56.0


