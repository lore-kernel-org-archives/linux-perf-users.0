Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322490;
	b=aVcxXxs71jVhoghYtVvMQ2YHUsgbDikbFW9fkysr+cjhIElWQvr95IXTfkFJIfJMew1l
	 FwWGUQsak75gg6MeKRmwQcuAvBvH+YF5q5w/20ZQA1nZ0rpQIvLJ/H07ndxGt9gr665mO
	 JQikpaL22XRd5uxtMP8zNkGF+8h0nlqlIz6ZqFCkQjt/yP4VwrXdpDRbWep2BxhtRnESX
	 84qApzU9ja3/XaTCyHnHbQ6pLhssBO6ViDO9Agw7D/rQBhr090ZTJnMA87mw6SmDJJ/RK
	 ZPFCkrTno34BvFz+dHa3CJ56WdyOoHBPjXFlKLZnVUzg5U520AhgLAJSggfdRC0HjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w62vIzeXB+dZyS2wuY4M+dVd7wtr0cNhSsCuzG+i5pw=;
	b=e/vg12iCQLzPfNJ8WjyDk2Rf6OQ2ZKDq9/zNuw+UTC0MP6Wpy5/NUVhk3vwSVfQCYOhC
	 pwGXDZ5nGzpxXuhxgrVkmWMhoj0Gr+5u9Zh/QrNd6hqBjcuHh6NqXIt0OlXIZ3dArcnnE
	 ZnaaAvLDoeQWTlOvAR3Nu+bncWoPAtB73nkxzBr0igtfuyDPMOEsH33YWAV7E2f8zjee/
	 J3nfcux8BxTr2hPld9clNgdq3ylRmKs9ngsh6LW2HKPlqX2YPX0tR5i/2mw297S4BGi3N
	 vs5pYE9a3d2j+leO6aEbxNZxr6MA87ohELkGrB5NE6zUbNZvA8q+N/ZTZvDZ06IInwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWib1Sdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB9B606A31D;
	Tue, 15 Dec 2026 08:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWib1Sdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806691F00936;
	Tue, 15 Dec 2026 08:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322489;
	bh=w62vIzeXB+dZyS2wuY4M+dVd7wtr0cNhSsCuzG+i5pw=;
	h=From:To:Cc:Subject:Date;
	b=NWib1SdvKSsAcUXA3TBF2PMZKSxOArN0E/MpbzUEIfTuXzSSdNKg/rStNF8BzcebN
	 zDtVx1UrppgLILt4hGUn3/y2G9VGUmfGQwwJwBQMMR82Ntdw8u8uncvwMOm8yE1oj+
	 HKQePMkFeFCQK0PBvwL8wxFAcQYxr1WIxTQtXsaM6z4GmbpNe4Qu7fKAQl9wakT3cV
	 AOu9HxrscoJ0rdOU0QOrTEMOoTG4DkFdmhaDJQJ/l2SuYoDRGKIBbr1E9muE4/nmSs
	 g3NmwmC+PbDj6PZIZcOE2l8C/J0LPAlf7Lm+lGhBOp1g/DqLpPGJfY5y7qt6SPktHH
	 VXJlaPZDlykTw==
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
Subject: [PATCH v2] perf script: Keep exited threads for off-cpu events
Date: Tue, 15 Dec 2026 00:14:47 -0800
Message-ID: <20261215081447.722328-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
to true so all analysis commands keep exited threads and can symbolize
at-the-end off-cpu samples properly.

Also extend the offcpu record test to verify that perf script resolves
both comm and DSO for the at-the-end samples.

Fixes: 9ffa6c7512ca ("perf machine thread: Remove exited threads by default")
Reported-by: Tabby <nyanpasu256@gmail.com>
Closes: https://lore.kernel.org/linux-perf-users/CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com/
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
v2) use perf script -F dso,ip in the test

 tools/perf/tests/shell/record_offcpu.sh | 13 +++++++++++++
 tools/perf/util/session.c               | 14 ++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/tools/perf/tests/shell/record_offcpu.sh b/tools/perf/tests/shell/record_offcpu.sh
index ee095df47358b386..bde397a864d7cb5d 100755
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
+  if ! perf script --time "${dummy_timestamp}," -i ${perfdata} -F dso,ip | \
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
2.98.0.rc1.278.g4ba0cf19fe-goog

