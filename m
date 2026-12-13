Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194083;
	b=DTrlGJV3g3SfRRsWQ6iT8foMqnr1dNlXxp9BfnDGqUmVUM0j4WYygvI31xyXvIIEBopj
	 exRHhh6vgpjsj3RJfd7+ATT2svrlJEXJN8tYnNj0KNj5P10qzn6ez4Ixx4OTyrXK1DjnQ
	 8CdJNSLZNQmVY4R0Ryw/MYfuO47RmhmBuvUZnxrUHPBwUA+i7xy46ftJAt+/g1XwEAnEX
	 6HnX7MqQ3Hte0rF6MuBtrnnJBtAj/Py/IDMdkNzlWJ8JajK+p+I7E8txX6GxS5TYlA/c+
	 QccYxyppZMN12yOYNLcXqsdLdhLQu6VyP9xXJHhtch+ZnGe7bXvIe8Jq3XeK7+lRnPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WBOeQlz7TRYaDWjCybBrwXqm9hhdOOD4ocCZLd8zPgA=;
	b=dr7lBYaTL8H+juxSnbLkfZiShJLok7OV6Wrt8dJkWpyNkwnk2xKUTrMcv0xAtVnynR2Z
	 sNJTbJ5bDeto6iVAHuTmptXgBli6EJbVhMHdJHAQd0DMzflU3jZNSUuEldnDBhJzHa8VB
	 3DlnDx/+32yiVCXTrQ66Q6UFmCCfq5JEQprtJpKM9jG4oIMlDBF/qDwqtGf3uNTtl4Lqz
	 LI3gqlA9TE4MvOJSV+AzkCcDczzc5BS2Xt738oDuaeHPm3YuXIrc6yAoPPOinYzr9WgAH
	 vgsmk10/5s9L89DfhGzTWvoNBCk35rznrwlO433OdTT4LVY39exO4GfE/rMe6feSF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtmdMdPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B688606A327;
	Sun, 13 Dec 2026 20:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtmdMdPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370B41F01565;
	Sun, 13 Dec 2026 20:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194083;
	bh=WBOeQlz7TRYaDWjCybBrwXqm9hhdOOD4ocCZLd8zPgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DtmdMdPVnz9MUEBiTMSJvExv0Si1/4c/edVLsWrNqbDMqVMpHtSl4ePsFq+dKEiIW
	 jAMo4+qDDXP9J8FsMfXVhXl8Bo/PU6l71e1IsBVCvVygsQ11akzTd7ynN8x+AUGkZm
	 seWPssPVpm5iJhOg5MfG6ZFhK1ilP21iEuQ5ueuuzImVHAcxOi3hwV7Puqd/K22CDK
	 BzTWDFepqxK/htbYi/N7vqr8BqxzN76TDcQSZY5F2NDDdC996OsJCMQLoSNOyRVPn7
	 S6OUVTUcO5A1cdeL6hD/PhWR/cYEu7Azv8pEdbgPAj0criMLXfwj5KNSyOMrAMdHSc
	 b0tlhIxK/3w/w==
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
Subject: [PATCH v1 8/8] perf test: Skip the data symbol test when recording is not permitted
Date: Sun, 13 Dec 2026 17:33:54 -0300
Message-ID: <20261213203354.18620-9-acme@kernel.org>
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

The AMD branch records with '-C 0', which needs CPU event access
denied to unprivileged users with kernel.perf_event_paranoid >= 1,
and neither branch checked the record's exit status: check_result()
then ran 'perf mem report' on an empty file and the test reported
FAILED for an environment that simply cannot record. Exit 2 (skip)
when the record fails, like data_type_profiling.sh's trivial-record
guard. Also remove ERR_FILE in cleanup_files; it was created with
mktemp on every run and never removed.

Fixes: 60abedb8aa902b06 ("perf test: Introduce script for data symbol testing")
Cc: Leo Yan <leo.yan@linaro.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/test_data_symbol.sh | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/test_data_symbol.sh b/tools/perf/tests/shell/test_data_symbol.sh
index 8d47f14a8802728f..ab42fc1842000bf8 100755
--- a/tools/perf/tests/shell/test_data_symbol.sh
+++ b/tools/perf/tests/shell/test_data_symbol.sh
@@ -46,13 +46,14 @@ check_result() {
 cleanup_files()
 {
 	echo "Cleaning up files..."
-	rm -f ${PERF_DATA}
+	rm -f ${PERF_DATA} ${ERR_FILE}
 }
 
 trap cleanup_files exit term int
 
 echo "Recording workload..."
 
+record_failed=0
 is_amd=$(grep -E -c 'vendor_id.*AuthenticAMD' /proc/cpuinfo)
 if (($is_amd >= 1)); then
 	mem_events="$(perf mem record -v -e list 2>&1)"
@@ -83,9 +84,20 @@ if (($is_amd >= 1)); then
 	# perf mem/c2c internally uses IBS PMU on AMD CPU which doesn't
 	# support user/kernel filtering and per-process monitoring on older
 	# kernels, spin program on specific CPU and test in per-CPU mode.
-	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM 2>"${ERR_FILE}"
+	perf mem record -vvv -o ${PERF_DATA} -C 0 -- taskset -c 0 $TEST_PROGRAM \
+		2>"${ERR_FILE}" || record_failed=1
 else
-	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM 2>"${ERR_FILE}"
+	perf mem record -vvv --all-user -o ${PERF_DATA} -- $TEST_PROGRAM \
+		2>"${ERR_FILE}" || record_failed=1
+fi
+
+# '-C 0' above needs CPU event access, denied to unprivileged users
+# with kernel.perf_event_paranoid >= 1: an environment that cannot
+# record at all is a skip, not a failure of the symbol resolution.
+if [ ${record_failed} -ne 0 ]
+then
+	echo "Skip: cannot record memory events on this system"
+	exit 2
 fi
 
 check_result
-- 
2.56.0


