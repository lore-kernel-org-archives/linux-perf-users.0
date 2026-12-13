Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194078;
	b=K6wBZQGSO04dracE29Orj+MhME9MRbsyKNT12KCOqXsrJTzwGKa2EdAzG94W/IARnUxr
	 k3iRseVaPOmxwqwWfIxM1Lk3XZJa1Nh7gdVYYi73yI5eYiQhgVX5W/6dMXLhjPAaCf8rA
	 W9nOd1/NtzBtsQo+l4GxDTCw0kXp8Sai1kebIPG1Cfl4C2qIvBdZsyGfxbsU3qxQUQKsD
	 ccpWkYwJpX+gpsdpAlbO0MUBaBg/il4Wgt/cAOMmBR/sSnFImTH0P4lIBVkQEPSgCyN7D
	 FFEFAHI1ii8MGWS1TL7Xry6Qt8oR+yKZ6lOkR1ORVvgCj95774qvQQ/nFvr3riMXh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=po3942HnssbtlT/1NLgefvMPwU1d8NwJfG8BGXCWbBw=;
	b=ZtpPbDz0Ok+V7uPsfQSFiQ/b36MFHJvIOOEzKTm4TCbLtD8+tsI2zR/6r/xTT9DBIVVw
	 X1OY4DI416DTGrNflgdEHvmqUxb0SNYwwbg1NmEQtCk7Fddl0j+zkHrpzPfIsmMrTsNaW
	 Y75FfWKTgcltg9GyxKW/8rcrAw7AGvvyoewHkP5nx/u2IuccAsX3tpaIjW/dg+dAxuPHR
	 RYB8fekPVDfm9kQRA4r16sPJuzKJKxdMv7n6OptDgSie61sI6wygInb9LlM34j7FY2pu4
	 3qYLMDJ8J7JoDEWykyu5cYjs7CMm3wK5DN16gq5HnWNP7BBRAoXKye1Ftcdqm5/Irdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+7JR8H4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF212606A31D;
	Sun, 13 Dec 2026 20:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+7JR8H4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FFA1F01565;
	Sun, 13 Dec 2026 20:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194078;
	bh=po3942HnssbtlT/1NLgefvMPwU1d8NwJfG8BGXCWbBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m+7JR8H4J0+b2BBdp8gL7L+9YTzhI+j1n+7/qN0k+oFQHalqr4hs9n0yAx/LhgU/J
	 r4EzUyaPg+GGwCIlIKFZMRDEv7wcIoirQ/Fh0SlPy1JMDMu7QhZJJprQOzVpi8eAeq
	 UKNyZ5MJwsyVzR57SEbLyIuOqX7QDiMF30IwAJr7jlvlKNB0rV8JB3bws3AE2CNmYj
	 VDOkwRmdk2kWuKk7AN/lFoCALDcp29h7pSjm79cA/mmGg7XzBXZeDF1YElaPZFWQVA
	 nZgQJz1hvV+kkksWS/1GMqAKIR04U5fe+PKbHrfzBkG/IBFT2kAUmmBYjDm/fJlFQc
	 QUwvavzM9N+Ag==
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
Subject: [PATCH v1 7/8] perf tests: Clean up the data type profiling files on the early skips
Date: Sun, 13 Dec 2026 17:33:53 -0300
Message-ID: <20261213203354.18620-8-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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

data_type_profiling.sh created perfdata/perfout with mktemp, then had
two 'exit 2' skip guards before installing the cleanup trap, so every
skip on a PMU that can't record memory events leaked both files in
/tmp. Install the traps right after the mktemps, with EXIT going
straight to cleanup so a skip keeps its exit status 2; TERM/INT keep
the trap_cleanup path that reports the signal and exits 1.

Fixes: eb27e1c885ea75c1 ("perf test: Skip perf data type profiling tests for s390")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Thomas Richter <tmricht@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_type_profiling.sh | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/tools/perf/tests/shell/data_type_profiling.sh b/tools/perf/tests/shell/data_type_profiling.sh
index 57203e0e5f857540..6eb920304c33a78a 100755
--- a/tools/perf/tests/shell/data_type_profiling.sh
+++ b/tools/perf/tests/shell/data_type_profiling.sh
@@ -15,19 +15,6 @@ err=0
 perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXX)
 perfout=$(mktemp /tmp/__perf_test.perf.out.XXXXX)
 
-# Check for support of perf mem before trap handler
-perf mem record -o /dev/null -- true  2>&1 | \
-  		grep -q "failed: no PMU supports the memory events" && exit 2
-
-# Skip if per-thread mem record is not supported on this PMU (e.g. AMD IBS
-# needs system-wide '-a'): it is what the test records with below, and a
-# failing record must not be reported as a test failure.
-if ! perf mem record -o /dev/null -- true 2>/dev/null
-then
-  echo "Skip: cannot record memory events on this PMU"
-  exit 2
-fi
-
 cleanup() {
   rm -rf "${perfdata}" "${perfout}"
   rm -rf "${perfdata}".old
@@ -40,7 +27,24 @@ trap_cleanup() {
   cleanup
   exit 1
 }
-trap trap_cleanup EXIT TERM INT
+
+# Install the traps before the skip guards below, so their 'exit 2'
+# doesn't leak the mktemp files. EXIT goes straight to cleanup, which
+# preserves the exit status; only signals report via trap_cleanup.
+trap cleanup EXIT
+trap trap_cleanup TERM INT
+
+perf mem record -o /dev/null -- true  2>&1 | \
+  		grep -q "failed: no PMU supports the memory events" && exit 2
+
+# Skip if per-thread mem record is not supported on this PMU (e.g. AMD IBS
+# needs system-wide '-a'): it is what the test records with below, and a
+# failing record must not be reported as a test failure.
+if ! perf mem record -o /dev/null -- true 2>/dev/null
+then
+  echo "Skip: cannot record memory events on this PMU"
+  exit 2
+fi
 
 test_basic_annotate() {
   mode=$1
-- 
2.56.0


