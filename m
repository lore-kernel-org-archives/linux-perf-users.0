Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205728;
	b=Kzg1LSDg1WnFSixEaUbXquj/JUDRl0CWaaZuroP9Od4IGKaMHSnLdc/s6NbjtmM/s7di
	 AddyeUfcQgGDYpVLGviVQ+c9WblLvfOexfVY3PLI+oebwo5dbQAjK9aiZcsDQJZuToBaV
	 JztO98tpLuaaw/L7tSZj0uhc/S1rX+w2nX6Jd2361MgJnqsnrGpnWVU6qtjL/xVY0ELRL
	 KWQljDxatxxl23MyM2phuLQdM9COFkqEpSXhpXQTdAbyrhF1Ur2laKOuRnzxaxs+Dd2q1
	 zkVzZ9LF7woe8FVAwIQN4s3ndFeBW849RfTcsxfmKvTLUXlqfNHRVaI/zqD15YUq/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iyertHdQ8lAghZB8wbfKTV+aR1HSozJ29q8JUVtsbug=;
	b=FTjlq2NG1FpIrhWPSC/PUAz377e2SoZsDp35ejrfnDmYbXPyVYt8gEtuaCdgeYhLIeLE
	 f27UqhqWkAoSgYvS20xi7zrTI/wMOHSbUMkgqgxhnnrS8dS8YSDoksxTVHmGKK3BO1Exm
	 /EBbRENbJG+5zJvRR3+deYMX8cAtmLG7s80uu8qozRqF/qN6DWfgKQSE6bT2fnBTu78DB
	 Pp+qAYKDdk1KSchcXZ4e1qiD8vWJyvNzm1cyHpiSHzVsX8NgOLSONcKxxuXo30Y226Rd+
	 jF5yIvpARTPVryu0NTcaQnOBEIapSnztVrcsMzneh+6mWz2U+4swRWFkFljarNIbUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfy1IGzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CD606A31D;
	Sun, 13 Dec 2026 23:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kfy1IGzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF0B1F01562;
	Sun, 13 Dec 2026 23:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205727;
	bh=iyertHdQ8lAghZB8wbfKTV+aR1HSozJ29q8JUVtsbug=;
	h=From:To:Cc:Subject:Date;
	b=Kfy1IGziArBjzSsV0efFTfUBXuMlBkZmXMb/z9PMfWYUqCu0wqmN6+tHu35z1irQX
	 XUfv+nuPHcImGYX3hklG8e5wGlXbnNXKHCva5aeaO6IlUfqb62UhKFpJr29X+KywLJ
	 PXW+t+39rdVpCQdvnje8ngnH9S1dh2m8cGv5pEVzlOsIUjMfFq/bfF9gOiB6FpoVQ0
	 RpxLwRqs/DumWx4735vOV9DlAUlSRYDUVQF0XEwDAdfQMwkG6WAozW2FRjAKDhe0iJ
	 EXWOCVWDLaQwaqkJpn9jQj2kaahxGcss+iljZl8QJTXGUaoB+tbH1m7HiogBN5f6xQ
	 50SBRQQIL6IrA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Tabby <nyanpasu256@gmail.com>
Subject: [PATCH] perf script: Keep exited threads for off-cpu events
Date: Sun, 13 Dec 2026 15:48:43 -0800
Message-ID: <20261213234843.393443-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Off-cpu events collected in BPF maps are synthesized at the end of the
session with a dummy timestamp (OFF_CPU_TIMESTAMP) after target tasks
have already exited.  But perf script doesn't set symbol_conf.keep_
exited_threads to true.  As a result, exited threads and their memory
maps are removed before the at-the-end off-cpu samples are processed,
causing perf script to print [unknown] for all stack frames.

Check for off-cpu events when it opens a session and set the symbol_conf
to true so all analysis commands exited threads and can symbolize
at-the-end off-cpu samples properly.

Also extend the offcpu record test to verify that perf script resolves
both comm and DSO for the at-the-end samples.

Fixes: 9ffa6c7512ca ("perf machine thread: Remove exited threads by default")
Reported-by: Tabby <nyanpasu256@gmail.com>
Closes: https://lore.kernel.org/linux-perf-users/CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com/
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
This patch was generated with AI assistance (Gemini) based on the bug
report in the thread above.  The root cause analysis, code change, and
test addition were produced by the assistant, compile-checked with
clang, and checked with checkpatch.pl.

 tools/perf/tests/shell/record_offcpu.sh | 13 +++++++++++++
 tools/perf/util/session.c               | 14 ++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/tools/perf/tests/shell/record_offcpu.sh b/tools/perf/tests/shell/record_offcpu.sh
index ee095df47358b386..cb011f6f86a03181 100755
--- a/tools/perf/tests/shell/record_offcpu.sh
+++ b/tools/perf/tests/shell/record_offcpu.sh
@@ -142,6 +142,19 @@ test_offcpu_below_thresh() {
     err=1
     return
   fi
+  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F comm | grep -q 'sleep'
+  then
+    echo "${test_below_thresh} [Failed to resolve comm for at-the-end samples]"
+    err=1
+    return
+  fi
+  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F dso | \
+       grep -v '\[unknown\]' | grep -q '[[:graph:]]'
+  then
+    echo "${test_below_thresh} [Failed to resolve DSO for at-the-end samples]"
+    err=1
+    return
+  fi
   # plus there shouldn't be any direct samples
   if perf script --time "0, ${dummy_timestamp}" -i ${perfdata} -F event | grep -q 'offcpu-time'
   then
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8e9ce..3fda4946a7029359 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -56,6 +56,7 @@ static int perf_session__deliver_event(struct perf_session *session,
 static int perf_session__open(struct perf_session *session)
 {
 	struct perf_data *data = session->data;
+	struct evsel *evsel;
 
 	if (perf_session__read_header(session) < 0) {
 		pr_err("incompatible file format (rerun with -v to learn more)\n");
@@ -73,6 +74,19 @@ static int perf_session__open(struct perf_session *session)
 	if (perf_header__has_feat(&session->header, HEADER_STAT))
 		return 0;
 
+	if (session->evlist) {
+		evlist__for_each_entry(session->evlist, evsel) {
+			if (evsel__is_offcpu_event(evsel)) {
+				/*
+				 * Off-cpu events are synthesized at the end of
+				 * the session and may reference exited threads.
+				 */
+				symbol_conf.keep_exited_threads = true;
+				break;
+			}
+		}
+	}
+
 	if (!evlist__valid_sample_type(session->evlist)) {
 		pr_err("non matching sample_type\n");
 		return -1;
-- 
2.56.1.987.g2ec0ab4260-goog

